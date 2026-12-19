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
import 'package:learnpulse_client/src/protocol/protocol.dart' as _ii81frjq;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../concepts/models/concept_source_ref_dto.dart' as _ik4pc333;
import '../../concepts/models/concept_status.dart' as _itx33t6b;
import '../../concepts/models/difficulty_level.dart' as _iff3k3kv;

/// Client-facing representation of a course learning concept.
abstract class ConceptDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConceptDto._({
    required this.conceptId,
    required this.courseId,
    required this.title,
    required this.slug,
    required this.description,
    required this.difficulty,
    required this.status,
    required this.sourceReferences,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ConceptDto({
    required String conceptId,
    required String courseId,
    required String title,
    required String slug,
    required String description,
    required _iff3k3kv.DifficultyLevel difficulty,
    required _itx33t6b.ConceptStatus status,
    required List<_ik4pc333.ConceptSourceRefDto> sourceReferences,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ConceptDtoImpl;

  factory ConceptDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConceptDto(
      conceptId: jsonSerialization['conceptId'] as String,
      courseId: jsonSerialization['courseId'] as String,
      title: jsonSerialization['title'] as String,
      slug: jsonSerialization['slug'] as String,
      description: jsonSerialization['description'] as String,
      difficulty: _iff3k3kv.DifficultyLevel.fromJson(
        (jsonSerialization['difficulty'] as String),
      ),
      status: _itx33t6b.ConceptStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      sourceReferences: _ii81frjq.Protocol()
          .deserialize<List<_ik4pc333.ConceptSourceRefDto>>(
            jsonSerialization['sourceReferences'],
          ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  String conceptId;

  String courseId;

  String title;

  String slug;

  String description;

  _iff3k3kv.DifficultyLevel difficulty;

  _itx33t6b.ConceptStatus status;

  List<_ik4pc333.ConceptSourceRefDto> sourceReferences;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ConceptDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConceptDto copyWith({
    String? conceptId,
    String? courseId,
    String? title,
    String? slug,
    String? description,
    _iff3k3kv.DifficultyLevel? difficulty,
    _itx33t6b.ConceptStatus? status,
    List<_ik4pc333.ConceptSourceRefDto>? sourceReferences,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConceptDto',
      'conceptId': conceptId,
      'courseId': courseId,
      'title': title,
      'slug': slug,
      'description': description,
      'difficulty': difficulty.toJson(),
      'status': status.toJson(),
      'sourceReferences': sourceReferences.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConceptDto',
      'conceptId': conceptId,
      'courseId': courseId,
      'title': title,
      'slug': slug,
      'description': description,
      'difficulty': difficulty.toJson(),
      'status': status.toJson(),
      'sourceReferences': sourceReferences.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ConceptDtoImpl extends ConceptDto {
  _ConceptDtoImpl({
    required String conceptId,
    required String courseId,
    required String title,
    required String slug,
    required String description,
    required _iff3k3kv.DifficultyLevel difficulty,
    required _itx33t6b.ConceptStatus status,
    required List<_ik4pc333.ConceptSourceRefDto> sourceReferences,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         conceptId: conceptId,
         courseId: courseId,
         title: title,
         slug: slug,
         description: description,
         difficulty: difficulty,
         status: status,
         sourceReferences: sourceReferences,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ConceptDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConceptDto copyWith({
    String? conceptId,
    String? courseId,
    String? title,
    String? slug,
    String? description,
    _iff3k3kv.DifficultyLevel? difficulty,
    _itx33t6b.ConceptStatus? status,
    List<_ik4pc333.ConceptSourceRefDto>? sourceReferences,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ConceptDto(
      conceptId: conceptId ?? this.conceptId,
      courseId: courseId ?? this.courseId,
      title: title ?? this.title,
      slug: slug ?? this.slug,
      description: description ?? this.description,
      difficulty: difficulty ?? this.difficulty,
      status: status ?? this.status,
      sourceReferences:
          sourceReferences ??
          this.sourceReferences.map((e0) => e0.copyWith()).toList(),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
