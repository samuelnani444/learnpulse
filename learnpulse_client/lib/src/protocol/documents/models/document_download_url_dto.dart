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

/// Short-lived signed download URL for an authorized private document.
abstract class DocumentDownloadUrlDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DocumentDownloadUrlDto._({
    required this.documentId,
    required this.url,
    required this.expiresInSeconds,
  });

  factory DocumentDownloadUrlDto({
    required String documentId,
    required String url,
    required int expiresInSeconds,
  }) = _DocumentDownloadUrlDtoImpl;

  factory DocumentDownloadUrlDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DocumentDownloadUrlDto(
      documentId: jsonSerialization['documentId'] as String,
      url: jsonSerialization['url'] as String,
      expiresInSeconds: jsonSerialization['expiresInSeconds'] as int,
    );
  }

  String documentId;

  String url;

  int expiresInSeconds;

  /// Returns a shallow copy of this [DocumentDownloadUrlDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DocumentDownloadUrlDto copyWith({
    String? documentId,
    String? url,
    int? expiresInSeconds,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DocumentDownloadUrlDto',
      'documentId': documentId,
      'url': url,
      'expiresInSeconds': expiresInSeconds,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DocumentDownloadUrlDto',
      'documentId': documentId,
      'url': url,
      'expiresInSeconds': expiresInSeconds,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DocumentDownloadUrlDtoImpl extends DocumentDownloadUrlDto {
  _DocumentDownloadUrlDtoImpl({
    required String documentId,
    required String url,
    required int expiresInSeconds,
  }) : super._(
         documentId: documentId,
         url: url,
         expiresInSeconds: expiresInSeconds,
       );

  /// Returns a shallow copy of this [DocumentDownloadUrlDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DocumentDownloadUrlDto copyWith({
    String? documentId,
    String? url,
    int? expiresInSeconds,
  }) {
    return DocumentDownloadUrlDto(
      documentId: documentId ?? this.documentId,
      url: url ?? this.url,
      expiresInSeconds: expiresInSeconds ?? this.expiresInSeconds,
    );
  }
}
