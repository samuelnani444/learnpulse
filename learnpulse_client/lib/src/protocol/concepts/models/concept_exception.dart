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
import '../../concepts/models/concept_error_reason.dart' as _i44pnxw6;

/// Typed exception returned by concept and prerequisite graph endpoints.
abstract class ConceptException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  ConceptException._({
    required this.reason,
    required this.message,
  });

  factory ConceptException({
    required _i44pnxw6.ConceptErrorReason reason,
    required String message,
  }) = _ConceptExceptionImpl;

  factory ConceptException.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConceptException(
      reason: _i44pnxw6.ConceptErrorReason.fromJson(
        (jsonSerialization['reason'] as String),
      ),
      message: jsonSerialization['message'] as String,
    );
  }

  _i44pnxw6.ConceptErrorReason reason;

  String message;

  /// Returns a shallow copy of this [ConceptException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConceptException copyWith({
    _i44pnxw6.ConceptErrorReason? reason,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConceptException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConceptException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  String toString() {
    return 'ConceptException(reason: $reason, message: $message)';
  }
}

class _ConceptExceptionImpl extends ConceptException {
  _ConceptExceptionImpl({
    required _i44pnxw6.ConceptErrorReason reason,
    required String message,
  }) : super._(
         reason: reason,
         message: message,
       );

  /// Returns a shallow copy of this [ConceptException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConceptException copyWith({
    _i44pnxw6.ConceptErrorReason? reason,
    String? message,
  }) {
    return ConceptException(
      reason: reason ?? this.reason,
      message: message ?? this.message,
    );
  }
}
