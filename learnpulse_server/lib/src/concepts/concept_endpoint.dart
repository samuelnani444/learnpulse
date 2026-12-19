import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../courses/course_validator.dart';
import '../generated/protocol.dart';
import 'concept_graph_service.dart';

/// Authenticated endpoint for AI concept extraction, teacher concept review,
/// and prerequisite DAG management.
class ConceptEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<AiJobDto> triggerExtraction(
    Session session,
    String documentId,
  ) async {
    return ConceptGraphService.instance.triggerExtraction(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      documentId: _parseUuid(documentId, fieldName: 'Document ID'),
    );
  }

  Future<List<ConceptDto>> getCourseConcepts(
    Session session,
    String courseId, {
    bool includeDrafts = false,
  }) async {
    return ConceptGraphService.instance.getCourseConcepts(
      session,
      authUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
      includeDrafts: includeDrafts,
    );
  }

  Future<ConceptGraphDto> getConceptGraph(
    Session session,
    String courseId,
  ) async {
    return ConceptGraphService.instance.getConceptGraph(
      session,
      authUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<ConceptDto> reviewConcept(
    Session session,
    String conceptId,
    ConceptStatus status, {
    ConceptReviewRequest? edits,
  }) async {
    return ConceptGraphService.instance.reviewConcept(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      conceptId: _parseUuid(conceptId, fieldName: 'Concept ID'),
      status: status,
      edits: edits,
    );
  }

  Future<ConceptPrerequisiteEdgeDto> addPrerequisite(
    Session session,
    String conceptId,
    String prerequisiteConceptId, {
    String? rationale,
  }) async {
    return ConceptGraphService.instance.addPrerequisite(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      conceptId: _parseUuid(conceptId, fieldName: 'Concept ID'),
      prerequisiteConceptId: _parseUuid(
        prerequisiteConceptId,
        fieldName: 'Prerequisite concept ID',
      ),
      rationale: rationale,
    );
  }

  Future<void> removePrerequisite(
    Session session,
    String edgeId,
  ) async {
    return ConceptGraphService.instance.removePrerequisite(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      edgeId: _parseUuid(edgeId, fieldName: 'Edge ID'),
    );
  }

  UuidValue _requireAuthUserId(Session session) {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw ConceptException(
        reason: ConceptErrorReason.forbidden,
        message: 'Authentication is required.',
      );
    }
    return authUserId;
  }

  UuidValue _parseUuid(String raw, {required String fieldName}) {
    try {
      return UuidValue.fromString(
        CourseValidator.validateUuid(raw, fieldName: fieldName),
      );
    } on FormatException catch (e) {
      throw ConceptException(
        reason: ConceptErrorReason.invalidInput,
        message: e.message,
      );
    }
  }
}
