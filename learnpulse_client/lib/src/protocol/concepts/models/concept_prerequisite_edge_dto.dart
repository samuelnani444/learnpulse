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

/// Directed prerequisite edge between two concepts in the same course.
abstract class ConceptPrerequisiteEdgeDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConceptPrerequisiteEdgeDto._({
    required this.edgeId,
    required this.courseId,
    required this.conceptId,
    required this.prerequisiteConceptId,
    this.rationale,
  });

  factory ConceptPrerequisiteEdgeDto({
    required String edgeId,
    required String courseId,
    required String conceptId,
    required String prerequisiteConceptId,
    String? rationale,
  }) = _ConceptPrerequisiteEdgeDtoImpl;

  factory ConceptPrerequisiteEdgeDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ConceptPrerequisiteEdgeDto(
      edgeId: jsonSerialization['edgeId'] as String,
      courseId: jsonSerialization['courseId'] as String,
      conceptId: jsonSerialization['conceptId'] as String,
      prerequisiteConceptId:
          jsonSerialization['prerequisiteConceptId'] as String,
      rationale: jsonSerialization['rationale'] as String?,
    );
  }

  String edgeId;

  String courseId;

  String conceptId;

  String prerequisiteConceptId;

  String? rationale;

  /// Returns a shallow copy of this [ConceptPrerequisiteEdgeDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConceptPrerequisiteEdgeDto copyWith({
    String? edgeId,
    String? courseId,
    String? conceptId,
    String? prerequisiteConceptId,
    String? rationale,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConceptPrerequisiteEdgeDto',
      'edgeId': edgeId,
      'courseId': courseId,
      'conceptId': conceptId,
      'prerequisiteConceptId': prerequisiteConceptId,
      if (rationale != null) 'rationale': rationale,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConceptPrerequisiteEdgeDto',
      'edgeId': edgeId,
      'courseId': courseId,
      'conceptId': conceptId,
      'prerequisiteConceptId': prerequisiteConceptId,
      if (rationale != null) 'rationale': rationale,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConceptPrerequisiteEdgeDtoImpl extends ConceptPrerequisiteEdgeDto {
  _ConceptPrerequisiteEdgeDtoImpl({
    required String edgeId,
    required String courseId,
    required String conceptId,
    required String prerequisiteConceptId,
    String? rationale,
  }) : super._(
         edgeId: edgeId,
         courseId: courseId,
         conceptId: conceptId,
         prerequisiteConceptId: prerequisiteConceptId,
         rationale: rationale,
       );

  /// Returns a shallow copy of this [ConceptPrerequisiteEdgeDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConceptPrerequisiteEdgeDto copyWith({
    String? edgeId,
    String? courseId,
    String? conceptId,
    String? prerequisiteConceptId,
    Object? rationale = _Undefined,
  }) {
    return ConceptPrerequisiteEdgeDto(
      edgeId: edgeId ?? this.edgeId,
      courseId: courseId ?? this.courseId,
      conceptId: conceptId ?? this.conceptId,
      prerequisiteConceptId:
          prerequisiteConceptId ?? this.prerequisiteConceptId,
      rationale: rationale is String? ? rationale : this.rationale,
    );
  }
}
