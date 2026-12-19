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
import '../../reassessment/models/reassessment_error_reason.dart' as _ipjgc5e7;

/// Typed exception raised by reassessment and improvement endpoints.
abstract class ReassessmentException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  ReassessmentException._({
    required this.reason,
    required this.message,
  });

  factory ReassessmentException({
    required _ipjgc5e7.ReassessmentErrorReason reason,
    required String message,
  }) = _ReassessmentExceptionImpl;

  factory ReassessmentException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ReassessmentException(
      reason: _ipjgc5e7.ReassessmentErrorReason.fromJson(
        (jsonSerialization['reason'] as String),
      ),
      message: jsonSerialization['message'] as String,
    );
  }

  _ipjgc5e7.ReassessmentErrorReason reason;

  String message;

  /// Returns a shallow copy of this [ReassessmentException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReassessmentException copyWith({
    _ipjgc5e7.ReassessmentErrorReason? reason,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReassessmentException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReassessmentException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  String toString() {
    return 'ReassessmentException(reason: $reason, message: $message)';
  }
}

class _ReassessmentExceptionImpl extends ReassessmentException {
  _ReassessmentExceptionImpl({
    required _ipjgc5e7.ReassessmentErrorReason reason,
    required String message,
  }) : super._(
         reason: reason,
         message: message,
       );

  /// Returns a shallow copy of this [ReassessmentException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReassessmentException copyWith({
    _ipjgc5e7.ReassessmentErrorReason? reason,
    String? message,
  }) {
    return ReassessmentException(
      reason: reason ?? this.reason,
      message: message ?? this.message,
    );
  }
}
