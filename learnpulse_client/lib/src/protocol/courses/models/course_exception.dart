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
import '../../courses/models/course_error_reason.dart' as _il5il6ir;

/// Typed exception returned for course and enrollment validation or auth errors.
abstract class CourseException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  CourseException._({
    required this.reason,
    required this.message,
  });

  factory CourseException({
    required _il5il6ir.CourseErrorReason reason,
    required String message,
  }) = _CourseExceptionImpl;

  factory CourseException.fromJson(Map<String, dynamic> jsonSerialization) {
    return CourseException(
      reason: _il5il6ir.CourseErrorReason.fromJson(
        (jsonSerialization['reason'] as String),
      ),
      message: jsonSerialization['message'] as String,
    );
  }

  _il5il6ir.CourseErrorReason reason;

  String message;

  /// Returns a shallow copy of this [CourseException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CourseException copyWith({
    _il5il6ir.CourseErrorReason? reason,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CourseException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CourseException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  String toString() {
    return 'CourseException(reason: $reason, message: $message)';
  }
}

class _CourseExceptionImpl extends CourseException {
  _CourseExceptionImpl({
    required _il5il6ir.CourseErrorReason reason,
    required String message,
  }) : super._(
         reason: reason,
         message: message,
       );

  /// Returns a shallow copy of this [CourseException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CourseException copyWith({
    _il5il6ir.CourseErrorReason? reason,
    String? message,
  }) {
    return CourseException(
      reason: reason ?? this.reason,
      message: message ?? this.message,
    );
  }
}
