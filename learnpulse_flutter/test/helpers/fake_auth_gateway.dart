import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:learnpulse/features/authentication/data/auth_gateway.dart';
import 'package:learnpulse_client/learnpulse_client.dart';
// ignore: depend_on_referenced_packages
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart';

/// Deterministic [AuthGateway] test double exercising real Serverpod auth and
/// profile DTOs and exception types without a live backend server.
class FakeAuthGateway implements AuthGateway {
  FakeAuthGateway({
    AuthSuccess? initialAuthInfo,
    this.sessionInitiallyValid = true,
    this.accountExistsOnVerify = true,
    this.allowPasswordOnRegistration = false,
    this.verifiedRole = AppRole.student,
    this.onboardingComplete = true,
    this.studentProfile,
  }) : _authInfoNotifier = ValueNotifier<AuthSuccess?>(initialAuthInfo);

  final ValueNotifier<AuthSuccess?> _authInfoNotifier;

  bool sessionInitiallyValid;
  bool accountExistsOnVerify;
  bool allowPasswordOnRegistration;
  AppRole verifiedRole;
  bool onboardingComplete;
  StudentProfileDto? studentProfile;

  Object? startOtpError;
  Object? verifyOtpError;
  Object? finishLoginError;
  Object? finishRegistrationError;
  Object? getCurrentUserError;
  Object? completeProfileError;
  Completer<UuidValue>? startOtpCompleter;

  int startOtpCalls = 0;
  int verifyOtpCalls = 0;
  int finishLoginCalls = 0;
  int finishRegistrationCalls = 0;
  int signOutCalls = 0;
  int getCurrentUserCalls = 0;
  int completeProfileCalls = 0;
  String? lastSubmittedRegistrationPassword;
  StudentProfileRequest? lastCompletedProfileRequest;

  static AuthSuccess sampleAuthSuccess({AppRole role = AppRole.student}) {
    return AuthSuccess(
      authStrategy: 'jwt',
      token: 'test-jwt-token',
      tokenExpiresAt: DateTime.now().add(const Duration(hours: 1)),
      refreshToken: 'test-refresh-token',
      authUserId: UuidValue.fromString('01944c9b-2c45-7000-8000-000000000001'),
      scopeNames: {role.name},
    );
  }

  @override
  ValueListenable<AuthSuccess?> get authInfoListenable => _authInfoNotifier;

  @override
  AuthSuccess? get currentAuthInfo => _authInfoNotifier.value;

  @override
  bool get isAuthenticated => _authInfoNotifier.value != null;

  @override
  Future<bool> initializeSession() async {
    if (!sessionInitiallyValid) {
      _authInfoNotifier.value = null;
      return false;
    }
    return true;
  }

  @override
  Future<bool> validateSession() async {
    return sessionInitiallyValid && isAuthenticated;
  }

  @override
  Future<UuidValue> startOtpLogin({required String email}) async {
    startOtpCalls += 1;
    if (startOtpCompleter != null) {
      return startOtpCompleter!.future;
    }
    if (startOtpError != null) {
      throw startOtpError!;
    }
    return UuidValue.fromString('01944c9b-2c45-7000-8000-000000000010');
  }

  @override
  Future<EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required UuidValue otpLoginRequestId,
    required String verificationCode,
  }) async {
    verifyOtpCalls += 1;
    if (verifyOtpError != null) {
      throw verifyOtpError!;
    }
    return EmailAccountOtpVerificationResult(
      token: 'otp-login-token-123',
      accountExists: accountExistsOnVerify,
      allowPassword: allowPasswordOnRegistration,
    );
  }

  @override
  Future<AuthSuccess> finishOtpLogin({required String otpLoginToken}) async {
    finishLoginCalls += 1;
    if (finishLoginError != null) {
      throw finishLoginError!;
    }
    return sampleAuthSuccess(role: verifiedRole);
  }

  @override
  Future<AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) async {
    finishRegistrationCalls += 1;
    lastSubmittedRegistrationPassword = password;
    if (finishRegistrationError != null) {
      throw finishRegistrationError!;
    }
    return sampleAuthSuccess(role: verifiedRole);
  }

  @override
  Future<void> updateSignedInUser(AuthSuccess? authInfo) async {
    _authInfoNotifier.value = authInfo;
  }

  @override
  Future<bool> signOutDevice() async {
    signOutCalls += 1;
    _authInfoNotifier.value = null;
    return true;
  }

  @override
  Future<CurrentUserState> getCurrentUser() async {
    getCurrentUserCalls += 1;
    if (getCurrentUserError != null) {
      throw getCurrentUserError!;
    }
    if (!isAuthenticated) {
      throw ServerpodClientUnauthorized();
    }
    return CurrentUserState(
      role: verifiedRole,
      studentProfile: studentProfile,
      onboardingComplete: onboardingComplete,
    );
  }

  @override
  Future<StudentProfileDto> getMyProfile() async {
    if (studentProfile == null) {
      throw ProfileException(
        reason: ProfileErrorReason.notFound,
        message: 'Student profile not found.',
      );
    }
    return studentProfile!;
  }

  @override
  Future<StudentProfileDto> completeProfile(
    StudentProfileRequest request,
  ) async {
    completeProfileCalls += 1;
    lastCompletedProfileRequest = request;
    if (completeProfileError != null) {
      throw completeProfileError!;
    }
    if (!isAuthenticated) {
      throw ServerpodClientUnauthorized();
    }
    final now = DateTime.now().toUtc();
    final created = StudentProfileDto(
      displayName: request.displayName,
      institution: request.institution,
      program: request.program,
      yearOfStudy: request.yearOfStudy,
      createdAt: now,
      updatedAt: now,
    );
    studentProfile = created;
    onboardingComplete = true;
    return created;
  }

  @override
  Future<StudentProfileDto> updateMyProfile(
    StudentProfileRequest request,
  ) async {
    final existing = studentProfile;
    final now = DateTime.now().toUtc();
    final updated = StudentProfileDto(
      displayName: request.displayName,
      institution: request.institution,
      program: request.program,
      yearOfStudy: request.yearOfStudy,
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );
    studentProfile = updated;
    return updated;
  }

  void simulateSessionExpired() {
    _authInfoNotifier.value = null;
  }

  void dispose() {
    _authInfoNotifier.dispose();
  }
}
