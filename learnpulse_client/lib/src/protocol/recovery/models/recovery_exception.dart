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
import '../../recovery/models/recovery_error_reason.dart' as _ixpajdyl;

/// Typed exception raised by recovery planning endpoints.
abstract class RecoveryException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  RecoveryException._({
    required this.reason,
    required this.message,
  });

  factory RecoveryException({
    required _ixpajdyl.RecoveryErrorReason reason,
    required String message,
  }) = _RecoveryExceptionImpl;

  factory RecoveryException.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecoveryException(
      reason: _ixpajdyl.RecoveryErrorReason.fromJson(
        (jsonSerialization['reason'] as String),
      ),
      message: jsonSerialization['message'] as String,
    );
  }

  _ixpajdyl.RecoveryErrorReason reason;

  String message;

  /// Returns a shallow copy of this [RecoveryException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecoveryException copyWith({
    _ixpajdyl.RecoveryErrorReason? reason,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecoveryException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecoveryException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  String toString() {
    return 'RecoveryException(reason: $reason, message: $message)';
  }
}

class _RecoveryExceptionImpl extends RecoveryException {
  _RecoveryExceptionImpl({
    required _ixpajdyl.RecoveryErrorReason reason,
    required String message,
  }) : super._(
         reason: reason,
         message: message,
       );

  /// Returns a shallow copy of this [RecoveryException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecoveryException copyWith({
    _ixpajdyl.RecoveryErrorReason? reason,
    String? message,
  }) {
    return RecoveryException(
      reason: reason ?? this.reason,
      message: message ?? this.message,
    );
  }
}
