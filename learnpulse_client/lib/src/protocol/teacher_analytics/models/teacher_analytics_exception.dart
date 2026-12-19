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
import '../../teacher_analytics/models/teacher_analytics_error_reason.dart'
    as _ixfbd61w;

/// Typed exception raised by teacher dashboard and analytics endpoints.
abstract class TeacherAnalyticsException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  TeacherAnalyticsException._({
    required this.reason,
    required this.message,
  });

  factory TeacherAnalyticsException({
    required _ixfbd61w.TeacherAnalyticsErrorReason reason,
    required String message,
  }) = _TeacherAnalyticsExceptionImpl;

  factory TeacherAnalyticsException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherAnalyticsException(
      reason: _ixfbd61w.TeacherAnalyticsErrorReason.fromJson(
        (jsonSerialization['reason'] as String),
      ),
      message: jsonSerialization['message'] as String,
    );
  }

  _ixfbd61w.TeacherAnalyticsErrorReason reason;

  String message;

  /// Returns a shallow copy of this [TeacherAnalyticsException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherAnalyticsException copyWith({
    _ixfbd61w.TeacherAnalyticsErrorReason? reason,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherAnalyticsException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherAnalyticsException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  String toString() {
    return 'TeacherAnalyticsException(reason: $reason, message: $message)';
  }
}

class _TeacherAnalyticsExceptionImpl extends TeacherAnalyticsException {
  _TeacherAnalyticsExceptionImpl({
    required _ixfbd61w.TeacherAnalyticsErrorReason reason,
    required String message,
  }) : super._(
         reason: reason,
         message: message,
       );

  /// Returns a shallow copy of this [TeacherAnalyticsException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherAnalyticsException copyWith({
    _ixfbd61w.TeacherAnalyticsErrorReason? reason,
    String? message,
  }) {
    return TeacherAnalyticsException(
      reason: reason ?? this.reason,
      message: message ?? this.message,
    );
  }
}
