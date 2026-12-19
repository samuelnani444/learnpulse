import '../../../../core/theme/app_colors.dart';
import '../../../assessments/domain/repositories/assessments_repository.dart';
import '../../domain/models/recovery_models.dart';
import '../../domain/repositories/recovery_repository.dart';
import '../fixtures/mock_recovery_fixtures.dart';

/// Stateful in-memory [RecoveryRepository] shared across Student & Teacher
/// Recovery workspaces during development.
///
/// - Uses deterministic topological prerequisite ordering ([RecoveryEngine.topologicalSort]).
/// - Recalculates daily schedules whenever budget or task statuses change ([RecoveryEngine.scheduleTasks]).
/// - Optionally reads [AssessmentsRepository] history (read-only) so quiz attempts
///   scoring below 75% surface deterministic recovery recommendations.
/// - Reflects teacher interventions made on Maya Lin (`plan-maya-main`) directly
///   in the Student Recovery workspace.
class MockRecoveryRepository implements RecoveryRepository {
  MockRecoveryRepository({
    this.assessmentsRepository,
    this.simulatedLatency = const Duration(milliseconds: 20),
    DateTime? now,
  }) : _courses = MockRecoveryFixtures.buildCourses(),
       _mayaPrereqNodes = MockRecoveryFixtures.buildMayaPrerequisiteNodes(
         now: now,
       ),
       _otherPlans = MockRecoveryFixtures.buildOtherCohortPlans(now: now) {
    final initialTasks = MockRecoveryFixtures.buildMayaInitialTasks(now: now);
    _mayaTasks = RecoveryEngine.scheduleTasks(
      tasks: initialTasks,
      dailyBudgetMinutes: _mayaDailyBudgetMinutes,
    );
  }

  final AssessmentsRepository? assessmentsRepository;
  final Duration simulatedLatency;

  final List<RecoveryCourseOption> _courses;
  List<PrerequisiteConceptNode> _mayaPrereqNodes;
  late List<RecoveryTaskItem> _mayaTasks;
  int _mayaDailyBudgetMinutes = 30;
  String? _mayaTeacherGuidanceNote =
      'Focus on MATH 210 Determinant Cofactors before Eigenvalues drills.';
  DateTime _mayaLastActivity = DateTime.now().subtract(
    const Duration(hours: 4),
  );

  final List<TeacherStudentRecoverySummary> _otherPlans;
  int _taskCounter = 1;

  Future<void> _delay() async {
    if (simulatedLatency > Duration.zero) {
      await Future<void>.delayed(simulatedLatency);
    }
  }

  Future<void> _syncReadOnlyAssessmentSignals() async {
    final repo = assessmentsRepository;
    if (repo == null) return;

    try {
      final snapshot = await repo.getStudentAssessments();
      for (final attempt in snapshot.history) {
        if (attempt.percentage >= 75) continue;
        final missedCount = attempt.feedback.where((f) => !f.isCorrect).length;
        if (missedCount == 0) continue;

        final dynamicTaskId = 'rec-asm-${attempt.assessmentId}';
        final alreadyTracked = _mayaTasks.any((t) => t.taskId == dynamicTaskId);
        if (!alreadyTracked) {
          final resolvedCourseId =
              _courses
                  .where((c) => c.code == attempt.courseCode)
                  .firstOrNull
                  ?.courseId ??
              'cs-204';

          final nextOrder = _mayaTasks.length + 1;
          final injected = RecoveryTaskItem(
            taskId: dynamicTaskId,
            planId: MockRecoveryFixtures.mayaPlanId,
            conceptId: 'con-${attempt.assessmentId}',
            conceptTitle: attempt.assessmentTitle,
            courseId: resolvedCourseId,
            courseCode: attempt.courseCode,
            kind: RecoveryTaskKind.misconceptionReview,
            priority: attempt.percentage < 50
                ? RecoveryPriority.critical
                : RecoveryPriority.high,
            status: RecoveryTaskStatus.pending,
            title: 'Remediate Missed Items: ${attempt.assessmentTitle}',
            rationale:
                'Triggered deterministically from simulated score '
                '${attempt.percentage.toStringAsFixed(0)}% ($missedCount missed question(s)).',
            estimatedMinutes: 15,
            dayOffset: 0,
            linkedAssessmentId: attempt.assessmentId,
            linkedAssessmentTitle: attempt.assessmentTitle,
            orderIndex: nextOrder,
          );
          _mayaTasks = RecoveryEngine.scheduleTasks(
            tasks: [..._mayaTasks, injected],
            dailyBudgetMinutes: _mayaDailyBudgetMinutes,
          );
        }

        final dynamicNodeId = 'con-${attempt.assessmentId}';
        if (!_mayaPrereqNodes.any((n) => n.conceptId == dynamicNodeId)) {
          final resolvedCourseId =
              _courses
                  .where((c) => c.code == attempt.courseCode)
                  .firstOrNull
                  ?.courseId ??
              'cs-204';
          _mayaPrereqNodes = RecoveryEngine.topologicalSort([
            ..._mayaPrereqNodes,
            PrerequisiteConceptNode(
              conceptId: dynamicNodeId,
              courseId: resolvedCourseId,
              courseCode: attempt.courseCode,
              title: attempt.assessmentTitle,
              masteryPercent: attempt.percentage,
              confidencePercent: 75,
              band: attempt.percentage < 40
                  ? MasteryBand.critical
                  : MasteryBand.developing,
              prerequisiteIds: const [],
              dependentConceptIds: const [],
              topologicalOrder: _mayaPrereqNodes.length + 1,
              isRootBlocker: true,
              rationale:
                  'Added automatically from low assessment score (${attempt.percentage.toStringAsFixed(0)}%).',
              evidence: DiagnosticEvidence(
                assessmentId: attempt.assessmentId,
                assessmentTitle: attempt.assessmentTitle,
                scorePercent: attempt.percentage,
                missedQuestionsCount: missedCount,
                summary:
                    '$missedCount missed question(s) in simulated attempt.',
                recordedAt: attempt.submittedAt,
              ),
            ),
          ]);
        }
      }
    } catch (_) {
      // Read-only integration is non-fatal if assessments endpoint is offline.
    }
  }

