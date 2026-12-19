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
import '../../documents/models/document_error_reason.dart' as _i1pyjkaz;

/// Typed exception returned for document upload, validation, and access errors.
abstract class DocumentException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  DocumentException._({
    required this.reason,
    required this.message,
  });

  factory DocumentException({
    required _i1pyjkaz.DocumentErrorReason reason,
    required String message,
  }) = _DocumentExceptionImpl;

  factory DocumentException.fromJson(Map<String, dynamic> jsonSerialization) {
    return DocumentException(
      reason: _i1pyjkaz.DocumentErrorReason.fromJson(
        (jsonSerialization['reason'] as String),
      ),
      message: jsonSerialization['message'] as String,
    );
  }

  _i1pyjkaz.DocumentErrorReason reason;

  String message;

  /// Returns a shallow copy of this [DocumentException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DocumentException copyWith({
    _i1pyjkaz.DocumentErrorReason? reason,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DocumentException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DocumentException',
      'reason': reason.toJson(),
      'message': message,
    };
  }

  @override
  String toString() {
    return 'DocumentException(reason: $reason, message: $message)';
  }
}

class _DocumentExceptionImpl extends DocumentException {
  _DocumentExceptionImpl({
    required _i1pyjkaz.DocumentErrorReason reason,
    required String message,
  }) : super._(
         reason: reason,
         message: message,
       );

  /// Returns a shallow copy of this [DocumentException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DocumentException copyWith({
    _i1pyjkaz.DocumentErrorReason? reason,
    String? message,
  }) {
    return DocumentException(
      reason: reason ?? this.reason,
      message: message ?? this.message,
    );
  }
}
