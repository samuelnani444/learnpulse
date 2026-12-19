import 'dart:async';

import 'package:learnpulse_client/learnpulse_client.dart';
// serverpod_auth_idp_client is a direct dependency of learnpulse_client and
// serverpod_auth_idp_flutter; keep pubspec.yaml unchanged.
// ignore: depend_on_referenced_packages
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart';

/// Maps Serverpod authentication, profile, network, and validation exceptions
/// into safe, actionable user-facing messages.
abstract final class AuthErrorMapper {
  static String toUserMessage(Object error) {
    if (error is AuthInputException) {
      return error.message;
    }

    if (error is AuthUserBlockedException) {
      return 'This account has been suspended. Please contact an administrator.';
    }

    if (error is ProfileException) {
      return switch (error.reason) {
        ProfileErrorReason.invalidInput => error.message,
        ProfileErrorReason.alreadyExists =>
          'Your student profile has already been completed.',
        ProfileErrorReason.notFound =>
          'No profile record was found for your account.',
        ProfileErrorReason.forbidden =>
          'You do not have permission to perform this profile action.',
      };
    }

    if (error is EmailAccountRequestException) {
      return switch (error.reason) {
        EmailAccountRequestExceptionReason.policyViolation =>
          'Please enter a valid email address and ensure any password meets requirements.',
        EmailAccountRequestExceptionReason.tooManyAttempts =>
          'Too many attempts. Please wait a few minutes before requesting or verifying another code.',
        EmailAccountRequestExceptionReason.expired =>
          'This verification code has expired. Please request a new code.',
        EmailAccountRequestExceptionReason.invalid =>
          'Invalid verification code. Please double-check the code and try again.',
        EmailAccountRequestExceptionReason.unknown =>
          'Unable to complete your request right now. Please try again shortly.',
      };
    }

    if (error is ServerpodClientNetworkException) {
      return 'Unable to connect to the LearnPulse server. Check your connection and try again.';
    }

    if (error is ServerpodClientUnauthorized) {
      return 'Your session is no longer valid. Please sign in again.';
    }

    if (error is ServerpodClientException) {
      return 'The authentication service returned an error. Please try again.';
    }

    if (error is TimeoutException) {
      return 'The request timed out. Please try again.';
    }

    return 'An unexpected error occurred during authentication. Please try again.';
  }
}

/// Client-side validation exception with a safe user-facing message.
class AuthInputException implements Exception {
  const AuthInputException(this.message);

  final String message;

  @override
  String toString() => message;
}