  StudentRecoveryPlanSnapshot _buildStudentSnapshot({
    String? courseId,
    RecoveryTaskStatus? statusFilter,
  }) {
    final nodes = courseId == null
        ? _mayaPrereqNodes
        : _mayaPrereqNodes.where((n) => n.courseId == courseId).toList();

    final tasks = _mayaTasks
        .where((task) {
          if (courseId != null && task.courseId != courseId) return false;
          if (statusFilter != null && task.status != statusFilter) return false;
          return true;
        })
        .toList(growable: false);

    final allCompleted = _mayaTasks.every((t) => t.isDone);

    return StudentRecoveryPlanSnapshot(
      planId: MockRecoveryFixtures.mayaPlanId,
      studentId: 'stu-104',
      studentName: 'Maya Lin',
      lifecycle: allCompleted && _mayaTasks.isNotEmpty
          ? RecoveryPlanLifecycle.completed
          : RecoveryPlanLifecycle.active,
      dailyMinutesBudget: _mayaDailyBudgetMinutes,
      prerequisiteNodes: nodes,
      tasks: tasks,
      courses: _courses,
      isDevelopmentFixture: true,
      teacherGuidanceNote: _mayaTeacherGuidanceNote,
      notice:
          'Simulated Recovery Fixtures — Prerequisite ordering, daily budget '
          'scheduling, and teacher interventions operate locally in memory until '
          'Serverpod recovery endpoints are connected.',
    );
  }

  TeacherStudentRecoverySummary _buildMayaTeacherSummary() {
    final completed = _mayaTasks
        .where((t) => t.status == RecoveryTaskStatus.completed)
        .length;
    final blockers = _mayaPrereqNodes.where((n) => n.isRootBlocker).length;
    return TeacherStudentRecoverySummary(
      planId: MockRecoveryFixtures.mayaPlanId,
      studentId: 'stu-104',
      displayName: 'Maya Lin',
      email: 'maya.lin@learnpulse.dev',
      courseId: 'math-210',
      courseCode: 'MATH 210',
      courseTitle: 'Linear Algebra & Matrix Methods',
      overallMasteryPercent: 59,
      masteryBand: MasteryBand.developing,
      lifecycle: completed == _mayaTasks.length
          ? RecoveryPlanLifecycle.completed
          : RecoveryPlanLifecycle.active,
      completedTasks: completed,
      totalTasks: _mayaTasks.length,
      rootBlockersCount: blockers,
      isStalled: DateTime.now().difference(_mayaLastActivity).inHours >= 24,
      lastActivityAt: _mayaLastActivity,
      tasks: List<RecoveryTaskItem>.unmodifiable(_mayaTasks),
      prerequisiteNodes: List<PrerequisiteConceptNode>.unmodifiable(
        _mayaPrereqNodes,
      ),
      teacherGuidanceNote: _mayaTeacherGuidanceNote,
    );
  }

  @override
  Future<StudentRecoveryPlanSnapshot> getStudentPlan({
    String? courseId,
    RecoveryTaskStatus? statusFilter,
  }) async {
    await _delay();
    await _syncReadOnlyAssessmentSignals();
    return _buildStudentSnapshot(
      courseId: courseId,
      statusFilter: statusFilter,
    );
  }

