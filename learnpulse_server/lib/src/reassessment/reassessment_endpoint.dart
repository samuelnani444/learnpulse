import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'reassessment_service.dart';

/// Authenticated endpoint for personalized reassessments and deterministic
/// mastery improvement analytics.
class ReassessmentEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<ReassessmentDetailDto> createMyReassessment(
    Session session,
    String courseId,
  ) async {
    return ReassessmentService.createMyReassessment(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<List<ReassessmentSummaryDto>> getMyReassessments(
    Session session,
    String courseId,
  ) async {
    return ReassessmentService.getMyReassessments(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<ReassessmentDetailDto> getMyReassessmentDetails(
    Session session,
    String reassessmentId,
  ) async {
    return ReassessmentService.getMyReassessmentDetails(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      reassessmentId: _parseUuid(reassessmentId, fieldName: 'Reassessment ID'),
    );
  }

  Future<AttemptSessionDto> startReassessment(
    Session session,
    String reassessmentId,
  ) async {
    return ReassessmentService.startReassessment(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      reassessmentId: _parseUuid(reassessmentId, fieldName: 'Reassessment ID'),
    );
  }

  Future<AttemptResultDto> submitReassessment(
    Session session,
    String attemptId,
  ) async {
    return ReassessmentService.submitReassessment(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      attemptId: _parseUuid(attemptId, fieldName: 'Attempt ID'),
    );
  }

  Future<CourseImprovementSummaryDto> getMyImprovementSummary(
    Session session,
    String courseId,
  ) async {
    return ReassessmentService.getMyImprovementSummary(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<ConceptImprovementDto> getMyConceptImprovement(
    Session session,
    String courseId,
    String conceptId,
  ) async {
    return ReassessmentService.getMyConceptImprovement(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
      conceptId: _parseUuid(conceptId, fieldName: 'Concept ID'),
    );
  }

  Future<StudentImprovementHistoryDto> getMyImprovementHistory(
    Session session,
    String courseId,
  ) async {
    return ReassessmentService.getMyImprovementHistory(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<List<ImprovementTrendDto>> getMyImprovementTrends(
    Session session,
    String courseId,
  ) async {
    return ReassessmentService.getMyImprovementTrends(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  UuidValue _requireAuthUserId(Session session) {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw ReassessmentException(
        reason: ReassessmentErrorReason.forbidden,
        message: 'Authentication is required.',
      );
    }
    return authUserId;
  }

  UuidValue _parseUuid(String raw, {required String fieldName}) {
    try {
      return UuidValue.withValidation(raw.trim());
    } on FormatException {
      throw ReassessmentException(
        reason: ReassessmentErrorReason.invalidInput,
        message: '$fieldName must be a valid UUID.',
      );
    }
  }
}
