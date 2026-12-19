import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:learnpulse_client/learnpulse_client.dart';
// ignore: depend_on_referenced_packages
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart';

import '../data/auth_error_mapper.dart';
import '../data/auth_gateway.dart';

/// Represents the active stage of the authentication lifecycle.
enum AuthStep {
  restoring,
  enterEmail,
  verifyOtp,
  completeRegistration,
  authenticated,
}

/// Manages passwordless Email OTP login, registration, session restoration,
/// server-verified [CurrentUserState] (`AppRole` + onboarding status), expiration
/// handling, and sign-out using Serverpod's [AuthGateway].
class AuthController extends ChangeNotifier {
  AuthController({
    required this.gateway,
    Duration resendCooldown = const Duration(seconds: 30),
  }) : _resendCooldownDuration = resendCooldown {
    gateway.authInfoListenable.addListener(_handleAuthInfoChanged);
  }

  static final RegExp _emailPattern = RegExp(
    r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$',
  );

  final AuthGateway gateway;
  final Duration _resendCooldownDuration;

  AuthStep _step = AuthStep.restoring;
  bool _isBusy = false;
  bool _isSigningOut = false;
  bool _initialized = false;
  bool _isDisposed = false;

  String? _pendingEmail;
  String? _signedInEmail;
  UuidValue? _otpLoginRequestId;
  String? _pendingOtpLoginToken;
  String? _pendingRegistrationToken;
  bool _allowRegistrationPassword = false;

  // Server-verified identity, role & onboarding state
  CurrentUserState? _currentUserState;
  bool _isLoadingUserState = false;
  bool _isCompletingOnboarding = false;
  String? _userStateError;
  String? _onboardingError;

  String? _errorMessage;
  String? _statusMessage;

  Timer? _resendTimer;
  int _resendCooldownSeconds = 0;

  AuthStep get step => _step;
  bool get isBusy => _isBusy;
  bool get isInitialized => _initialized;
  bool get isAuthenticated =>
      _step == AuthStep.authenticated && gateway.isAuthenticated;

  AuthSuccess? get currentAuthInfo => gateway.currentAuthInfo;
  CurrentUserState? get currentUserState => _currentUserState;
  AppRole? get verifiedRole => _currentUserState?.role;
  StudentProfileDto? get studentProfile => _currentUserState?.studentProfile;
  bool get isLoadingUserState => _isLoadingUserState;
  bool get isCompletingOnboarding => _isCompletingOnboarding;
  String? get userStateError => _userStateError;
  String? get onboardingError => _onboardingError;

  bool get requiresOnboarding =>
      isAuthenticated &&
      _currentUserState != null &&
      _currentUserState!.role == AppRole.student &&
      !_currentUserState!.onboardingComplete;

  String? get pendingEmail => _pendingEmail;
  String? get signedInEmail => _signedInEmail;
  bool get allowRegistrationPassword => _allowRegistrationPassword;
  String? get errorMessage => _errorMessage;
  String? get statusMessage => _statusMessage;
  int get resendCooldownSeconds => _resendCooldownSeconds;
  bool get canResendCode => !_isBusy && _resendCooldownSeconds == 0;

  /// User-safe display label derived from verified profile or signed-in email.
  String get accountDisplayLabel {
    final profileName = _currentUserState?.studentProfile?.displayName.trim();
    if (profileName != null && profileName.isNotEmpty) {
      return profileName;
    }
    if (_signedInEmail != null && _signedInEmail!.isNotEmpty) {
      return _signedInEmail!;
    }
    final role = _currentUserState?.role;
    if (role != null) {
      return switch (role) {
        AppRole.student => 'Student Account',
        AppRole.teacher => 'Teacher Account',
        AppRole.admin => 'Admin Account',
      };
    }
    final userId = gateway.currentAuthInfo?.authUserId.toString();
    if (userId != null && userId.length >= 8) {
      return 'Account · ${userId.substring(0, 8)}';
    }
    return 'Signed in';
  }

  /// Validates an email address before submitting an OTP request.
  static String? validateEmail(String? rawValue) {
    final value = rawValue?.trim() ?? '';
    if (value.isEmpty) {
      return 'Email address is required.';
    }
    if (!_emailPattern.hasMatch(value)) {
      return 'Enter a valid email address (for example, name@school.edu).';
    }
    return null;
  }

  /// Validates a one-time verification code before submitting.
  static String? validateOtpCode(String? rawValue) {
    final value = rawValue?.trim() ?? '';
    if (value.isEmpty) {
      return 'Enter the verification code sent to your email.';
    }
    if (value.length < 4) {
      return 'The verification code looks too short.';
    }
    return null;
  }