  @override
  Future<StudentRecoveryPlanSnapshot> updateDailyBudget(
    int dailyMinutes,
  ) async {
    await _delay();
    _mayaDailyBudgetMinutes = dailyMinutes.clamp(10, 180);
    await _syncReadOnlyAssessmentSignals();
    _mayaTasks = RecoveryEngine.scheduleTasks(
      tasks: _mayaTasks,
      dailyBudgetMinutes: _mayaDailyBudgetMinutes,
    );
    _mayaLastActivity = DateTime.now();
    return _buildStudentSnapshot();
  }

  @override
  Future<StudentRecoveryPlanSnapshot> updateTaskStatus({
    required String taskId,
    required RecoveryTaskStatus status,
  }) async {
    await _delay();
    final idx = _mayaTasks.indexWhere((t) => t.taskId == taskId);
    if (idx < 0) {
      throw StateError('Recovery task not found: $taskId');
    }
    final current = _mayaTasks[idx];
    final updated = current.copyWith(
      status: status,
      completedAt: status == RecoveryTaskStatus.completed
          ? DateTime.now()
          : null,
      clearCompletedAt: status != RecoveryTaskStatus.completed,
    );
    final nextList = List<RecoveryTaskItem>.from(_mayaTasks)..[idx] = updated;
    _mayaTasks = RecoveryEngine.scheduleTasks(
      tasks: nextList,
      dailyBudgetMinutes: _mayaDailyBudgetMinutes,
    );
    _mayaLastActivity = DateTime.now();
    return _buildStudentSnapshot();
  }

  List<TeacherStudentRecoverySummary> _allTeacherPlans() => [
    _buildMayaTeacherSummary(),
    ..._otherPlans,
  ];

  @override
  Future<TeacherRecoverySnapshot> getTeacherRecoveryPlans({
    String? courseId,
    TeacherRecoveryFilter filter = TeacherRecoveryFilter.all,
    String? query,
  }) async {
    await _delay();
    await _syncReadOnlyAssessmentSignals();
    final all = _allTeacherPlans();

    var filtered = List<TeacherStudentRecoverySummary>.from(all);
    if (courseId != null) {
      filtered = filtered
          .where(
            (p) =>
                p.courseId == courseId ||
                p.tasks.any((t) => t.courseId == courseId),
          )
          .toList();
    }
    switch (filter) {
      case TeacherRecoveryFilter.all:
        break;
      case TeacherRecoveryFilter.stalled:
        filtered = filtered.where((p) => p.isStalled).toList();
      case TeacherRecoveryFilter.criticalBlockers:
        filtered = filtered
            .where(
              (p) =>
                  p.masteryBand == MasteryBand.critical ||
                  p.rootBlockersCount > 0,
            )
            .toList();
      case TeacherRecoveryFilter.onTrack:
        filtered = filtered
            .where((p) => !p.isStalled && p.adherencePercent >= 20)
            .toList();
    }

    final normalized = query?.trim().toLowerCase() ?? '';
    if (normalized.isNotEmpty) {
      filtered = filtered.where((p) {
        return p.displayName.toLowerCase().contains(normalized) ||
            p.email.toLowerCase().contains(normalized) ||
            p.courseCode.toLowerCase().contains(normalized) ||
            p.courseTitle.toLowerCase().contains(normalized);
      }).toList();
    }

    final avgAdherence = all.isEmpty
        ? 0.0
        : all.fold<double>(0, (s, p) => s + p.adherencePercent) / all.length;

    return TeacherRecoverySnapshot(
      studentPlans: filtered,
      courses: _courses,
      metrics: TeacherRecoveryMetrics(
        activePlansCount: all.length,
        stalledLearnersCount: all.where((p) => p.isStalled).length,
        criticalBlockersCount: all.fold<int>(
          0,
          (sum, p) => sum + p.rootBlockersCount,
        ),
        averageAdherencePercent: avgAdherence,
      ),
      isDevelopmentFixture: true,
      notice:
          'Simulated Teacher Recovery Monitoring — Interventions and notes saved '
          'here update local fixture state (and reflect immediately in Maya Lin\'s '
          'Student Recovery view).',
    );
  }

  @override
  Future<TeacherStudentRecoverySummary> getTeacherStudentPlanDetail(
    String planId,
  ) async {
    await _delay();
    return _allTeacherPlans().firstWhere(
      (p) => p.planId == planId,
      orElse: () =>
          throw StateError('Student recovery plan not found: $planId'),
    );
  }

