import 'package:serverpod/serverpod.dart';

import '../auth/role_service.dart';
import '../diagnosis/knowledge_gap_diagnosis_engine.dart';
import '../diagnosis/knowledge_gap_service.dart';
import '../generated/protocol.dart';
import '../mastery/mastery_calculation_engine.dart';
import 'recovery_guidance_service.dart';
import 'recovery_planning_engine.dart';

/// Persists, retrieves, updates, and supersedes personalized recovery plans
/// with strict role, enrollment, ownership, and completion-evidence checks.
abstract final class RecoveryPlanService {
  static Future<void> _requireStudent(
    Session session,
    UuidValue authUserId,
  ) async {
    final role = await RoleService.getVerifiedRole(session, authUserId);
    if (role != AppRole.student) {
      throw RecoveryException(
        reason: RecoveryErrorReason.forbidden,
        message: 'This operation is restricted to student accounts.',
      );
    }
  }

  static Future<Course> _requireStudentEnrolledCourse(
    Session session,
    UuidValue studentAuthUserId,
    UuidValue courseId,
  ) async {
    await _requireStudent(session, studentAuthUserId);
    final course = await Course.db.findById(session, courseId);
    if (course == null || !course.isPublished) {
      throw RecoveryException(
        reason: RecoveryErrorReason.notFound,
        message: 'Course not found.',
      );
    }
    final enrollment = await CourseEnrollment.db.findFirstRow(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.status.equals(EnrollmentStatus.active),
    );
    if (enrollment == null) {
      throw RecoveryException(
        reason: RecoveryErrorReason.notEnrolled,
        message: 'You are not actively enrolled in this course.',
      );
    }
    return course;
  }

  static Future<Course> _requireTeacherOwnedCourse(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId,
  ) async {
    final role = await RoleService.getVerifiedRole(session, teacherAuthUserId);
    if (role != AppRole.teacher) {
      throw RecoveryException(
        reason: RecoveryErrorReason.forbidden,
        message: 'This operation is restricted to teacher accounts.',
      );
    }
    final course = await Course.db.findById(session, courseId);
    if (course == null) {
      throw RecoveryException(
        reason: RecoveryErrorReason.notFound,
        message: 'Course not found.',
      );
    }
    if (course.instructorAuthUserId != teacherAuthUserId) {
      throw RecoveryException(
        reason: RecoveryErrorReason.forbidden,
        message: 'You do not own this course.',
      );
    }
    return course;
  }

