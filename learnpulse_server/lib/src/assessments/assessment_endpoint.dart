import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'assessment_attempt_service.dart';
import 'assessment_service.dart';

/// Authenticated endpoint for diagnostic/practice assessments, student attempts,
/// safe answer saving, submission, and post-submission results.
class AssessmentEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<TeacherAssessmentDetailDto> createDiagnosticAssessment(
    Session session,
    String courseId,
    AssessmentGenerationConfig config,
  ) async {
    return AssessmentService.instance.createGeneratedAssessment(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
      type: AssessmentType.diagnostic,
      config: config,
    );
  }

  Future<TeacherAssessmentDetailDto> createPracticeAssessment(
    Session session,
    String courseId,
    AssessmentGenerationConfig config,
  ) async {
    return AssessmentService.instance.createGeneratedAssessment(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
      type: AssessmentType.practice,
      config: config,
    );
  }

  Future<TeacherAssessmentDetailDto> getTeacherAssessmentDetail(
    Session session,
    String assessmentId,
  ) async {
    return AssessmentService.instance.getTeacherAssessmentDetail(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      assessmentId: _parseUuid(assessmentId, fieldName: 'Assessment ID'),
    );
  }

  Future<AssessmentSummaryDto> publishAssessment(
    Session session,
    String assessmentId,
  ) async {
    return AssessmentService.instance.publishAssessment(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      assessmentId: _parseUuid(assessmentId, fieldName: 'Assessment ID'),
    );
  }

  Future<AssessmentSummaryDto> archiveAssessment(
    Session session,
    String assessmentId,
  ) async {
    return AssessmentService.instance.archiveAssessment(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      assessmentId: _parseUuid(assessmentId, fieldName: 'Assessment ID'),
    );
  }

  Future<List<AssessmentSummaryDto>> getCourseAssessments(
    Session session,
    String courseId,
  ) async {
    return AssessmentService.instance.getCourseAssessments(
      session,
      authUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<StudentAssessmentDto> getAssessment(
    Session session,
    String assessmentId,
  ) async {
    return AssessmentService.instance.getStudentAssessment(
      session,
      authUserId: _requireAuthUserId(session),
      assessmentId: _parseUuid(assessmentId, fieldName: 'Assessment ID'),
    );
  }

  Future<AttemptSessionDto> startAttempt(
    Session session,
    String assessmentId,
  ) async {
    return AssessmentAttemptService.instance.startAttempt(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      assessmentId: _parseUuid(assessmentId, fieldName: 'Assessment ID'),
    );
  }

  Future<SavedAnswerDto> saveAnswer(
    Session session,
    String attemptId,
    String questionId,
    SaveAnswerRequest answer,
  ) async {
    return AssessmentAttemptService.instance.saveAnswer(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      attemptId: _parseUuid(attemptId, fieldName: 'Attempt ID'),
      questionId: _parseUuid(questionId, fieldName: 'Question ID'),
      request: answer,
    );
  }

  Future<AttemptResultDto> submitAssessment(
    Session session,
    String attemptId,
  ) async {
    return AssessmentAttemptService.instance.submitAssessment(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      attemptId: _parseUuid(attemptId, fieldName: 'Attempt ID'),
    );
  }

  Future<List<AttemptSummaryDto>> getMyAttempts(
    Session session,
    String courseId,
  ) async {
    return AssessmentAttemptService.instance.getMyAttempts(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<AttemptResultDto> getAttemptResult(
    Session session,
    String attemptId,
  ) async {
    return AssessmentAttemptService.instance.getAttemptResult(
      session,
      authUserId: _requireAuthUserId(session),
      attemptId: _parseUuid(attemptId, fieldName: 'Attempt ID'),
    );
  }

  UuidValue _requireAuthUserId(Session session) {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw AssessmentException(
        reason: AssessmentErrorReason.forbidden,
        message: 'Authentication is required.',
      );
    }
    return authUserId;
  }

  UuidValue _parseUuid(String raw, {required String fieldName}) {
    try {
      return UuidValue.withValidation(raw.trim());
    } on FormatException {
      throw AssessmentException(
        reason: AssessmentErrorReason.invalidInput,
        message: '$fieldName must be a valid UUID.',
      );
    }
  }
}
