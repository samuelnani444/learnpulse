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

/// Short-lived direct upload authorization returned to the owning teacher.
abstract class DocumentUploadTicketDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DocumentUploadTicketDto._({
    required this.documentId,
    required this.uploadDescription,
    required this.expiresInSeconds,
    required this.maxFileSizeBytes,
  });

  factory DocumentUploadTicketDto({
    required String documentId,
    required String uploadDescription,
    required int expiresInSeconds,
    required int maxFileSizeBytes,
  }) = _DocumentUploadTicketDtoImpl;

  factory DocumentUploadTicketDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DocumentUploadTicketDto(
      documentId: jsonSerialization['documentId'] as String,
      uploadDescription: jsonSerialization['uploadDescription'] as String,
      expiresInSeconds: jsonSerialization['expiresInSeconds'] as int,
      maxFileSizeBytes: jsonSerialization['maxFileSizeBytes'] as int,
    );
  }

  String documentId;

  String uploadDescription;

  int expiresInSeconds;

  int maxFileSizeBytes;

  /// Returns a shallow copy of this [DocumentUploadTicketDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DocumentUploadTicketDto copyWith({
    String? documentId,
    String? uploadDescription,
    int? expiresInSeconds,
    int? maxFileSizeBytes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DocumentUploadTicketDto',
      'documentId': documentId,
      'uploadDescription': uploadDescription,
      'expiresInSeconds': expiresInSeconds,
      'maxFileSizeBytes': maxFileSizeBytes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DocumentUploadTicketDto',
      'documentId': documentId,
      'uploadDescription': uploadDescription,
      'expiresInSeconds': expiresInSeconds,
      'maxFileSizeBytes': maxFileSizeBytes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DocumentUploadTicketDtoImpl extends DocumentUploadTicketDto {
  _DocumentUploadTicketDtoImpl({
    required String documentId,
    required String uploadDescription,
    required int expiresInSeconds,
    required int maxFileSizeBytes,
  }) : super._(
         documentId: documentId,
         uploadDescription: uploadDescription,
         expiresInSeconds: expiresInSeconds,
         maxFileSizeBytes: maxFileSizeBytes,
       );

  /// Returns a shallow copy of this [DocumentUploadTicketDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DocumentUploadTicketDto copyWith({
    String? documentId,
    String? uploadDescription,
    int? expiresInSeconds,
    int? maxFileSizeBytes,
  }) {
    return DocumentUploadTicketDto(
      documentId: documentId ?? this.documentId,
      uploadDescription: uploadDescription ?? this.uploadDescription,
      expiresInSeconds: expiresInSeconds ?? this.expiresInSeconds,
      maxFileSizeBytes: maxFileSizeBytes ?? this.maxFileSizeBytes,
    );
  }
}
