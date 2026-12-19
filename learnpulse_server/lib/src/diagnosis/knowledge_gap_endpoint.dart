import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'knowledge_gap_service.dart';

/// Authenticated endpoint for deterministic knowledge gap diagnosis.
///
/// Students always derive identity from `session.authenticated.authUserId`.
/// Teachers access only courses they own and reference students strictly by
/// opaque `studentEnrollmentId` (never exposing raw `authUserId`).
class KnowledgeGapEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<DiagnosisSummaryDto> diagnoseMyCourse(
    Session session,
    String courseId,
  ) async {
    return KnowledgeGapService.diagnoseMyCourse(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<DiagnosisSummaryDto> refreshDiagnosis(
    Session session,
    String courseId,
  ) async {
    return KnowledgeGapService.diagnoseMyCourse(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<List<KnowledgeGapDto>> getMyKnowledgeGaps(
    Session session,
    String courseId,
  ) async {
    return KnowledgeGapService.getMyKnowledgeGaps(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<KnowledgeGapDto> getMyConceptDiagnosis(
    Session session,
    String courseId,
    String conceptId,
  ) async {
    return KnowledgeGapService.getMyConceptDiagnosis(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
      conceptId: _parseUuid(conceptId, fieldName: 'Concept ID'),
    );
  }

  Future<DiagnosisSummaryDto> getMyDiagnosisSummary(
    Session session,
    String courseId,
  ) async {
    return KnowledgeGapService.getMyDiagnosisSummary(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<TeacherCourseGapSummaryDto> getTeacherCourseGapSummary(
    Session session,
    String courseId,
  ) async {
    return KnowledgeGapService.getTeacherCourseGapSummary(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<List<KnowledgeGapDto>> getTeacherStudentGaps(
    Session session,
    String courseId,
    String studentEnrollmentId,
  ) async {
    return KnowledgeGapService.getTeacherStudentGaps(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
      studentEnrollmentId: _parseUuid(
        studentEnrollmentId,
        fieldName: 'Student enrollment ID',
      ),
    );
  }

  UuidValue _requireAuthUserId(Session session) {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw DiagnosisException(
        reason: DiagnosisErrorReason.forbidden,
        message: 'Authentication is required.',
      );
    }
    return authUserId;
  }

  UuidValue _parseUuid(String raw, {required String fieldName}) {
    try {
      return UuidValue.withValidation(raw.trim());
    } on FormatException {
      throw DiagnosisException(
        reason: DiagnosisErrorReason.invalidInput,
        message: '$fieldName must be a valid UUID.',
      );
    }
  }
}
