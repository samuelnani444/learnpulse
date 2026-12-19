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
import 'package:serverpod/serverpod.dart' as _is;

abstract class PdfIngestionFutureCallProcessDocumentModel
    implements _is.SerializableModel, _is.ProtocolSerialization {
  PdfIngestionFutureCallProcessDocumentModel._({required this.documentId});

  factory PdfIngestionFutureCallProcessDocumentModel({
    required _is.UuidValue documentId,
  }) = _PdfIngestionFutureCallProcessDocumentModelImpl;

  factory PdfIngestionFutureCallProcessDocumentModel.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PdfIngestionFutureCallProcessDocumentModel(
      documentId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['documentId'],
      ),
    );
  }

  _is.UuidValue documentId;

  /// Returns a shallow copy of this [PdfIngestionFutureCallProcessDocumentModel]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PdfIngestionFutureCallProcessDocumentModel copyWith({
    _is.UuidValue? documentId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PdfIngestionFutureCallProcessDocumentModel',
      'documentId': documentId.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _PdfIngestionFutureCallProcessDocumentModelImpl
    extends PdfIngestionFutureCallProcessDocumentModel {
  _PdfIngestionFutureCallProcessDocumentModelImpl({
    required _is.UuidValue documentId,
  }) : super._(documentId: documentId);

  /// Returns a shallow copy of this [PdfIngestionFutureCallProcessDocumentModel]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PdfIngestionFutureCallProcessDocumentModel copyWith({
    _is.UuidValue? documentId,
  }) {
    return PdfIngestionFutureCallProcessDocumentModel(
      documentId: documentId ?? this.documentId,
    );
  }
}
