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
import '../../assessments/models/assessment_error_reason.dart' as _icv4q4z2;

/// Typed exception returned for assessment validation, state, or auth errors.
abstract class AssessmentException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  AssessmentException._({
    required this.reason,
    required this.message,
  });

  factory AssessmentException({
    required _icv4q4z2.AssessmentErrorReason reason,
    required String message,
  }) = _AssessmentExceptionImpl;

  factory AssessmentException.fromJson(Map<String, dynamic> jsonSerialization) {
    return AssessmentException(
      reason: _icv4q4z2.AssessmentErrorReason.fromJson(
        (jsonSerialization['reason'] as String),
      ),
      message: jsonSerialization['message'] as String,
    );
  }

  _icv4q4z2.AssessmentErrorReason reason;

  String message;

  /// Returns a shallow copy of this [AssessmentException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AssessmentException copyWith({
    _icv4q4z2.AssessmentErrorReason? reason,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssessmentException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AssessmentException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  String toString() {
    return 'AssessmentException(reason: $reason, message: $message)';
  }
}

class _AssessmentExceptionImpl extends AssessmentException {
  _AssessmentExceptionImpl({
    required _icv4q4z2.AssessmentErrorReason reason,
    required String message,
  }) : super._(
         reason: reason,
         message: message,
       );

  /// Returns a shallow copy of this [AssessmentException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AssessmentException copyWith({
    _icv4q4z2.AssessmentErrorReason? reason,
    String? message,
  }) {
    return AssessmentException(
      reason: reason ?? this.reason,
      message: message ?? this.message,
    );
  }
}
