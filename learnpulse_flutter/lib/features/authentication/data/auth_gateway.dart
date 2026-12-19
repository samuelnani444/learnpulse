import 'package:flutter/foundation.dart';
import 'package:learnpulse_client/learnpulse_client.dart';
// ignore: depend_on_referenced_packages
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

/// Abstraction over Serverpod's generated email OTP, session, and server-verified
/// role/profile APIs so authentication and onboarding flows can be tested
/// deterministically while using real RPCs in production.
abstract interface class AuthGateway {
  ValueListenable<AuthSuccess?> get authInfoListenable;
  AuthSuccess? get currentAuthInfo;
  bool get isAuthenticated;

  Future<bool> initializeSession();
  Future<bool> validateSession();
  Future<UuidValue> startOtpLogin({required String email});
  Future<EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required UuidValue otpLoginRequestId,
    required String verificationCode,
  });
  Future<AuthSuccess> finishOtpLogin({required String otpLoginToken});
  Future<AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  });
  Future<void> updateSignedInUser(AuthSuccess? authInfo);
  Future<bool> signOutDevice();

  // Backend Phase 1 — Role & Profile Contract
  Future<CurrentUserState> getCurrentUser();
  Future<StudentProfileDto> getMyProfile();
  Future<StudentProfileDto> completeProfile(StudentProfileRequest request);
  Future<StudentProfileDto> updateMyProfile(StudentProfileRequest request);
}

/// Production [AuthGateway] backed by the generated Serverpod [Client].
class ServerpodAuthGateway implements AuthGateway {
  ServerpodAuthGateway(this._client);

  final Client _client;

  @override
  ValueListenable<AuthSuccess?> get authInfoListenable =>
      _client.auth.authInfoListenable;

  @override
  AuthSuccess? get currentAuthInfo => _client.auth.authInfo;

  @override
  bool get isAuthenticated => _client.auth.isAuthenticated;

  @override
  Future<bool> initializeSession() => _client.auth.initialize();

  @override
  Future<bool> validateSession() => _client.auth.validateAuthentication();

  @override
  Future<UuidValue> startOtpLogin({required String email}) {
    return _client.emailIdp.startOtpLogin(email: email);
  }

  @override
  Future<EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required UuidValue otpLoginRequestId,
    required String verificationCode,
  }) {
    return _client.emailIdp.verifyOtpLoginCode(
      otpLoginRequestId: otpLoginRequestId,
      verificationCode: verificationCode,
    );
  }

  @override
  Future<AuthSuccess> finishOtpLogin({required String otpLoginToken}) {
    return _client.emailIdp.finishOtpLogin(otpLoginToken: otpLoginToken);
  }

  @override
  Future<AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) {
    return _client.emailIdp.finishOtpRegistration(
      otpLoginToken: otpLoginToken,
      password: password,
    );
  }

  @override
  Future<void> updateSignedInUser(AuthSuccess? authInfo) {
    return _client.auth.updateSignedInUser(authInfo);
  }

  @override
  Future<bool> signOutDevice() => _client.auth.signOutDevice();

  @override
  Future<CurrentUserState> getCurrentUser() =>
      _client.studentProfile.getCurrentUser();

  @override
  Future<StudentProfileDto> getMyProfile() =>
      _client.studentProfile.getMyProfile();

  @override
  Future<StudentProfileDto> completeProfile(StudentProfileRequest request) =>
      _client.studentProfile.completeProfile(request);

  @override
  Future<StudentProfileDto> updateMyProfile(StudentProfileRequest request) =>
      _client.studentProfile.updateMyProfile(request);
}