  /// Restores any persisted session, validates it, and fetches server-verified
  /// [CurrentUserState] (`AppRole` + `onboardingComplete`).
  Future<void> initialize() async {
    if (_initialized) return;
    _step = AuthStep.restoring;
    _errorMessage = null;
    _userStateError = null;
    _notifySafely();

    try {
      await gateway.initializeSession();
    } catch (_) {
      // Session restoration errors fall through cleanly to auth state check.
    }

    if (_isDisposed) return;

    if (gateway.isAuthenticated) {
      final valid = await validateActiveSession();
      if (_isDisposed) return;
      _initialized = true;
      if (valid) {
        _step = AuthStep.authenticated;
        await refreshCurrentUserState();
      }
      _notifySafely();
      return;
    }

    _initialized = true;
    _step = AuthStep.enterEmail;
    _notifySafely();
  }

  /// Re-validates the active session and transitions to login if expired.
  Future<bool> validateActiveSession() async {
    try {
      final valid = await gateway.validateSession();
      if (!valid || !gateway.isAuthenticated) {
        _transitionToExpiredSession();
        return false;
      }
      return true;
    } catch (error) {
      if (error is ServerpodClientUnauthorized) {
        await gateway.updateSignedInUser(null);
        _transitionToExpiredSession();
        return false;
      }
      return gateway.isAuthenticated;
    }
  }

  /// Clears local session state and moves back to login when a feature RPC
  /// receives an HTTP 401 unauthorized response.
  Future<void> handleSessionExpired() async {
    if (_isDisposed) return;
    await gateway.updateSignedInUser(null);
    if (_isDisposed) return;
    _transitionToExpiredSession();
  }

  /// Fetches the authoritative [CurrentUserState] from `studentProfile.getCurrentUser()`.
  Future<bool> refreshCurrentUserState() async {
    if (!gateway.isAuthenticated || _isLoadingUserState) return false;
    _isLoadingUserState = true;
    _userStateError = null;
    _notifySafely();

    try {
      final state = await gateway.getCurrentUser();
      if (_isDisposed) return false;
      _currentUserState = state;
      _userStateError = null;
      return true;
    } catch (error) {
      if (_isDisposed) return false;
      if (error is ServerpodClientUnauthorized) {
        await gateway.updateSignedInUser(null);
        _transitionToExpiredSession();
        return false;
      }
      _userStateError = AuthErrorMapper.toUserMessage(error);
      return false;
    } finally {
      _isLoadingUserState = false;
      _notifySafely();
    }
  }

  /// Requests a one-time verification code for [rawEmail].
  Future<bool> requestOtp(String rawEmail) async {
    if (_isBusy) return false;

    final validationError = validateEmail(rawEmail);
    if (validationError != null) {
      _errorMessage = validationError;
      _statusMessage = null;
      _notifySafely();
      return false;
    }

    final email = rawEmail.trim();
    _setBusy(true, clearMessages: true);

    try {
      final requestId = await gateway.startOtpLogin(email: email);
      if (_isDisposed) return false;

      _pendingEmail = email;
      _otpLoginRequestId = requestId;
      _pendingOtpLoginToken = null;
      _pendingRegistrationToken = null;
      _allowRegistrationPassword = false;
      _step = AuthStep.verifyOtp;
      _statusMessage =
          'We sent a one-time verification code to $email. Enter it below to continue.';
      _startResendCooldown();
      return true;
    } catch (error) {
      _errorMessage = AuthErrorMapper.toUserMessage(error);
      return false;
    } finally {
      _setBusy(false);
    }
  }

  /// Resends an OTP code for the active [_pendingEmail].
  Future<bool> resendOtp() async {
    if (!canResendCode || _pendingEmail == null) return false;

    _setBusy(true, clearMessages: true);
    try {
      final requestId = await gateway.startOtpLogin(email: _pendingEmail!);
      if (_isDisposed) return false;

      _otpLoginRequestId = requestId;
      _pendingOtpLoginToken = null;
      _statusMessage = 'A new verification code was sent to ${_pendingEmail!}.';
      _startResendCooldown();
      return true;
    } catch (error) {
      _errorMessage = AuthErrorMapper.toUserMessage(error);
      return false;
    } finally {
      _setBusy(false);
    }
  }

