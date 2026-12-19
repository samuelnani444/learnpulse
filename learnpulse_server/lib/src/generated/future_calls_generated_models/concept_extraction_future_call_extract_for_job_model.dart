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

abstract class ConceptExtractionFutureCallExtractForJobModel
    implements _is.SerializableModel, _is.ProtocolSerialization {
  ConceptExtractionFutureCallExtractForJobModel._({required this.jobId});

  factory ConceptExtractionFutureCallExtractForJobModel({
    required _is.UuidValue jobId,
  }) = _ConceptExtractionFutureCallExtractForJobModelImpl;

  factory ConceptExtractionFutureCallExtractForJobModel.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ConceptExtractionFutureCallExtractForJobModel(
      jobId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['jobId']),
    );
  }

  _is.UuidValue jobId;

  /// Returns a shallow copy of this [ConceptExtractionFutureCallExtractForJobModel]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ConceptExtractionFutureCallExtractForJobModel copyWith({
    _is.UuidValue? jobId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConceptExtractionFutureCallExtractForJobModel',
      'jobId': jobId.toJson(),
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

class _ConceptExtractionFutureCallExtractForJobModelImpl
    extends ConceptExtractionFutureCallExtractForJobModel {
  _ConceptExtractionFutureCallExtractForJobModelImpl({
    required _is.UuidValue jobId,
  }) : super._(jobId: jobId);

  /// Returns a shallow copy of this [ConceptExtractionFutureCallExtractForJobModel]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ConceptExtractionFutureCallExtractForJobModel copyWith({
    _is.UuidValue? jobId,
  }) {
    return ConceptExtractionFutureCallExtractForJobModel(
      jobId: jobId ?? this.jobId,
    );
  }
}
