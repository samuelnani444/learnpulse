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

/// Safe error reasons returned by assessment endpoints.
enum AssessmentErrorReason implements _isc.SerializableModel {
  invalidInput,
  notFound,
  alreadyExists,
  forbidden,
  invalidState,
  llmError;

  static AssessmentErrorReason fromJson(String name) {
    switch (name) {
      case 'invalidInput':
        return AssessmentErrorReason.invalidInput;
      case 'notFound':
        return AssessmentErrorReason.notFound;
      case 'alreadyExists':
        return AssessmentErrorReason.alreadyExists;
      case 'forbidden':
        return AssessmentErrorReason.forbidden;
      case 'invalidState':
        return AssessmentErrorReason.invalidState;
      case 'llmError':
        return AssessmentErrorReason.llmError;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "AssessmentErrorReason"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
