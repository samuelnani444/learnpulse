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
import '../../concepts/models/concept_dto.dart' as _is4uwxtf;
import '../../concepts/models/concept_prerequisite_edge_dto.dart' as _i7u3bq81;

/// Consistent DAG view of concepts and prerequisite edges for a course.
abstract class ConceptGraphDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConceptGraphDto._({
    required this.courseId,
    required this.concepts,
    required this.edges,
  });

  factory ConceptGraphDto({
    required String courseId,
    required List<_is4uwxtf.ConceptDto> concepts,
    required List<_i7u3bq81.ConceptPrerequisiteEdgeDto> edges,
  }) = _ConceptGraphDtoImpl;

  factory ConceptGraphDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConceptGraphDto(
      courseId: jsonSerialization['courseId'] as String,
      concepts: _ii81frjq.Protocol().deserialize<List<_is4uwxtf.ConceptDto>>(
        jsonSerialization['concepts'],
      ),
      edges: _ii81frjq.Protocol()
          .deserialize<List<_i7u3bq81.ConceptPrerequisiteEdgeDto>>(
            jsonSerialization['edges'],
          ),
    );
  }

  String courseId;

  List<_is4uwxtf.ConceptDto> concepts;

  List<_i7u3bq81.ConceptPrerequisiteEdgeDto> edges;

  /// Returns a shallow copy of this [ConceptGraphDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConceptGraphDto copyWith({
    String? courseId,
    List<_is4uwxtf.ConceptDto>? concepts,
    List<_i7u3bq81.ConceptPrerequisiteEdgeDto>? edges,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConceptGraphDto',
      'courseId': courseId,
      'concepts': concepts.toJson(valueToJson: (v) => v.toJson()),
      'edges': edges.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConceptGraphDto',
      'courseId': courseId,
      'concepts': concepts.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'edges': edges.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ConceptGraphDtoImpl extends ConceptGraphDto {
  _ConceptGraphDtoImpl({
    required String courseId,
    required List<_is4uwxtf.ConceptDto> concepts,
    required List<_i7u3bq81.ConceptPrerequisiteEdgeDto> edges,
  }) : super._(
         courseId: courseId,
         concepts: concepts,
         edges: edges,
       );

  /// Returns a shallow copy of this [ConceptGraphDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConceptGraphDto copyWith({
    String? courseId,
    List<_is4uwxtf.ConceptDto>? concepts,
    List<_i7u3bq81.ConceptPrerequisiteEdgeDto>? edges,
  }) {
    return ConceptGraphDto(
      courseId: courseId ?? this.courseId,
      concepts: concepts ?? this.concepts.map((e0) => e0.copyWith()).toList(),
      edges: edges ?? this.edges.map((e0) => e0.copyWith()).toList(),
    );
  }
}
