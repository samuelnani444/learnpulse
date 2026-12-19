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

/// Verified source-document citation backing a concept.
abstract class ConceptSourceRefDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConceptSourceRefDto._({
    required this.documentId,
    required this.documentFileName,
    required this.pageNumber,
    this.excerpt,
  });

  factory ConceptSourceRefDto({
    required String documentId,
    required String documentFileName,
    required int pageNumber,
    String? excerpt,
  }) = _ConceptSourceRefDtoImpl;

  factory ConceptSourceRefDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConceptSourceRefDto(
      documentId: jsonSerialization['documentId'] as String,
      documentFileName: jsonSerialization['documentFileName'] as String,
      pageNumber: jsonSerialization['pageNumber'] as int,
      excerpt: jsonSerialization['excerpt'] as String?,
    );
  }

  String documentId;

  String documentFileName;

  int pageNumber;

  String? excerpt;

  /// Returns a shallow copy of this [ConceptSourceRefDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConceptSourceRefDto copyWith({
    String? documentId,
    String? documentFileName,
    int? pageNumber,
    String? excerpt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConceptSourceRefDto',
      'documentId': documentId,
      'documentFileName': documentFileName,
      'pageNumber': pageNumber,
      if (excerpt != null) 'excerpt': excerpt,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConceptSourceRefDto',
      'documentId': documentId,
      'documentFileName': documentFileName,
      'pageNumber': pageNumber,
      if (excerpt != null) 'excerpt': excerpt,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConceptSourceRefDtoImpl extends ConceptSourceRefDto {
  _ConceptSourceRefDtoImpl({
    required String documentId,
    required String documentFileName,
    required int pageNumber,
    String? excerpt,
  }) : super._(
         documentId: documentId,
         documentFileName: documentFileName,
         pageNumber: pageNumber,
         excerpt: excerpt,
       );

  /// Returns a shallow copy of this [ConceptSourceRefDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConceptSourceRefDto copyWith({
    String? documentId,
    String? documentFileName,
    int? pageNumber,
    Object? excerpt = _Undefined,
  }) {
    return ConceptSourceRefDto(
      documentId: documentId ?? this.documentId,
      documentFileName: documentFileName ?? this.documentFileName,
      pageNumber: pageNumber ?? this.pageNumber,
      excerpt: excerpt is String? ? excerpt : this.excerpt,
    );
  }
}
