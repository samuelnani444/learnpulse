import 'package:learnpulse_client/learnpulse_client.dart';

import '../../domain/models/recovery_models.dart';
import '../../domain/repositories/recovery_repository.dart';

/// Production adapter skeleton for future Serverpod Recovery endpoints.
///
/// None of these endpoints exist in `learnpulse_client` yet. Once the backend
/// developer implements server-authoritative recovery planning and teacher
/// intervention endpoints in `learnpulse_server`, map them here without modifying
/// Recovery UI screens.
class ServerpodRecoveryRepository implements RecoveryRepository {
  ServerpodRecoveryRepository(this.client);

  final Client client;

  Never _missingEndpoint(String endpointMethod) {
    throw UnimplementedError(
      'Serverpod endpoint "$endpointMethod" is not yet available in '
      'learnpulse_client. Coordinate backend schema and client generation before '
      'enabling ServerpodRecoveryRepository.',
    );
  }

  @override
  Future<StudentRecoveryPlanSnapshot> getStudentPlan({
    String? courseId,
    RecoveryTaskStatus? statusFilter,
  }) async {
    _missingEndpoint('recovery.getMyPlan');
  }

  @override
  Future<StudentRecoveryPlanSnapshot> updateDailyBudget(
    int dailyMinutes,
  ) async {
    _missingEndpoint('recovery.updateDailyBudget');
  }

  @override
  Future<StudentRecoveryPlanSnapshot> updateTaskStatus({
    required String taskId,
    required RecoveryTaskStatus status,
  }) async {
    _missingEndpoint('recovery.updateTaskStatus');
  }

  @override
  Future<TeacherRecoverySnapshot> getTeacherRecoveryPlans({
    String? courseId,
    TeacherRecoveryFilter filter = TeacherRecoveryFilter.all,
    String? query,
  }) async {
    _missingEndpoint('teacherRecovery.listCohortPlans');
  }

  @override
  Future<TeacherStudentRecoverySummary> getTeacherStudentPlanDetail(
    String planId,
  ) async {
    _missingEndpoint('teacherRecovery.getStudentPlanDetail');
  }

  @override
  Future<TeacherStudentRecoverySummary> toggleTaskPin({
    required String planId,
    required String taskId,
    required bool pinned,
  }) async {
    _missingEndpoint('teacherRecovery.toggleTaskPin');
  }

  @override
  Future<TeacherStudentRecoverySummary> assignInterventionTask(
    AssignRecoveryTaskRequest request,
  ) async {
    _missingEndpoint('teacherRecovery.assignInterventionTask');
  }

  @override
  Future<TeacherStudentRecoverySummary> saveTeacherGuidanceNote({
    required String planId,
    required String guidanceNote,
  }) async {
    _missingEndpoint('teacherRecovery.saveGuidanceNote');
  }
}
