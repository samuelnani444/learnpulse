import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'recovery_plan_service.dart';
import 'teacher_recovery_service.dart';

/// Authenticated teacher endpoint for cohort recovery plan monitoring,
/// intervention assignment, priority/pin overrides, and guidance notes.
///
/// Teachers can never mark student tasks completed or modify evidence/mastery.
class TeacherRecoveryEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<TeacherRecoverySummaryDto> getCourseRecoverySummary(
    Session session,
    String courseId,
  ) async {
    return RecoveryPlanService.getTeacherRecoverySummary(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<PaginatedTeacherRecoveryPlansDto> getCohortRecoveryPlans(
    Session session,
    String courseId, {
    int page = 1,
    int pageSize = 20,
    RecoveryPlanStatus? status,
    bool? hasPinnedOrAssigned,
  }) async {
    return TeacherRecoveryService.getCohortRecoveryPlans(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
      page: page,
      pageSize: pageSize,
      status: status,
      hasPinnedOrAssigned: hasPinnedOrAssigned,
    );
  }

  Future<RecoveryPlanDetailDto?> getStudentRecoveryPlan(
    Session session,
    String courseId,
    String studentEnrollmentId, {
    String? planId,
  }) async {
    return TeacherRecoveryService.getStudentRecoveryPlan(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
      studentEnrollmentId: _parseUuid(
        studentEnrollmentId,
        fieldName: 'Student enrollment ID',
      ),
      planId: planId == null ? null : _parseUuid(planId, fieldName: 'Plan ID'),
    );
  }

  Future<RecoveryActivityDto> assignIntervention(
    Session session,
    String courseId,
    String studentEnrollmentId,
    AssignInterventionRequest request,
  ) async {
    return TeacherRecoveryService.assignIntervention(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
      studentEnrollmentId: _parseUuid(
        studentEnrollmentId,
        fieldName: 'Student enrollment ID',
      ),
      request: request,
    );
  }

  Future<RecoveryActivityDto> updateActivityOverride(
    Session session,
    String activityId,
    TeacherActivityOverrideRequest request,
  ) async {
    return TeacherRecoveryService.updateActivityOverride(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      activityId: _parseUuid(activityId, fieldName: 'Activity ID'),
      request: request,
    );
  }

  Future<RecoveryPlanSummaryDto> updatePlanNote(
    Session session,
    String planId,
    TeacherPlanNoteRequest request,
  ) async {
    return TeacherRecoveryService.updatePlanNote(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      planId: _parseUuid(planId, fieldName: 'Plan ID'),
      request: request,
    );
  }

  UuidValue _requireAuthUserId(Session session) {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw RecoveryException(
        reason: RecoveryErrorReason.forbidden,
        message: 'Authentication is required.',
      );
    }
    return authUserId;
  }

  UuidValue _parseUuid(String raw, {required String fieldName}) {
    try {
      return UuidValue.withValidation(raw.trim());
    } on FormatException {
      throw RecoveryException(
        reason: RecoveryErrorReason.invalidInput,
        message: '$fieldName must be a valid UUID.',
      );
    }
  }
}