  @override
  Future<TeacherStudentRecoverySummary> toggleTaskPin({
    required String planId,
    required String taskId,
    required bool pinned,
  }) async {
    await _delay();
    if (planId == MockRecoveryFixtures.mayaPlanId) {
      final idx = _mayaTasks.indexWhere((t) => t.taskId == taskId);
      if (idx < 0) throw StateError('Recovery task not found: $taskId');
      final next = List<RecoveryTaskItem>.from(_mayaTasks)
        ..[idx] = _mayaTasks[idx].copyWith(isTeacherPinned: pinned);
      _mayaTasks = RecoveryEngine.scheduleTasks(
        tasks: next,
        dailyBudgetMinutes: _mayaDailyBudgetMinutes,
      );
      return _buildMayaTeacherSummary();
    }

    final planIdx = _otherPlans.indexWhere((p) => p.planId == planId);
    if (planIdx < 0) throw StateError('Recovery plan not found: $planId');
    final plan = _otherPlans[planIdx];
    final nextTasks = RecoveryEngine.scheduleTasks(
      tasks: [
        for (final t in plan.tasks)
          if (t.taskId == taskId) t.copyWith(isTeacherPinned: pinned) else t,
      ],
      dailyBudgetMinutes: 30,
    );
    final updated = _copyTeacherSummary(plan, tasks: nextTasks);
    _otherPlans[planIdx] = updated;
    return updated;
  }

  @override
  Future<TeacherStudentRecoverySummary> assignInterventionTask(
    AssignRecoveryTaskRequest request,
  ) async {
    await _delay();
    final courseCode =
        _courses
            .where((c) => c.courseId == request.courseId)
            .firstOrNull
            ?.code ??
        'COURSE';

    final created = RecoveryTaskItem(
      taskId: 'tch-int-${_taskCounter++}',
      planId: request.planId,
      conceptId: request.conceptId,
      conceptTitle: request.conceptTitle,
      courseId: request.courseId,
      courseCode: courseCode,
      kind: RecoveryTaskKind.teacherAssigned,
      priority: request.priority,
      status: RecoveryTaskStatus.pending,
      title: request.title.trim(),
      rationale: request.rationale.trim(),
      estimatedMinutes: request.estimatedMinutes.clamp(5, 90),
      dayOffset: 0,
      isTeacherPinned: request.pinToTop,
      teacherNote: 'Assigned by instructor',
      orderIndex: 0,
    );

    if (request.planId == MockRecoveryFixtures.mayaPlanId) {
      _mayaTasks = RecoveryEngine.scheduleTasks(
        tasks: [created, ..._mayaTasks],
        dailyBudgetMinutes: _mayaDailyBudgetMinutes,
      );
      return _buildMayaTeacherSummary();
    }

    final planIdx = _otherPlans.indexWhere((p) => p.planId == request.planId);
    if (planIdx < 0) {
      throw StateError('Recovery plan not found: ${request.planId}');
    }
    final plan = _otherPlans[planIdx];
    final nextTasks = RecoveryEngine.scheduleTasks(
      tasks: [created, ...plan.tasks],
      dailyBudgetMinutes: 30,
    );
    final updated = _copyTeacherSummary(plan, tasks: nextTasks);
    _otherPlans[planIdx] = updated;
    return updated;
  }

  @override
  Future<TeacherStudentRecoverySummary> saveTeacherGuidanceNote({
    required String planId,
    required String guidanceNote,
  }) async {
    await _delay();
    final trimmed = guidanceNote.trim();
    if (planId == MockRecoveryFixtures.mayaPlanId) {
      _mayaTeacherGuidanceNote = trimmed.isEmpty ? null : trimmed;
      return _buildMayaTeacherSummary();
    }

    final planIdx = _otherPlans.indexWhere((p) => p.planId == planId);
    if (planIdx < 0) throw StateError('Recovery plan not found: $planId');
    final plan = _otherPlans[planIdx];
    final updated = _copyTeacherSummary(
      plan,
      guidanceNote: trimmed.isEmpty ? null : trimmed,
    );
    _otherPlans[planIdx] = updated;
    return updated;
  }

  TeacherStudentRecoverySummary _copyTeacherSummary(
    TeacherStudentRecoverySummary source, {
    List<RecoveryTaskItem>? tasks,
    String? guidanceNote,
  }) {
    final resolvedTasks = tasks ?? source.tasks;
    final completed = resolvedTasks
        .where((t) => t.status == RecoveryTaskStatus.completed)
        .length;
    return TeacherStudentRecoverySummary(
      planId: source.planId,
      studentId: source.studentId,
      displayName: source.displayName,
      email: source.email,
      courseId: source.courseId,
      courseCode: source.courseCode,
      courseTitle: source.courseTitle,
      overallMasteryPercent: source.overallMasteryPercent,
      masteryBand: source.masteryBand,
      lifecycle: source.lifecycle,
      completedTasks: completed,
      totalTasks: resolvedTasks.length,
      rootBlockersCount: source.rootBlockersCount,
      isStalled: source.isStalled,
      lastActivityAt: source.lastActivityAt,
      tasks: resolvedTasks,
      prerequisiteNodes: source.prerequisiteNodes,
      teacherGuidanceNote: guidanceNote ?? source.teacherGuidanceNote,
    );
  }
}
