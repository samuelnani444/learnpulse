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

/// Machine-readable error reasons for reassessment and improvement endpoints.
enum ReassessmentErrorReason implements _isc.SerializableModel {
  forbidden,
  notFound,
  notEnrolled,
  invalidInput,
  invalidState,
  insufficientEvidence,
  insufficientFreshQuestions,
  llmError;

  static ReassessmentErrorReason fromJson(String name) {
    switch (name) {
      case 'forbidden':
        return ReassessmentErrorReason.forbidden;
      case 'notFound':
        return ReassessmentErrorReason.notFound;
      case 'notEnrolled':
        return ReassessmentErrorReason.notEnrolled;
      case 'invalidInput':
        return ReassessmentErrorReason.invalidInput;
      case 'invalidState':
        return ReassessmentErrorReason.invalidState;
      case 'insufficientEvidence':
        return ReassessmentErrorReason.insufficientEvidence;
      case 'insufficientFreshQuestions':
        return ReassessmentErrorReason.insufficientFreshQuestions;
      case 'llmError':
        return ReassessmentErrorReason.llmError;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "ReassessmentErrorReason"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