  /// Verifies the submitted OTP code. Signs in existing users or transitions
  /// new users to [AuthStep.completeRegistration].
  Future<bool> verifyOtp(String rawCode) async {
    if (_isBusy) return false;

    final codeError = validateOtpCode(rawCode);
    if (codeError != null && _pendingOtpLoginToken == null) {
      _errorMessage = codeError;
      _statusMessage = null;
      _notifySafely();
      return false;
    }

    _setBusy(true, clearMessages: true);

    try {
      if (_pendingOtpLoginToken != null) {
        await _completeExistingAccountLogin(_pendingOtpLoginToken!);
        return true;
      }

      final requestId = _otpLoginRequestId;
      if (requestId == null) {
        _errorMessage =
            'Your verification request expired. Please request a new code.';
        _step = AuthStep.enterEmail;
        return false;
      }

      final result = await gateway.verifyOtpLoginCode(
        otpLoginRequestId: requestId,
        verificationCode: rawCode.trim(),
      );
      if (_isDisposed) return false;

      if (result.accountExists) {
        _pendingOtpLoginToken = result.token;
        await _completeExistingAccountLogin(result.token);
        return true;
      }

      _pendingRegistrationToken = result.token;
      _allowRegistrationPassword = result.allowPassword;
      _step = AuthStep.completeRegistration;
      _statusMessage =
          'Email verified. Confirm the terms below to finish creating your account.';
      return true;
    } catch (error) {
      _errorMessage = AuthErrorMapper.toUserMessage(error);
      return false;
    } finally {
      _setBusy(false);
    }
  }

  Future<void> _completeExistingAccountLogin(String token) async {
    final AuthSuccess authSuccess;
    try {
      authSuccess = await gateway.finishOtpLogin(otpLoginToken: token);
    } on EmailAccountRequestException {
      _pendingOtpLoginToken = null;
      rethrow;
    }

    _pendingOtpLoginToken = null;
    _signedInEmail = _pendingEmail;
    await gateway.updateSignedInUser(authSuccess);
    if (_isDisposed) return;

    _stopResendCooldown();
    _clearPendingFlowTokens();
    _step = AuthStep.authenticated;
    await refreshCurrentUserState();
  }

  /// Completes registration for a newly verified email address.
  Future<bool> completeRegistration({
    required bool acceptedTerms,
    String? password,
  }) async {
    if (_isBusy) return false;

    if (!acceptedTerms) {
      _errorMessage =
          'Please accept the Terms of Service and Privacy Notice to continue.';
      _statusMessage = null;
      _notifySafely();
      return false;
    }

    final token = _pendingRegistrationToken;
    if (token == null) {
      _errorMessage =
          'Your registration session is missing or expired. Please request a new code.';
      _step = AuthStep.enterEmail;
      _notifySafely();
      return false;
    }

    final normalizedPassword = password?.trim() ?? '';
    _setBusy(true, clearMessages: true);

    try {
      final authSuccess = await gateway.finishOtpRegistration(
        otpLoginToken: token,
        password: _allowRegistrationPassword && normalizedPassword.isNotEmpty
            ? normalizedPassword
            : null,
      );

      _signedInEmail = _pendingEmail;
      await gateway.updateSignedInUser(authSuccess);
      if (_isDisposed) return false;

      _stopResendCooldown();
      _clearPendingFlowTokens();
      _step = AuthStep.authenticated;
      await refreshCurrentUserState();
      return true;
    } catch (error) {
      if (error is EmailAccountRequestException &&
          (error.reason == EmailAccountRequestExceptionReason.expired ||
              error.reason == EmailAccountRequestExceptionReason.invalid)) {
        _pendingRegistrationToken = null;
      }
      _errorMessage = AuthErrorMapper.toUserMessage(error);
      return false;
    } finally {
      _setBusy(false);
    }
  }

