import '../models/recovery_models.dart';

/// Input payload when a teacher assigns a targeted intervention task.
class AssignRecoveryTaskRequest {
  const AssignRecoveryTaskRequest({
    required this.planId,
    required this.studentId,
    required this.courseId,
    required this.conceptId,
    required this.conceptTitle,
    required this.title,
    required this.rationale,
    required this.estimatedMinutes,
    required this.priority,
    this.pinToTop = true,
  });

  final String planId;
  final String studentId;
  final String courseId;
  final String conceptId;
  final String conceptTitle;
  final String title;
  final String rationale;
  final int estimatedMinutes;
  final RecoveryPriority priority;
  final bool pinToTop;
}

/// Repository abstraction separating Student & Teacher Recovery screens from
/// in-memory development fixtures vs. future Serverpod Recovery endpoints.
abstract interface class RecoveryRepository {
  /// Maps to proposed `recovery.getMyPlan({courseId})`.
  Future<StudentRecoveryPlanSnapshot> getStudentPlan({
    String? courseId,
    RecoveryTaskStatus? statusFilter,
  });

  /// Maps to proposed `recovery.updateDailyBudget(dailyMinutes)`.
  Future<StudentRecoveryPlanSnapshot> updateDailyBudget(int dailyMinutes);

  /// Maps to proposed `recovery.updateTaskStatus(taskId, status)`.
  Future<StudentRecoveryPlanSnapshot> updateTaskStatus({
    required String taskId,
    required RecoveryTaskStatus status,
  });

  /// Maps to proposed `teacherRecovery.listCohortPlans({courseId, filter, query})`.
  Future<TeacherRecoverySnapshot> getTeacherRecoveryPlans({
    String? courseId,
    TeacherRecoveryFilter filter = TeacherRecoveryFilter.all,
    String? query,
  });

  /// Maps to proposed `teacherRecovery.getStudentPlanDetail(planId)`.
  Future<TeacherStudentRecoverySummary> getTeacherStudentPlanDetail(
    String planId,
  );

  /// Maps to proposed `teacherRecovery.toggleTaskPin(planId, taskId, pinned)`.
  Future<TeacherStudentRecoverySummary> toggleTaskPin({
    required String planId,
    required String taskId,
    required bool pinned,
  });

  /// Maps to proposed `teacherRecovery.assignInterventionTask(AssignTaskDto)`.
  Future<TeacherStudentRecoverySummary> assignInterventionTask(
    AssignRecoveryTaskRequest request,
  );

  /// Maps to proposed `teacherRecovery.saveGuidanceNote(planId, note)`.
  Future<TeacherStudentRecoverySummary> saveTeacherGuidanceNote({
    required String planId,
    required String guidanceNote,
  });
}
