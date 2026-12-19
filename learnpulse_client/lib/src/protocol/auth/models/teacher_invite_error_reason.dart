/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Safe, machine-readable error reasons for teacher invitation operations.
enum TeacherInviteErrorReason implements _isc.SerializableModel {
  invalidInput,
  invalidToken,
  notFound,
  alreadyExists,
  expired,
  revoked,
  alreadyAccepted,
  emailMismatch,
  forbidden,
  invalidState;

  static TeacherInviteErrorReason fromJson(String name) {
    switch (name) {
      case 'invalidInput':
        return TeacherInviteErrorReason.invalidInput;
      case 'invalidToken':
        return TeacherInviteErrorReason.invalidToken;
      case 'notFound':
        return TeacherInviteErrorReason.notFound;
      case 'alreadyExists':
        return TeacherInviteErrorReason.alreadyExists;
      case 'expired':
        return TeacherInviteErrorReason.expired;
      case 'revoked':
        return TeacherInviteErrorReason.revoked;
      case 'alreadyAccepted':
        return TeacherInviteErrorReason.alreadyAccepted;
      case 'emailMismatch':
        return TeacherInviteErrorReason.emailMismatch;
      case 'forbidden':
        return TeacherInviteErrorReason.forbidden;
      case 'invalidState':
        return TeacherInviteErrorReason.invalidState;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "TeacherInviteErrorReason"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
