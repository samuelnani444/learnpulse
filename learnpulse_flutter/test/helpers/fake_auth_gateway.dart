import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:learnpulse/features/authentication/data/auth_gateway.dart';
// ignore: depend_on_referenced_packages
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart';

/// Deterministic [AuthGateway] test double exercising real Serverpod auth DTOs
/// and exception types without a live backend server.
class FakeAuthGateway implements AuthGateway {
  FakeAuthGateway({
    AuthSuccess? initialAuthInfo,
    this.sessionInitiallyValid = true,
    this.accountExistsOnVerify = true,
    this.allowPasswordOnRegistration = false,
  }) : _authInfoNotifier = ValueNotifier<AuthSuccess?>(initialAuthInfo);

  final ValueNotifier<AuthSuccess?> _authInfoNotifier;

  bool sessionInitiallyValid;
  bool accountExistsOnVerify;
  bool allowPasswordOnRegistration;

  Object? startOtpError;
  Object? verifyOtpError;
  Object? finishLoginError;
  Object? finishRegistrationError;
  Completer<UuidValue>? startOtpCompleter;

  int startOtpCalls = 0;
  int verifyOtpCalls = 0;
  int finishLoginCalls = 0;
  int finishRegistrationCalls = 0;
  int signOutCalls = 0;
  String? lastSubmittedRegistrationPassword;

  static AuthSuccess sampleAuthSuccess() {
    return AuthSuccess(
      authStrategy: 'jwt',
      token: 'test-jwt-token',
      tokenExpiresAt: DateTime.now().add(const Duration(hours: 1)),
      refreshToken: 'test-refresh-token',
      authUserId: UuidValue.fromString('01944c9b-2c45-7000-8000-000000000001'),
      scopeNames: const {'student'},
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
    return sampleAuthSuccess();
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
    return sampleAuthSuccess();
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

  void simulateSessionExpired() {
    _authInfoNotifier.value = null;
  }

  void dispose() {
    _authInfoNotifier.dispose();
  }
}