  /// Generates (or returns idempotently) the authenticated student's active
  /// recovery plan for [courseId]. Returns `null` when zero active knowledge
  /// gaps exist so no empty/fabricated plan rows are persisted.
  static Future<RecoveryPlanDetailDto?> generateMyRecoveryPlan(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
    RecoveryGuidanceService? guidanceService,
  }) async {
    final course = await _requireStudentEnrolledCourse(
      session,
      studentAuthUserId,
      courseId,
    );

    // Ensure diagnosis reflects the latest mastery snapshots before planning.
    final now = DateTime.now().toUtc();
    await session.db.transaction((tx) async {
      await KnowledgeGapService.recomputeInTransaction(
        session,
        transaction: tx,
        studentAuthUserId: studentAuthUserId,
        courseId: courseId,
        asOf: now,
      );
    });

    final openGaps = await KnowledgeGap.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId) &
          (t.status.equals(GapStatus.active) |
              t.status.equals(GapStatus.recovering)),
    );
    if (openGaps.isEmpty) {
      return null;
    }

    final gapIds = openGaps.map((g) => g.id!).toSet();
    final conceptIds = openGaps.map((g) => g.conceptId).toSet();

    final concepts = await Concept.db.find(
      session,
      where: (t) =>
          t.id.inSet(conceptIds) & t.status.equals(ConceptStatus.approved),
    );
    final conceptById = {for (final c in concepts) c.id!: c};
    final approvedGapList = openGaps
        .where((g) => conceptById.containsKey(g.conceptId))
        .toList();
    if (approvedGapList.isEmpty) {
      return null;
    }

    final gapRels = await KnowledgeGapRelationship.db.find(
      session,
      where: (t) => t.knowledgeGapId.inSet(gapIds),
    );
    final weakPrereqsByGap = <UuidValue, List<String>>{};
    for (final rel in gapRels) {
      weakPrereqsByGap
          .putIfAbsent(rel.knowledgeGapId, () => <String>[])
          .add(rel.prerequisiteConceptId.toString());
    }

    final gapInputs = approvedGapList
        .map(
          (g) => RecoveryGapInput(
            gapId: g.id!.toString(),
            conceptId: g.conceptId.toString(),
            conceptName: conceptById[g.conceptId]!.normalizedName,
            masteryPercent: g.masteryPercent,
            band: _toCalculatedBand(g.band),
            severity: _toDiagnosedSeverity(g.severity),
            diagnosisReason: g.diagnosisReason,
            isPrerequisiteRelated: g.isPrerequisiteRelated,
            weakPrerequisiteConceptIds:
                weakPrereqsByGap[g.id!] ?? const <String>[],
          ),
        )
        .toList();

    final fingerprint = RecoveryPlanningEngine.computeDiagnosisFingerprint(
      diagnosisVersion: KnowledgeGapDiagnosisEngine.algorithmVersion,
      gaps: gapInputs,
    );

    // Strictly idempotent: return existing active plan with identical state.
    final existingActive = await RecoveryPlan.db.findFirstRow(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId) &
          t.status.equals(RecoveryPlanStatus.active),
      orderBy: (t) => t.createdAt.desc(),
    );
    if (existingActive != null &&
        existingActive.diagnosisFingerprint == fingerprint) {
      return _buildPlanDetail(session, existingActive, course);
    }

    // Load verified prerequisite edges, source refs, and published practice assessments.
    final prereqEdges = await ConceptPrerequisite.db.find(
      session,
      where: (t) => t.courseId.equals(courseId),
    );
    final sourceRefs = await _loadVerifiedSourceRefs(
      session,
      conceptIds: conceptById.keys.toSet(),
    );
    final practiceAssessments = await _loadPublishedPracticeAssessments(
      session,
      courseId: courseId,
      targetConceptIds: conceptById.keys.toSet(),
    );

    final draft = RecoveryPlanningEngine.buildPlan(
      courseCode: course.code,
      diagnosisVersion: KnowledgeGapDiagnosisEngine.algorithmVersion,
      activeGaps: gapInputs,
      prerequisiteEdges: prereqEdges
          .map(
            (e) => RecoveryPrerequisiteEdge(
              conceptId: e.conceptId.toString(),
              prerequisiteConceptId: e.prerequisiteConceptId.toString(),
            ),
          )
          .toList(),
      sourceRefs: sourceRefs,
      practiceAssessments: practiceAssessments,
    );

    // Optional AI-assisted explanations (gracefully falls back when absent/failing).
    final guidance =
        await (guidanceService ??
                RecoveryGuidanceService.fromPasswords(session))
            .generateGroundedGuidance(
              session,
              courseCode: course.code,
              gaps: gapInputs,
              sourceRefs: sourceRefs,
            );

    final persistedPlan = await session.db.transaction((tx) async {
      // Preserve historical active plan and its completed activities by
      // marking it superseded instead of deleting it.
      final currentActivePlans = await RecoveryPlan.db.find(
        session,
        where: (t) =>
            t.studentAuthUserId.equals(studentAuthUserId) &
            t.courseId.equals(courseId) &
            t.status.equals(RecoveryPlanStatus.active),
        transaction: tx,
      );
      for (final oldPlan in currentActivePlans) {
        if (oldPlan.diagnosisFingerprint == draft.diagnosisFingerprint) {
          return oldPlan;
        }
        await RecoveryPlan.db.updateRow(
          session,
          oldPlan.copyWith(
            status: RecoveryPlanStatus.superseded,
            updatedAt: now,
          ),
          transaction: tx,
        );
      }

      final aiEnriched = guidance.byConceptId.isNotEmpty;
      final plan = await RecoveryPlan.db.insertRow(
        session,
        RecoveryPlan(
          studentAuthUserId: studentAuthUserId,
          courseId: courseId,
          title: draft.title,
          description: draft.description,
          status: RecoveryPlanStatus.active,
          diagnosisVersion: draft.diagnosisVersion,
          diagnosisFingerprint: draft.diagnosisFingerprint,
          planGenerationVersion: draft.planGenerationVersion,
          aiEnriched: aiEnriched,
          aiModelName: aiEnriched ? guidance.modelName : null,
          aiPromptVersion: aiEnriched ? guidance.promptVersion : null,
          totalActivityCount: draft.activities.length,
          completedActivityCount: 0,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      if (draft.activities.isNotEmpty) {
        await RecoveryActivity.db.insert(
          session,
          draft.activities.map((a) {
            final ai = guidance.byConceptId[a.conceptId];
            final useAi =
                ai != null &&
                (a.activityType == PlannedActivityType.conceptReview ||
                    a.activityType == PlannedActivityType.documentReading ||
                    a.activityType == PlannedActivityType.prerequisiteRecovery);
            return RecoveryActivity(
              recoveryPlanId: plan.id!,
              knowledgeGapId: UuidValue.fromString(a.knowledgeGapId),
              conceptId: UuidValue.fromString(a.conceptId),
              activityType: _toActivityType(a.activityType),
              title: a.title,
              description: useAi ? ai.explanation : a.description,
              instructions: useAi ? ai.instructions : a.instructions,
              rationale: a.rationale,
              activityOrder: a.activityOrder,
              estimatedMinutes: a.estimatedMinutes,
              priority: _toPriority(a.priority),
              status: RecoveryActivityStatus.pending,
              relatedDocumentId: a.relatedDocumentId == null
                  ? null
                  : UuidValue.fromString(a.relatedDocumentId!),
              relatedDocumentChunkId: a.relatedDocumentChunkId == null
                  ? null
                  : UuidValue.fromString(a.relatedDocumentChunkId!),
              relatedAssessmentId: a.relatedAssessmentId == null
                  ? null
                  : UuidValue.fromString(a.relatedAssessmentId!),
              pageReference: a.pageReference,
              aiGeneratedGuidance: useAi,
              createdAt: now,
              updatedAt: now,
            );
          }).toList(),
          transaction: tx,
        );
      }

      return plan;
    });

    return _buildPlanDetail(session, persistedPlan, course);
  }

  static Future<RecoveryPlanDetailDto?> getMyActiveRecoveryPlan(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
  }) async {
    final course = await _requireStudentEnrolledCourse(
      session,
      studentAuthUserId,
      courseId,
    );
    final plan = await RecoveryPlan.db.findFirstRow(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId) &
          t.status.equals(RecoveryPlanStatus.active),
      orderBy: (t) => t.createdAt.desc(),
    );
    if (plan == null) return null;
    return _buildPlanDetail(session, plan, course);
  }

  static Future<List<RecoveryPlanSummaryDto>> getMyRecoveryPlans(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
  }) async {
    final course = await _requireStudentEnrolledCourse(
      session,
      studentAuthUserId,
      courseId,
    );
    final plans = await RecoveryPlan.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId),
      orderBy: (t) => t.createdAt.desc(),
    );
    if (plans.isEmpty) return const [];

    final planIds = plans.map((p) => p.id!).toSet();
    final activities = await RecoveryActivity.db.find(
      session,
      where: (t) => t.recoveryPlanId.inSet(planIds),
    );
    final minsByPlan = <UuidValue, int>{};
    for (final a in activities) {
      minsByPlan[a.recoveryPlanId] =
          (minsByPlan[a.recoveryPlanId] ?? 0) + a.estimatedMinutes;
    }

    return plans
        .map(
          (p) => _toSummaryDto(
            p,
            courseCode: course.code,
            estimatedTotalMinutes: minsByPlan[p.id!] ?? 0,
          ),
        )
        .toList();
  }

  static Future<RecoveryPlanDetailDto> getRecoveryPlanDetails(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue planId,
  }) async {
    await _requireStudent(session, studentAuthUserId);
    final plan = await RecoveryPlan.db.findById(session, planId);
    if (plan == null) {
      throw RecoveryException(
        reason: RecoveryErrorReason.notFound,
        message: 'Recovery plan not found.',
      );
    }
    if (plan.studentAuthUserId != studentAuthUserId) {
      throw RecoveryException(
        reason: RecoveryErrorReason.forbidden,
        message: 'You are not authorized to view this recovery plan.',
      );
    }
    final course = await Course.db.findById(session, plan.courseId);
    if (course == null) {
      throw RecoveryException(
        reason: RecoveryErrorReason.notFound,
        message: 'Course not found.',
      );
    }
    return _buildPlanDetail(session, plan, course);
  }

  /// Marks a recovery activity completed after verifying ownership, enrollment,
  /// and (for assessment-backed practice quizzes) an actual submitted & graded
  /// [AssessmentAttempt]. Never modifies mastery scores directly.
  static Future<RecoveryProgressDto> completeRecoveryActivity(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue activityId,
  }) async {
    await _requireStudent(session, studentAuthUserId);

    final now = DateTime.now().toUtc();
    final updatedPlan = await session.db.transaction((tx) async {
      final activity = await RecoveryActivity.db.findById(
        session,
        activityId,
        transaction: tx,
      );
      if (activity == null) {
        throw RecoveryException(
          reason: RecoveryErrorReason.notFound,
          message: 'Recovery activity not found.',
        );
      }

      final plan = await RecoveryPlan.db.findById(
        session,
        activity.recoveryPlanId,
        transaction: tx,
      );
      if (plan == null) {
        throw RecoveryException(
          reason: RecoveryErrorReason.notFound,
          message: 'Recovery plan not found.',
        );
      }
      if (plan.studentAuthUserId != studentAuthUserId) {
        throw RecoveryException(
          reason: RecoveryErrorReason.forbidden,
          message: 'You are not authorized to update this activity.',
        );
      }

      final enrollment = await CourseEnrollment.db.findFirstRow(
        session,
        where: (t) =>
            t.courseId.equals(plan.courseId) &
            t.studentAuthUserId.equals(studentAuthUserId) &
            t.status.equals(EnrollmentStatus.active),
        transaction: tx,
      );
      if (enrollment == null) {
        throw RecoveryException(
          reason: RecoveryErrorReason.notEnrolled,
          message: 'You are not actively enrolled in this course.',
        );
      }

      // Idempotent: already completed activity returns current plan progress.
      if (activity.status == RecoveryActivityStatus.completed) {
        return plan;
      }

      if (plan.status != RecoveryPlanStatus.active &&
          plan.status != RecoveryPlanStatus.completed) {
        throw RecoveryException(
          reason: RecoveryErrorReason.invalidState,
          message: 'Cannot complete activities on a ${plan.status.name} plan.',
        );
      }

      // For assessment-backed activities, verify real submitted & graded attempt.
      UuidValue? verifiedAttemptId;
      if (activity.activityType == RecoveryActivityType.practiceQuiz &&
          activity.relatedAssessmentId != null) {
        final attempt = await AssessmentAttempt.db.findFirstRow(
          session,
          where: (t) =>
              t.assessmentId.equals(activity.relatedAssessmentId!) &
              t.studentAuthUserId.equals(studentAuthUserId) &
              t.status.equals(AttemptStatus.submitted) &
              t.gradingStatus.equals(GradingStatus.graded),
          orderBy: (t) => t.submittedAt.desc(),
          transaction: tx,
        );
        if (attempt == null) {
          throw RecoveryException(
            reason: RecoveryErrorReason.missingPrerequisiteEvidence,
            message:
                'Complete and submit the linked practice assessment before marking this activity complete.',
          );
        }
        verifiedAttemptId = attempt.id;
      }

      await RecoveryActivity.db.updateRow(
        session,
        activity.copyWith(
          status: RecoveryActivityStatus.completed,
          updatedAt: now,
          completedAt: now,
        ),
        transaction: tx,
      );

      await RecoveryActivityEvidence.db.insertRow(
        session,
        RecoveryActivityEvidence(
          recoveryActivityId: activity.id!,
          relatedDocumentId: activity.relatedDocumentId,
          relatedDocumentChunkId: activity.relatedDocumentChunkId,
          relatedAssessmentId: activity.relatedAssessmentId,
          relatedAttemptId: verifiedAttemptId,
          completionNote: verifiedAttemptId != null
              ? 'Verified via submitted and graded assessment attempt.'
              : 'Completed by student self-review confirmation.',
          completedAt: now,
        ),
        transaction: tx,
      );

      final allActivities = await RecoveryActivity.db.find(
        session,
        where: (t) => t.recoveryPlanId.equals(plan.id!),
        transaction: tx,
      );
      final completedCount = allActivities
          .where((a) => a.status == RecoveryActivityStatus.completed)
          .length;
      final isFullyDone =
          allActivities.isNotEmpty && completedCount >= allActivities.length;

      final course = await Course.db.findById(
        session,
        plan.courseId,
        transaction: tx,
      );
      await LearningActivity.db.insertRow(
        session,
        LearningActivity(
          studentAuthUserId: studentAuthUserId,
          courseId: plan.courseId,
          type: LearningActivityType.recoveryTaskCompleted,
          title: activity.title,
          courseCode: course?.code ?? 'COURSE',
          outcomeSummary: verifiedAttemptId != null
              ? 'Completed practice assessment recovery step'
              : 'Completed recovery activity ($completedCount/${allActivities.length})',
          occurredAt: now,
          sourceEntityType: 'recovery_activity',
          sourceEntityId: activity.id!.toString(),
        ),
        transaction: tx,
      );

      return await RecoveryPlan.db.updateRow(
        session,
        plan.copyWith(
          completedActivityCount: completedCount,
          totalActivityCount: allActivities.length,
          status: isFullyDone
              ? RecoveryPlanStatus.completed
              : RecoveryPlanStatus.active,
          startedAt: plan.startedAt ?? now,
          completedAt: isFullyDone ? now : plan.completedAt,
          updatedAt: now,
        ),
        transaction: tx,
      );
    });

    return _buildProgressDto(session, updatedPlan);
  }

  static Future<RecoveryProgressDto> getRecoveryProgress(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue planId,
  }) async {
    await _requireStudent(session, studentAuthUserId);
    final plan = await RecoveryPlan.db.findById(session, planId);
    if (plan == null) {
      throw RecoveryException(
        reason: RecoveryErrorReason.notFound,
        message: 'Recovery plan not found.',
      );
    }
    if (plan.studentAuthUserId != studentAuthUserId) {
      throw RecoveryException(
        reason: RecoveryErrorReason.forbidden,
        message: 'You are not authorized to access this recovery plan.',
      );
    }
    return _buildProgressDto(session, plan);
  }

  static Future<RecoveryPlanSummaryDto> cancelRecoveryPlan(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue planId,
  }) async {
    await _requireStudent(session, studentAuthUserId);
    final plan = await RecoveryPlan.db.findById(session, planId);
    if (plan == null) {
      throw RecoveryException(
        reason: RecoveryErrorReason.notFound,
        message: 'Recovery plan not found.',
      );
    }
    if (plan.studentAuthUserId != studentAuthUserId) {
      throw RecoveryException(
        reason: RecoveryErrorReason.forbidden,
        message: 'You are not authorized to cancel this recovery plan.',
      );
    }
    if (plan.status != RecoveryPlanStatus.active &&
        plan.status != RecoveryPlanStatus.draft) {
      throw RecoveryException(
        reason: RecoveryErrorReason.invalidState,
        message: 'Only active or draft plans can be cancelled.',
      );
    }

    final updated = await RecoveryPlan.db.updateRow(
      session,
      plan.copyWith(
        status: RecoveryPlanStatus.cancelled,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    final course = await Course.db.findById(session, updated.courseId);
    final activities = await RecoveryActivity.db.find(
      session,
      where: (t) => t.recoveryPlanId.equals(updated.id!),
    );
    final totalMinutes = activities.fold<int>(
      0,
      (sum, a) => sum + a.estimatedMinutes,
    );
    return _toSummaryDto(
      updated,
      courseCode: course?.code ?? 'COURSE',
      estimatedTotalMinutes: totalMinutes,
    );
  }

  /// Anonymized recovery analytics strictly for the owning teacher.
  static Future<TeacherRecoverySummaryDto> getTeacherRecoverySummary(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue courseId,
  }) async {
    final course = await _requireTeacherOwnedCourse(
      session,
      teacherAuthUserId,
      courseId,
    );

    final enrollments = await CourseEnrollment.db.find(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.status.equals(EnrollmentStatus.active),
    );
    final studentIds = enrollments.map((e) => e.studentAuthUserId).toSet();

    final activePlans = studentIds.isEmpty
        ? const <RecoveryPlan>[]
        : await RecoveryPlan.db.find(
            session,
            where: (t) =>
                t.courseId.equals(courseId) &
                t.studentAuthUserId.inSet(studentIds) &
                t.status.equals(RecoveryPlanStatus.active),
          );
    final planIds = activePlans.map((p) => p.id!).toSet();
    final activities = planIds.isEmpty
        ? const <RecoveryActivity>[]
        : await RecoveryActivity.db.find(
            session,
            where: (t) => t.recoveryPlanId.inSet(planIds),
          );

    final conceptFreq = <UuidValue, int>{};
    DateTime? lastUpdatedAt;
    for (final p in activePlans) {
      if (lastUpdatedAt == null || p.updatedAt.isAfter(lastUpdatedAt)) {
        lastUpdatedAt = p.updatedAt;
      }
    }
    var completedCount = 0;
    for (final a in activities) {
      conceptFreq[a.conceptId] = (conceptFreq[a.conceptId] ?? 0) + 1;
      if (a.status == RecoveryActivityStatus.completed) {
        completedCount++;
      }
    }

    final topConceptIds = conceptFreq.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final lookupIds = topConceptIds.take(5).map((e) => e.key).toSet();
    final concepts = lookupIds.isEmpty
        ? const <Concept>[]
        : await Concept.db.find(
            session,
            where: (t) =>
                t.id.inSet(lookupIds) & t.status.equals(ConceptStatus.approved),
          );
    final conceptNameById = {for (final c in concepts) c.id!: c.normalizedName};

    return TeacherRecoverySummaryDto(
      courseId: courseId.toString(),
      courseCode: course.code,
      enrolledStudentCount: studentIds.length,
      studentsWithActivePlanCount: activePlans
          .map((p) => p.studentAuthUserId)
          .toSet()
          .length,
      totalActivePlans: activePlans.length,
      totalCompletedActivities: completedCount,
      totalActivities: activities.length,
      commonRecoveryConcepts: topConceptIds
          .take(5)
          .map((e) => conceptNameById[e.key])
          .whereType<String>()
          .toList(),
      lastUpdatedAt: lastUpdatedAt,
    );
  }

  /// Surfaces real pending activities from the student's active recovery plans
  /// in the Student Dashboard `recommendations` slot.
  static Future<List<RecommendedActivityDto>> getDashboardRecommendations(
    Session session,
    UuidValue studentAuthUserId, {
    int limit = 5,
  }) async {
    final activePlans = await RecoveryPlan.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.status.equals(RecoveryPlanStatus.active),
      orderBy: (t) => t.updatedAt.desc(),
    );
    if (activePlans.isEmpty) return const [];

    final planById = {for (final p in activePlans) p.id!: p};
    final pending = await RecoveryActivity.db.find(
      session,
      where: (t) =>
          t.recoveryPlanId.inSet(planById.keys.toSet()) &
          (t.status.equals(RecoveryActivityStatus.pending) |
              t.status.equals(RecoveryActivityStatus.inProgress)),
      orderBy: (t) => t.activityOrder,
    );
    if (pending.isEmpty) return const [];

    final conceptIds = pending.map((a) => a.conceptId).toSet();
    final courseIds = activePlans.map((p) => p.courseId).toSet();
    final concepts = await Concept.db.find(
      session,
      where: (t) => t.id.inSet(conceptIds),
    );
    final courses = await Course.db.find(
      session,
      where: (t) => t.id.inSet(courseIds),
    );
    final conceptById = {for (final c in concepts) c.id!: c};
    final courseById = {for (final c in courses) c.id!: c};

    final items = <RecommendedActivityDto>[];
    for (final a in pending.take(limit)) {
      final plan = planById[a.recoveryPlanId];
      final concept = conceptById[a.conceptId];
      final course = plan == null ? null : courseById[plan.courseId];
      if (concept == null || course == null) continue;

      final (kind, actionLabel) = switch (a.activityType) {
        RecoveryActivityType.practiceQuiz => (
          RecommendedActivityKind.practiceQuiz,
          'Start Quiz',
        ),
        RecoveryActivityType.prerequisiteRecovery => (
          RecommendedActivityKind.prerequisiteRecovery,
          'Revise Foundation',
        ),
        RecoveryActivityType.documentReading => (
          RecommendedActivityKind.conceptReview,
          'Read Material',
        ),
        RecoveryActivityType.conceptReview ||
        RecoveryActivityType.assessmentPreparation => (
          RecommendedActivityKind.conceptReview,
          'Review Concept',
        ),
      };

      items.add(
        RecommendedActivityDto(
          id: a.id!.toString(),
          title: a.title,
          conceptName: concept.normalizedName,
          courseCode: course.code,
          kind: kind,
          priority: a.priority,
          estimatedMinutes: a.estimatedMinutes,
          rationale: a.rationale,
          actionLabel: actionLabel,
        ),
      );
    }
    return items;
  }

  static Future<List<RecoverySourceRefInput>> _loadVerifiedSourceRefs(
    Session session, {
    required Set<UuidValue> conceptIds,
  }) async {
    if (conceptIds.isEmpty) return const [];
    final refs = await ConceptSourceReference.db.find(
      session,
      where: (t) => t.conceptId.inSet(conceptIds),
    );
    if (refs.isEmpty) return const [];
    final docIds = refs.map((r) => r.documentId).toSet();
    final docs = await CourseDocument.db.find(
      session,
      where: (t) =>
          t.id.inSet(docIds) & t.status.equals(DocumentStatus.completed),
    );
    final docById = {for (final d in docs) d.id!: d};
    return refs
        .where((r) => docById.containsKey(r.documentId))
        .map(
          (r) => RecoverySourceRefInput(
            conceptId: r.conceptId.toString(),
            documentId: r.documentId.toString(),
            documentName: docById[r.documentId]!.originalFileName,
            chunkId: r.chunkId.toString(),
            pageNumber: r.pageNumber,
            excerpt: r.excerpt,
          ),
        )
        .toList();
  }

  static Future<List<RecoveryAssessmentInput>>
  _loadPublishedPracticeAssessments(
    Session session, {
    required UuidValue courseId,
    required Set<UuidValue> targetConceptIds,
  }) async {
    if (targetConceptIds.isEmpty) return const [];
    final assessments = await Assessment.db.find(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.type.equals(AssessmentType.practice) &
          t.status.equals(AssessmentStatus.published),
    );
    if (assessments.isEmpty) return const [];
    final assessmentIds = assessments.map((a) => a.id!).toSet();
    final links = await AssessmentQuestion.db.find(
      session,
      where: (t) => t.assessmentId.inSet(assessmentIds),
    );
    if (links.isEmpty) return const [];
    final questionIds = links.map((l) => l.questionId).toSet();
    final questions = await Question.db.find(
      session,
      where: (t) =>
          t.id.inSet(questionIds) & t.conceptId.inSet(targetConceptIds),
    );
    final conceptByQuestion = {
      for (final q in questions)
        if (q.conceptId != null) q.id!: q.conceptId!.toString(),
    };
    final conceptsByAssessment = <UuidValue, Set<String>>{};
    for (final l in links) {
      final cId = conceptByQuestion[l.questionId];
      if (cId != null) {
        conceptsByAssessment
            .putIfAbsent(l.assessmentId, () => <String>{})
            .add(cId);
      }
    }

    return assessments
        .where((a) => (conceptsByAssessment[a.id!] ?? const {}).isNotEmpty)
        .map(
          (a) => RecoveryAssessmentInput(
            assessmentId: a.id!.toString(),
            title: a.title,
            conceptIds: conceptsByAssessment[a.id!]!,
            estimatedMinutes:
                a.timeLimitMinutes ?? (a.questionCount * 2).clamp(5, 60),
          ),
        )
        .toList();
  }

  static Future<RecoveryPlanDetailDto> _buildPlanDetail(
    Session session,
    RecoveryPlan plan,
    Course course,
  ) async {
    final activities = await RecoveryActivity.db.find(
      session,
      where: (t) => t.recoveryPlanId.equals(plan.id!),
      orderBy: (t) => t.activityOrder,
    );
    final conceptIds = activities.map((a) => a.conceptId).toSet();
    final docIds = activities
        .map((a) => a.relatedDocumentId)
        .whereType<UuidValue>()
        .toSet();
    final assessmentIds = activities
        .map((a) => a.relatedAssessmentId)
        .whereType<UuidValue>()
        .toSet();

    final concepts = conceptIds.isEmpty
        ? const <Concept>[]
        : await Concept.db.find(
            session,
            where: (t) => t.id.inSet(conceptIds),
          );
    final docs = docIds.isEmpty
        ? const <CourseDocument>[]
        : await CourseDocument.db.find(
            session,
            where: (t) => t.id.inSet(docIds),
          );
    final assessments = assessmentIds.isEmpty
        ? const <Assessment>[]
        : await Assessment.db.find(
            session,
            where: (t) => t.id.inSet(assessmentIds),
          );

    final conceptById = {for (final c in concepts) c.id!: c};
    final docById = {for (final d in docs) d.id!: d};
    final assessmentById = {for (final a in assessments) a.id!: a};

    final totalMinutes = activities.fold<int>(
      0,
      (sum, a) => sum + a.estimatedMinutes,
    );

    return RecoveryPlanDetailDto(
      plan: _toSummaryDto(
        plan,
        courseCode: course.code,
        estimatedTotalMinutes: totalMinutes,
      ),
      activities: activities
          .map(
            (a) => RecoveryActivityDto(
              activityId: a.id!.toString(),
              recoveryPlanId: a.recoveryPlanId.toString(),
              knowledgeGapId: a.knowledgeGapId?.toString(),
              conceptId: a.conceptId.toString(),
              conceptName:
                  conceptById[a.conceptId]?.normalizedName ?? 'Concept',
              activityType: a.activityType,
              title: a.title,
              description: a.description,
              instructions: a.instructions,
              rationale: a.rationale,
              activityOrder: a.activityOrder,
              estimatedMinutes: a.estimatedMinutes,
              priority: a.priority,
              status: a.status,
              relatedDocumentId: a.relatedDocumentId?.toString(),
              relatedDocumentName: a.relatedDocumentId == null
                  ? null
                  : docById[a.relatedDocumentId!]?.originalFileName,
              pageReference: a.pageReference,
              relatedAssessmentId: a.relatedAssessmentId?.toString(),
              relatedAssessmentTitle: a.relatedAssessmentId == null
                  ? null
                  : assessmentById[a.relatedAssessmentId!]?.title,
              aiGeneratedGuidance: a.aiGeneratedGuidance,
              completedAt: a.completedAt,
            ),
          )
          .toList(),
    );
  }

  static Future<RecoveryProgressDto> _buildProgressDto(
    Session session,
    RecoveryPlan plan,
  ) async {
    final activities = await RecoveryActivity.db.find(
      session,
      where: (t) => t.recoveryPlanId.equals(plan.id!),
      orderBy: (t) => t.activityOrder,
    );
    final total = activities.length;
    final completed = activities
        .where((a) => a.status == RecoveryActivityStatus.completed)
        .length;
    final pendingList = activities
        .where((a) => a.status != RecoveryActivityStatus.completed)
        .toList();
    final remainingMinutes = pendingList.fold<int>(
      0,
      (sum, a) => sum + a.estimatedMinutes,
    );
    final percent = total > 0
        ? (((completed / total) * 100.0).clamp(0.0, 100.0) * 100.0).round() /
              100.0
        : 0.0;

    return RecoveryProgressDto(
      planId: plan.id!.toString(),
      status: plan.status,
      totalActivityCount: total,
      completedActivityCount: completed,
      pendingActivityCount: pendingList.length,
      progressPercent: percent,
      estimatedRemainingMinutes: remainingMinutes,
      nextActivityTitle: pendingList.isEmpty ? null : pendingList.first.title,
      completedAt: plan.completedAt,
    );
  }

  static RecoveryPlanSummaryDto _toSummaryDto(
    RecoveryPlan plan, {
    required String courseCode,
    required int estimatedTotalMinutes,
  }) {
    final percent = plan.totalActivityCount > 0
        ? (((plan.completedActivityCount / plan.totalActivityCount) * 100.0)
                          .clamp(0.0, 100.0) *
                      100.0)
                  .round() /
              100.0
        : 0.0;
    return RecoveryPlanSummaryDto(
      planId: plan.id!.toString(),
      courseId: plan.courseId.toString(),
      courseCode: courseCode,
      title: plan.title,
      description: plan.description,
      status: plan.status,
      diagnosisVersion: plan.diagnosisVersion,
      planGenerationVersion: plan.planGenerationVersion,
      aiEnriched: plan.aiEnriched,
      totalActivityCount: plan.totalActivityCount,
      completedActivityCount: plan.completedActivityCount,
      progressPercent: percent,
      estimatedTotalMinutes: estimatedTotalMinutes,
      createdAt: plan.createdAt,
      updatedAt: plan.updatedAt,
      startedAt: plan.startedAt,
      completedAt: plan.completedAt,
    );
  }

  static CalculatedMasteryBand _toCalculatedBand(MasteryBand band) =>
      switch (band) {
        MasteryBand.mastered => CalculatedMasteryBand.mastered,
        MasteryBand.proficient => CalculatedMasteryBand.proficient,
        MasteryBand.developing => CalculatedMasteryBand.developing,
        MasteryBand.critical => CalculatedMasteryBand.critical,
        MasteryBand.unassessed => CalculatedMasteryBand.unassessed,
      };

  static DiagnosedGapSeverity _toDiagnosedSeverity(GapSeverity severity) =>
      switch (severity) {
        GapSeverity.critical => DiagnosedGapSeverity.critical,
        GapSeverity.high => DiagnosedGapSeverity.high,
        GapSeverity.medium => DiagnosedGapSeverity.medium,
        GapSeverity.low => DiagnosedGapSeverity.low,
      };

  static RecoveryActivityType _toActivityType(PlannedActivityType type) =>
      switch (type) {
        PlannedActivityType.conceptReview => RecoveryActivityType.conceptReview,
        PlannedActivityType.prerequisiteRecovery =>
          RecoveryActivityType.prerequisiteRecovery,
        PlannedActivityType.documentReading =>
          RecoveryActivityType.documentReading,
        PlannedActivityType.practiceQuiz => RecoveryActivityType.practiceQuiz,
        PlannedActivityType.assessmentPreparation =>
          RecoveryActivityType.assessmentPreparation,
      };

  static RecommendationPriority _toPriority(PlannedPriority priority) =>
      switch (priority) {
        PlannedPriority.high => RecommendationPriority.high,
        PlannedPriority.medium => RecommendationPriority.medium,
        PlannedPriority.routine => RecommendationPriority.routine,
      };
}
