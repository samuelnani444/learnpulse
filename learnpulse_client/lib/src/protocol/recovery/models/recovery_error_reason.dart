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

/// Machine-readable error reasons for personalized recovery planning endpoints.
enum RecoveryErrorReason implements _isc.SerializableModel {
  forbidden,
  notFound,
  notEnrolled,
  invalidInput,
  invalidState,
  missingPrerequisiteEvidence,
  alreadyExists;

  static RecoveryErrorReason fromJson(String name) {
    switch (name) {
      case 'forbidden':
        return RecoveryErrorReason.forbidden;
      case 'notFound':
        return RecoveryErrorReason.notFound;
      case 'notEnrolled':
        return RecoveryErrorReason.notEnrolled;
      case 'invalidInput':
        return RecoveryErrorReason.invalidInput;
      case 'invalidState':
        return RecoveryErrorReason.invalidState;
      case 'missingPrerequisiteEvidence':
        return RecoveryErrorReason.missingPrerequisiteEvidence;
      case 'alreadyExists':
        return RecoveryErrorReason.alreadyExists;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "RecoveryErrorReason"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
