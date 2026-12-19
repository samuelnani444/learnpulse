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
import '../../dashboard/models/dashboard_error_reason.dart' as _iri5vpzv;

/// Typed exception returned by dashboard and learning progress endpoints.
abstract class DashboardException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  DashboardException._({
    required this.reason,
    required this.message,
  });

  factory DashboardException({
    required _iri5vpzv.DashboardErrorReason reason,
    required String message,
  }) = _DashboardExceptionImpl;

  factory DashboardException.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardException(
      reason: _iri5vpzv.DashboardErrorReason.fromJson(
        (jsonSerialization['reason'] as String),
      ),
      message: jsonSerialization['message'] as String,
    );
  }

  _iri5vpzv.DashboardErrorReason reason;

  String message;

  /// Returns a shallow copy of this [DashboardException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardException copyWith({
    _iri5vpzv.DashboardErrorReason? reason,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  String toString() {
    return 'DashboardException(reason: $reason, message: $message)';
  }
}

class _DashboardExceptionImpl extends DashboardException {
  _DashboardExceptionImpl({
    required _iri5vpzv.DashboardErrorReason reason,
    required String message,
  }) : super._(
         reason: reason,
         message: message,
       );

  /// Returns a shallow copy of this [DashboardException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardException copyWith({
    _iri5vpzv.DashboardErrorReason? reason,
    String? message,
  }) {
    return DashboardException(
      reason: reason ?? this.reason,
      message: message ?? this.message,
    );
  }
}
