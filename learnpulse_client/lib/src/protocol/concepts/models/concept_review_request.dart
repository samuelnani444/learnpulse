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
import '../../concepts/models/difficulty_level.dart' as _iff3k3kv;

/// Optional teacher edits supplied when reviewing an extracted concept.
abstract class ConceptReviewRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConceptReviewRequest._({
    this.title,
    this.description,
    this.difficulty,
  });

  factory ConceptReviewRequest({
    String? title,
    String? description,
    _iff3k3kv.DifficultyLevel? difficulty,
  }) = _ConceptReviewRequestImpl;

  factory ConceptReviewRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ConceptReviewRequest(
      title: jsonSerialization['title'] as String?,
      description: jsonSerialization['description'] as String?,
      difficulty: jsonSerialization['difficulty'] == null
          ? null
          : _iff3k3kv.DifficultyLevel.fromJson(
              (jsonSerialization['difficulty'] as String),
            ),
    );
  }

  String? title;

  String? description;

  _iff3k3kv.DifficultyLevel? difficulty;

  /// Returns a shallow copy of this [ConceptReviewRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConceptReviewRequest copyWith({
    String? title,
    String? description,
    _iff3k3kv.DifficultyLevel? difficulty,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConceptReviewRequest',
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (difficulty != null) 'difficulty': difficulty?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConceptReviewRequest',
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (difficulty != null) 'difficulty': difficulty?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConceptReviewRequestImpl extends ConceptReviewRequest {
  _ConceptReviewRequestImpl({
    String? title,
    String? description,
    _iff3k3kv.DifficultyLevel? difficulty,
  }) : super._(
         title: title,
         description: description,
         difficulty: difficulty,
       );

  /// Returns a shallow copy of this [ConceptReviewRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConceptReviewRequest copyWith({
    Object? title = _Undefined,
    Object? description = _Undefined,
    Object? difficulty = _Undefined,
  }) {
    return ConceptReviewRequest(
      title: title is String? ? title : this.title,
      description: description is String? ? description : this.description,
      difficulty: difficulty is _iff3k3kv.DifficultyLevel?
          ? difficulty
          : this.difficulty,
    );
  }
}