  /// Submits student onboarding profile fields using `studentProfile.completeProfile()`.
  Future<bool> completeOnboarding({
    required String displayName,
    String? institution,
    String? program,
    int? yearOfStudy,
  }) async {
    if (_isCompletingOnboarding) return false;
    final trimmedName = displayName.trim();
    if (trimmedName.isEmpty) {
      _onboardingError = 'Display name is required.';
      _notifySafely();
      return false;
    }
    if (yearOfStudy != null && (yearOfStudy < 1 || yearOfStudy > 12)) {
      _onboardingError = 'Year of study must be between 1 and 12.';
      _notifySafely();
      return false;
    }

    _isCompletingOnboarding = true;
    _onboardingError = null;
    _notifySafely();

    try {
      final trimmedInstitution = institution?.trim();
      final trimmedProgram = program?.trim();
      final profile = await gateway.completeProfile(
        StudentProfileRequest(
          displayName: trimmedName,
          institution:
              (trimmedInstitution == null || trimmedInstitution.isEmpty)
              ? null
              : trimmedInstitution,
          program: (trimmedProgram == null || trimmedProgram.isEmpty)
              ? null
              : trimmedProgram,
          yearOfStudy: yearOfStudy,
        ),
      );
      if (_isDisposed) return false;

      _currentUserState = CurrentUserState(
        role: _currentUserState?.role ?? AppRole.student,
        studentProfile: profile,
        onboardingComplete: true,
      );
      _onboardingError = null;
      return true;
    } catch (error) {
      if (_isDisposed) return false;
      if (error is ServerpodClientUnauthorized) {
        await gateway.updateSignedInUser(null);
        _transitionToExpiredSession();
        return false;
      }
      if (error is ProfileException &&
          error.reason == ProfileErrorReason.alreadyExists) {
        await refreshCurrentUserState();
        return _currentUserState?.onboardingComplete ?? false;
      }
      _onboardingError = AuthErrorMapper.toUserMessage(error);
      return false;
    } finally {
      _isCompletingOnboarding = false;
      _notifySafely();
    }
  }

  /// Returns to the email entry screen and clears pending verification tokens.
  void changeEmail() {
    if (_isBusy) return;
    _stopResendCooldown();
    _clearPendingFlowTokens();
    _errorMessage = null;
    _statusMessage = null;
    _step = AuthStep.enterEmail;
    _notifySafely();
  }

  /// Signs out from the current device and clears local auth and role state.
  Future<void> signOut() async {
    if (_isBusy) return;
    _isSigningOut = true;
    _setBusy(true, clearMessages: true);

    try {
      await gateway.signOutDevice();
    } finally {
      _stopResendCooldown();
      _clearPendingFlowTokens();
      _signedInEmail = null;
      _currentUserState = null;
      _userStateError = null;
      _onboardingError = null;
      _isSigningOut = false;
      if (!_isDisposed) {
        _step = AuthStep.enterEmail;
        _errorMessage = null;
        _statusMessage = 'You have been signed out.';
        _setBusy(false);
      }
    }
  }

  void clearMessages() {
    if (_errorMessage == null &&
        _statusMessage == null &&
        _onboardingError == null) {
      return;
    }
    _errorMessage = null;
    _statusMessage = null;
    _onboardingError = null;
    _notifySafely();
  }

  void _handleAuthInfoChanged() {
    if (_isDisposed || !_initialized || _isSigningOut) return;

    final authenticated = gateway.isAuthenticated;
    if (authenticated && _step != AuthStep.authenticated) {
      _step = AuthStep.authenticated;
      _errorMessage = null;
      _notifySafely();
      if (_currentUserState == null && !_isLoadingUserState) {
        unawaited(refreshCurrentUserState());
      }
    } else if (!authenticated && _step == AuthStep.authenticated) {
      _transitionToExpiredSession();
    }
  }

  void _transitionToExpiredSession() {
    _stopResendCooldown();
    _clearPendingFlowTokens();
    _signedInEmail = null;
    _currentUserState = null;
    _userStateError = null;
    _onboardingError = null;
    _step = AuthStep.enterEmail;
    _statusMessage = null;
    _errorMessage = 'Your session has expired. Please sign in again.';
    _notifySafely();
  }

  void _startResendCooldown() {
    _stopResendCooldown();
    final totalSeconds = _resendCooldownDuration.inSeconds;
    if (totalSeconds <= 0) {
      _resendCooldownSeconds = 0;
      return;
    }

    _resendCooldownSeconds = totalSeconds;
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_isDisposed) {
        timer.cancel();
        return;
      }
      if (_resendCooldownSeconds <= 1) {
        _resendCooldownSeconds = 0;
        timer.cancel();
      } else {
        _resendCooldownSeconds -= 1;
      }
      _notifySafely();
    });
  }

  void _stopResendCooldown() {
    _resendTimer?.cancel();
    _resendTimer = null;
    _resendCooldownSeconds = 0;
  }

  void _clearPendingFlowTokens() {
    _otpLoginRequestId = null;
    _pendingOtpLoginToken = null;
    _pendingRegistrationToken = null;
    _allowRegistrationPassword = false;
  }

  void _setBusy(bool value, {bool clearMessages = false}) {
    if (_isDisposed) return;
    _isBusy = value;
    if (clearMessages) {
      _errorMessage = null;
      _statusMessage = null;
    }
    _notifySafely();
  }

  void _notifySafely() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    _stopResendCooldown();
    gateway.authInfoListenable.removeListener(_handleAuthInfoChanged);
    super.dispose();
  }
}
