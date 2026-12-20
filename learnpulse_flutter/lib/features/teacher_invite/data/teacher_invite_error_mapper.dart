import 'dart:async';

import 'package:learnpulse_client/learnpulse_client.dart';

/// Maps teacher invitation, authorization, network, and timeout failures into
/// safe, user-facing messages without echoing or logging raw invitation tokens.
abstract final class TeacherInviteErrorMapper {
  static String toUserMessage(Object error) {
    if (error is TeacherInviteException) {
      return switch (error.reason) {
        TeacherInviteErrorReason.invalidToken =>
          'This invitation token is invalid. Double-check the token from your administrator and try again.',
        TeacherInviteErrorReason.expired =>
          'This teacher invitation has expired. Ask an administrator to issue a new invitation.',
        TeacherInviteErrorReason.revoked =>
          'This teacher invitation has been revoked and can no longer be used.',
        TeacherInviteErrorReason.alreadyAccepted =>
          'This teacher invitation has already been used. If you already redeemed it, sign in again to open your Teacher Dashboard.',
        TeacherInviteErrorReason.emailMismatch =>
          'This invitation is bound to a different email address. Sign out and sign in with the exact invited email address, then try again.',
        TeacherInviteErrorReason.invalidState =>
          'This invitation cannot be accepted for your current account role.',
        TeacherInviteErrorReason.forbidden =>
          'You must be signed in with a verified email session to accept a teacher invitation.',
        TeacherInviteErrorReason.invalidInput =>
          'Check the invitation token format and try again.',
        TeacherInviteErrorReason.notFound =>
          'No matching teacher invitation was found.',
        TeacherInviteErrorReason.alreadyExists =>
          'An active invitation already exists for this email address.',
      };
    }

    if (error is ServerpodClientUnauthorized) {
      return 'Your session has expired. Please sign in again before accepting your invitation.';
    }

    if (error is ServerpodClientNetworkException) {
      return 'Unable to connect to the LearnPulse server. Check your connection and try again.';
    }

    if (error is TimeoutException) {
      return 'The invitation request timed out. Please try again.';
    }

    if (error is ServerpodClientException) {
      return 'Unable to verify the teacher invitation right now. Please try again.';
    }

    return 'An unexpected error occurred while accepting the invitation. Please try again.';
  }
}
