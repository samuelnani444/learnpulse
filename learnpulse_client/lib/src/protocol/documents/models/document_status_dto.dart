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
import '../../documents/models/document_status.dart' as _iwoge0r8;

/// Lightweight processing status DTO for polling PDF ingestion progress.
abstract class DocumentStatusDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DocumentStatusDto._({
    required this.documentId,
    required this.status,
    this.pageCount,
    required this.chunkCount,
    this.errorCode,
    this.errorMessage,
    required this.updatedAt,
  });

  factory DocumentStatusDto({
    required String documentId,
    required _iwoge0r8.DocumentStatus status,
    int? pageCount,
    required int chunkCount,
    String? errorCode,
    String? errorMessage,
    required DateTime updatedAt,
  }) = _DocumentStatusDtoImpl;

  factory DocumentStatusDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return DocumentStatusDto(
      documentId: jsonSerialization['documentId'] as String,
      status: _iwoge0r8.DocumentStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      pageCount: jsonSerialization['pageCount'] as int?,
      chunkCount: jsonSerialization['chunkCount'] as int,
      errorCode: jsonSerialization['errorCode'] as String?,
      errorMessage: jsonSerialization['errorMessage'] as String?,
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  String documentId;

  _iwoge0r8.DocumentStatus status;

  int? pageCount;

  int chunkCount;

  String? errorCode;

  String? errorMessage;

  DateTime updatedAt;

  /// Returns a shallow copy of this [DocumentStatusDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DocumentStatusDto copyWith({
    String? documentId,
    _iwoge0r8.DocumentStatus? status,
    int? pageCount,
    int? chunkCount,
    String? errorCode,
    String? errorMessage,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DocumentStatusDto',
      'documentId': documentId,
      'status': status.toJson(),
      if (pageCount != null) 'pageCount': pageCount,
      'chunkCount': chunkCount,
      if (errorCode != null) 'errorCode': errorCode,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DocumentStatusDto',
      'documentId': documentId,
      'status': status.toJson(),
      if (pageCount != null) 'pageCount': pageCount,
      'chunkCount': chunkCount,
      if (errorCode != null) 'errorCode': errorCode,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DocumentStatusDtoImpl extends DocumentStatusDto {
  _DocumentStatusDtoImpl({
    required String documentId,
    required _iwoge0r8.DocumentStatus status,
    int? pageCount,
    required int chunkCount,
    String? errorCode,
    String? errorMessage,
    required DateTime updatedAt,
  }) : super._(
         documentId: documentId,
         status: status,
         pageCount: pageCount,
         chunkCount: chunkCount,
         errorCode: errorCode,
         errorMessage: errorMessage,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DocumentStatusDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DocumentStatusDto copyWith({
    String? documentId,
    _iwoge0r8.DocumentStatus? status,
    Object? pageCount = _Undefined,
    int? chunkCount,
    Object? errorCode = _Undefined,
    Object? errorMessage = _Undefined,
    DateTime? updatedAt,
  }) {
    return DocumentStatusDto(
      documentId: documentId ?? this.documentId,
      status: status ?? this.status,
      pageCount: pageCount is int? ? pageCount : this.pageCount,
      chunkCount: chunkCount ?? this.chunkCount,
      errorCode: errorCode is String? ? errorCode : this.errorCode,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
