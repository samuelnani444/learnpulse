import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'recovery_plan_service.dart';

/// Authenticated endpoint for personalized recovery plans, verified activity
/// completion, and anonymized teacher recovery summaries.
class RecoveryPlanEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<RecoveryPlanDetailDto?> generateMyRecoveryPlan(
    Session session,
    String courseId,
  ) async {
    return RecoveryPlanService.generateMyRecoveryPlan(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<RecoveryPlanDetailDto?> getMyActiveRecoveryPlan(
    Session session,
    String courseId,
  ) async {
    return RecoveryPlanService.getMyActiveRecoveryPlan(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<List<RecoveryPlanSummaryDto>> getMyRecoveryPlans(
    Session session,
    String courseId,
  ) async {
    return RecoveryPlanService.getMyRecoveryPlans(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<RecoveryPlanDetailDto> getRecoveryPlanDetails(
    Session session,
    String planId,
  ) async {
    return RecoveryPlanService.getRecoveryPlanDetails(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      planId: _parseUuid(planId, fieldName: 'Plan ID'),
    );
  }

  Future<RecoveryProgressDto> completeRecoveryActivity(
    Session session,
    String activityId,
  ) async {
    return RecoveryPlanService.completeRecoveryActivity(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      activityId: _parseUuid(activityId, fieldName: 'Activity ID'),
    );
  }

  Future<RecoveryProgressDto> getRecoveryProgress(
    Session session,
    String planId,
  ) async {
    return RecoveryPlanService.getRecoveryProgress(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      planId: _parseUuid(planId, fieldName: 'Plan ID'),
    );
  }

  Future<RecoveryPlanSummaryDto> cancelRecoveryPlan(
    Session session,
    String planId,
  ) async {
    return RecoveryPlanService.cancelRecoveryPlan(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      planId: _parseUuid(planId, fieldName: 'Plan ID'),
    );
  }

  Future<StudentStudyBudgetDto> getMyStudyBudget(Session session) async {
    return RecoveryPlanService.getMyStudyBudget(
      session,
      studentAuthUserId: _requireAuthUserId(session),
    );
  }

  Future<StudentStudyBudgetDto> updateMyStudyBudget(
    Session session,
    int dailyStudyBudgetMinutes,
  ) async {
    return RecoveryPlanService.updateMyStudyBudget(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      dailyStudyBudgetMinutes: dailyStudyBudgetMinutes,
    );
  }

  Future<RecoveryProgressDto> updateRecoveryActivityStatus(
    Session session,
    String activityId,
    UpdateRecoveryTaskRequest request,
  ) async {
    return RecoveryPlanService.updateRecoveryActivityStatus(
      session,
      studentAuthUserId: _requireAuthUserId(session),
      activityId: _parseUuid(activityId, fieldName: 'Activity ID'),
      targetStatus: request.status,
    );
  }

  Future<TeacherRecoverySummaryDto> getTeacherRecoverySummary(
    Session session,
    String courseId,
  ) async {
    return RecoveryPlanService.getTeacherRecoverySummary(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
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
