import 'package:serverpod/serverpod.dart';

import '../assessments/assessment_attempt_service.dart';
import '../assessments/question_generation_service.dart';
import '../auth/role_service.dart';
import '../generated/protocol.dart';
import '../mastery/mastery_calculation_engine.dart';
import 'improvement_analytics_engine.dart';
import 'reassessment_planning_engine.dart';

/// Coordinates personalized reassessment planning, fresh non-repeating question
/// generation, lifecycle transitions, and deterministic improvement persistence.
abstract final class ReassessmentService {
  static Future<void> _requireStudent(
    Session session,
    UuidValue authUserId,
  ) async {
    final role = await RoleService.getVerifiedRole(session, authUserId);
    if (role != AppRole.student) {
      throw ReassessmentException(
        reason: ReassessmentErrorReason.forbidden,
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
      throw ReassessmentException(
        reason: ReassessmentErrorReason.notFound,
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
      throw ReassessmentException(
        reason: ReassessmentErrorReason.notEnrolled,
        message: 'You are not actively enrolled in this course.',
      );
    }
    return course;
  }

  /// Creates (or returns idempotently) a personalized reassessment session with
  /// genuinely fresh questions that exclude previously attempted question
  /// fingerprints for this student in this course.
  static Future<ReassessmentDetailDto> createMyReassessment(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
    QuestionGenerationService questionGenerator =
        const QuestionGenerationService(),
  }) async {
    final course = await _requireStudentEnrolledCourse(
      session,
      studentAuthUserId,
      courseId,
    );

    final concepts = await Concept.db.find(
      session,
      where: (t) =>
          t.courseId.equals(courseId) & t.status.equals(ConceptStatus.approved),
    );
    if (concepts.isEmpty) {
      throw ReassessmentException(
        reason: ReassessmentErrorReason.insufficientEvidence,
        message: 'No approved concepts are available for reassessment.',
      );
    }
    final conceptById = {for (final c in concepts) c.id!: c};

    final snapshots = await MasterySnapshot.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId) &
          t.isLatest.equals(true),
    );
    final snapshotByConcept = {for (final s in snapshots) s.conceptId: s};

    final openGaps = await KnowledgeGap.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId) &
          (t.status.equals(GapStatus.active) |
              t.status.equals(GapStatus.recovering)),
    );
    final weakConceptIds = openGaps.map((g) => g.conceptId).toSet();

    final latestPlan = await RecoveryPlan.db.findFirstRow(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId) &
          (t.status.equals(RecoveryPlanStatus.active) |
              t.status.equals(RecoveryPlanStatus.completed)),
      orderBy: (t) => t.updatedAt.desc(),
    );

    final inRecoveryIds = <UuidValue>{};
    final completedRecoveryIds = <UuidValue>{};
    if (latestPlan != null) {
      final planActivities = await RecoveryActivity.db.find(
        session,
        where: (t) => t.recoveryPlanId.equals(latestPlan.id!),
      );
      for (final a in planActivities) {
        inRecoveryIds.add(a.conceptId);
        if (a.status == RecoveryActivityStatus.completed) {
          completedRecoveryIds.add(a.conceptId);
        }
      }
    }

    final edges = await ConceptPrerequisite.db.find(
      session,
      where: (t) => t.courseId.equals(courseId),
    );

    final draft = ReassessmentPlanningEngine.plan(
      recoveryPlanId: latestPlan?.id?.toString(),
      candidates: concepts.map((c) {
        final snap = snapshotByConcept[c.id!];
        return ReassessmentCandidate(
          conceptId: c.id!.toString(),
          conceptName: c.normalizedName,
          hasBaselineEvidence:
              snap != null &&
              snap.band != MasteryBand.unassessed &&
              snap.evidenceCount > 0,
          baselineMasteryPercent: snap?.masteryPercent,
          baselineSnapshotId: snap?.id?.toString(),
          isInRecoveryPlan: inRecoveryIds.contains(c.id!),
          hasCompletedRecoveryActivity: completedRecoveryIds.contains(c.id!),
          isWeakConcept:
              weakConceptIds.contains(c.id!) ||
              (snap != null &&
                  (snap.band == MasteryBand.critical ||
                      snap.band == MasteryBand.developing)),
        );
      }).toList(),
      prerequisiteEdges: edges
          .map(
            (e) => ReassessmentPrerequisiteEdge(
              conceptId: e.conceptId.toString(),
              prerequisiteConceptId: e.prerequisiteConceptId.toString(),
            ),
          )
          .toList(),
    );

    if (draft.orderedTargets.isEmpty) {
      throw ReassessmentException(
        reason: ReassessmentErrorReason.insufficientEvidence,
        message:
            'Complete a diagnostic assessment before creating a reassessment.',
      );
    }

    // Idempotently return existing active session for the same eligible set.
    final existingActive = await ReassessmentSession.db.findFirstRow(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId) &
          t.conceptSetFingerprint.equals(draft.conceptSetFingerprint) &
          (t.status.equals(ReassessmentStatus.available) |
              t.status.equals(ReassessmentStatus.inProgress)),
      orderBy: (t) => t.createdAt.desc(),
    );
    if (existingActive != null) {
      return _buildDetail(session, existingActive, course);
    }

    // Collect previously attempted question fingerprints so reassessment asks
    // fresh questions rather than repeating the original diagnostic.
    final seenFingerprints = await _loadPreviouslyAttemptedFingerprints(
      session,
      studentAuthUserId: studentAuthUserId,
      courseId: courseId,
    );

    final targetConceptIds = draft.orderedTargets
        .map((c) => UuidValue.fromString(c.conceptId))
        .toList();
    final targetQuestionCount = (targetConceptIds.length * 2).clamp(2, 12);

    final List<Question> freshQuestions;
    try {
      freshQuestions = await questionGenerator.generateForCourse(
        session,
        course: course,
        assessmentType: AssessmentType.reassessment,
        questionCount: targetQuestionCount,
        conceptIdsFilter: targetConceptIds,
        excludeFingerprints: seenFingerprints,
        requireFreshOnly: true,
      );
    } on AssessmentException catch (e) {
      throw ReassessmentException(
        reason: e.reason == AssessmentErrorReason.llmError
            ? ReassessmentErrorReason.llmError
            : ReassessmentErrorReason.insufficientFreshQuestions,
        message: e.message,
      );
    }

    if (freshQuestions.isEmpty) {
      throw ReassessmentException(
        reason: ReassessmentErrorReason.insufficientFreshQuestions,
        message:
            'Could not generate fresh unseen reassessment questions for the target concepts.',
      );
    }

    final now = DateTime.now().toUtc();
    final totalMarks = freshQuestions.fold<double>(
      0.0,
      (sum, q) => sum + q.marks,
    );
    final topLabel = draft.orderedTargets
        .take(2)
        .map(
          (t) =>
              conceptById[UuidValue.fromString(t.conceptId)]?.normalizedName ??
              t.conceptName,
        )
        .join(', ');
    final title = '${course.code} Reassessment: $topLabel';

    final persisted = await session.db.transaction((tx) async {
      // Create a student-scoped reassessment Assessment (published so the
      // owning student can attempt it; isolated via ReassessmentSession checks).
      final assessment = await Assessment.db.insertRow(
        session,
        Assessment(
          courseId: courseId,
          teacherAuthUserId: course.instructorAuthUserId,
          title: title,
          description:
              'Personalized reassessment using fresh unseen questions.',
          type: AssessmentType.reassessment,
          status: AssessmentStatus.published,
          totalMarks: totalMarks,
          timeLimitMinutes: (freshQuestions.length * 2).clamp(10, 60),
          questionCount: freshQuestions.length,
          createdAt: now,
          publishedAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      await AssessmentQuestion.db.insert(
        session,
        [
          for (var i = 0; i < freshQuestions.length; i++)
            AssessmentQuestion(
              assessmentId: assessment.id!,
              questionId: freshQuestions[i].id!,
              questionOrder: i,
              marks: freshQuestions[i].marks,
            ),
        ],
        transaction: tx,
      );

      final reSession = await ReassessmentSession.db.insertRow(
        session,
        ReassessmentSession(
          studentAuthUserId: studentAuthUserId,
          courseId: courseId,
          recoveryPlanId: latestPlan?.id,
          assessmentId: assessment.id!,
          title: title,
          status: ReassessmentStatus.available,
          conceptSetFingerprint: draft.conceptSetFingerprint,
          planningVersion: draft.planningVersion,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      await ReassessmentConcept.db.insert(
        session,
        [
          for (var i = 0; i < draft.orderedTargets.length; i++)
            ReassessmentConcept(
              reassessmentSessionId: reSession.id!,
              conceptId: UuidValue.fromString(
                draft.orderedTargets[i].conceptId,
              ),
              baselineSnapshotId: UuidValue.fromString(
                draft.orderedTargets[i].baselineSnapshotId!,
              ),
              baselineMasteryPercent:
                  draft.orderedTargets[i].baselineMasteryPercent!,
              targetOrder: i + 1,
            ),
        ],
        transaction: tx,
      );

      return reSession;
    });

    return _buildDetail(session, persisted, course);
  }

  static Future<List<ReassessmentSummaryDto>> getMyReassessments(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
  }) async {
    final course = await _requireStudentEnrolledCourse(
      session,
      studentAuthUserId,
      courseId,
    );
    final sessions = await ReassessmentSession.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId),
      orderBy: (t) => t.createdAt.desc(),
    );
    return _toSummaries(session, sessions, course.code);
  }

  static Future<ReassessmentDetailDto> getMyReassessmentDetails(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue reassessmentId,
  }) async {
    await _requireStudent(session, studentAuthUserId);
    final reSession = await ReassessmentSession.db.findById(
      session,
      reassessmentId,
    );
    if (reSession == null) {
      throw ReassessmentException(
        reason: ReassessmentErrorReason.notFound,
        message: 'Reassessment session not found.',
      );
    }
    if (reSession.studentAuthUserId != studentAuthUserId) {
      throw ReassessmentException(
        reason: ReassessmentErrorReason.forbidden,
        message: 'You are not authorized to view this reassessment.',
      );
    }
    final course = await Course.db.findById(session, reSession.courseId);
    if (course == null) {
      throw ReassessmentException(
        reason: ReassessmentErrorReason.notFound,
        message: 'Course not found.',
      );
    }
    return _buildDetail(session, reSession, course);
  }

  static Future<AttemptSessionDto> startReassessment(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue reassessmentId,
  }) async {
    await _requireStudent(session, studentAuthUserId);
    final reSession = await ReassessmentSession.db.findById(
      session,
      reassessmentId,
    );
    if (reSession == null) {
      throw ReassessmentException(
        reason: ReassessmentErrorReason.notFound,
        message: 'Reassessment session not found.',
      );
    }
    if (reSession.studentAuthUserId != studentAuthUserId) {
      throw ReassessmentException(
        reason: ReassessmentErrorReason.forbidden,
        message: 'You are not authorized to start this reassessment.',
      );
    }
    await _requireStudentEnrolledCourse(
      session,
      studentAuthUserId,
      reSession.courseId,
    );
    if (reSession.assessmentId == null) {
      throw ReassessmentException(
        reason: ReassessmentErrorReason.invalidState,
        message: 'Reassessment has no linked assessment.',
      );
    }
    if (reSession.status == ReassessmentStatus.cancelled ||
        reSession.status == ReassessmentStatus.expired) {
      throw ReassessmentException(
        reason: ReassessmentErrorReason.invalidState,
        message: 'This reassessment is ${reSession.status.name}.',
      );
    }

    final attemptSession = await AssessmentAttemptService.instance.startAttempt(
      session,
      studentAuthUserId: studentAuthUserId,
      assessmentId: reSession.assessmentId!,
    );

    if (reSession.status == ReassessmentStatus.available ||
        reSession.attemptId == null) {
      await ReassessmentSession.db.updateRow(
        session,
        reSession.copyWith(
          attemptId: UuidValue.fromString(attemptSession.attempt.attemptId),
          status: reSession.status == ReassessmentStatus.available
              ? ReassessmentStatus.inProgress
              : reSession.status,
          updatedAt: DateTime.now().toUtc(),
        ),
      );
    }

    return attemptSession;
  }

  /// Submits and grades a reassessment attempt via [AssessmentAttemptService]
  /// (which recomputes deterministic mastery and refreshes diagnosis), then
  /// records immutable before/after [ImprovementSnapshot] comparisons idempotently.
  static Future<AttemptResultDto> submitReassessment(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue attemptId,
  }) async {
    await _requireStudent(session, studentAuthUserId);
    final attempt = await AssessmentAttempt.db.findById(session, attemptId);
    if (attempt == null) {
      throw ReassessmentException(
        reason: ReassessmentErrorReason.notFound,
        message: 'Attempt not found.',
      );
    }
    if (attempt.studentAuthUserId != studentAuthUserId) {
      throw ReassessmentException(
        reason: ReassessmentErrorReason.forbidden,
        message: 'You are not authorized to submit this reassessment.',
      );
    }
    final reSession = await ReassessmentSession.db.findFirstRow(
      session,
      where: (t) =>
          t.assessmentId.equals(attempt.assessmentId) &
          t.studentAuthUserId.equals(studentAuthUserId),
    );
    if (reSession == null) {
      throw ReassessmentException(
        reason: ReassessmentErrorReason.notFound,
        message: 'Reassessment session not found for this attempt.',
      );
    }

    // Reuse existing idempotent transactional grading + mastery + diagnosis flow.
    final result = await AssessmentAttemptService.instance.submitAssessment(
      session,
      studentAuthUserId: studentAuthUserId,
      attemptId: attemptId,
    );

    final now = DateTime.now().toUtc();
    await session.db.transaction((tx) async {
      final current = await ReassessmentSession.db.findById(
        session,
        reSession.id!,
        transaction: tx,
      );
      if (current == null) return;
      if (current.status == ReassessmentStatus.completed ||
          current.status == ReassessmentStatus.evaluated) {
        return;
      }

      final targets = await ReassessmentConcept.db.find(
        session,
        where: (t) => t.reassessmentSessionId.equals(current.id!),
        orderBy: (t) => t.targetOrder,
        transaction: tx,
      );

      for (final target in targets) {
        final existingImp = await ImprovementSnapshot.db.findFirstRow(
          session,
          where: (t) =>
              t.reassessmentSessionId.equals(current.id!) &
              t.conceptId.equals(target.conceptId),
          transaction: tx,
        );
        if (existingImp != null) continue;

        final baselineSnap = target.baselineSnapshotId == null
            ? null
            : await MasterySnapshot.db.findById(
                session,
                target.baselineSnapshotId!,
                transaction: tx,
              );
        final postSnap = await MasterySnapshot.db.findFirstRow(
          session,
          where: (t) =>
              t.studentAuthUserId.equals(studentAuthUserId) &
              t.courseId.equals(current.courseId) &
              t.conceptId.equals(target.conceptId) &
              t.isLatest.equals(true),
          transaction: tx,
        );

        final calc = ImprovementAnalyticsEngine.evaluate(
          ImprovementEvidencePair(
            studentId: studentAuthUserId.toString(),
            courseId: current.courseId.toString(),
            conceptId: target.conceptId.toString(),
            baselineStudentId: baselineSnap?.studentAuthUserId.toString(),
            baselineCourseId: baselineSnap?.courseId.toString(),
            baselineConceptId: baselineSnap?.conceptId.toString(),
            baselineMasteryPercent: baselineSnap?.masteryPercent,
            baselineBand: baselineSnap == null
                ? CalculatedMasteryBand.unassessed
                : _toCalculatedBand(baselineSnap.band),
            baselineComputedAt: baselineSnap?.computedAt,
            reassessmentStudentId: postSnap?.studentAuthUserId.toString(),
            reassessmentCourseId: postSnap?.courseId.toString(),
            reassessmentConceptId: postSnap?.conceptId.toString(),
            reassessmentMasteryPercent: postSnap?.masteryPercent,
            reassessmentBand: postSnap == null
                ? CalculatedMasteryBand.unassessed
                : _toCalculatedBand(postSnap.band),
            reassessmentComputedAt: postSnap?.computedAt,
          ),
        );

        await ImprovementSnapshot.db.insertRow(
          session,
          ImprovementSnapshot(
            studentAuthUserId: studentAuthUserId,
            courseId: current.courseId,
            conceptId: target.conceptId,
            reassessmentSessionId: current.id!,
            baselineSnapshotId: baselineSnap?.id,
            reassessmentSnapshotId: postSnap?.id,
            baselineMasteryPercent: calc.baselineMasteryPercent,
            reassessmentMasteryPercent: calc.reassessmentMasteryPercent,
            improvementDelta: calc.improvementDelta,
            baselineBand: _toMasteryBand(calc.baselineBand),
            reassessmentBand: _toMasteryBand(calc.reassessmentBand),
            category: _toCategory(calc.category),
            algorithmVersion: calc.algorithmVersion,
            computedAt: now,
          ),
          transaction: tx,
        );

        await ReassessmentConcept.db.updateRow(
          session,
          target.copyWith(reassessmentSnapshotId: postSnap?.id),
          transaction: tx,
        );
      }

      await ReassessmentSession.db.updateRow(
        session,
        current.copyWith(
          attemptId: attemptId,
          status: ReassessmentStatus.completed,
          submittedAt: result.attempt.submittedAt ?? now,
          evaluatedAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );
    });

    return result;
  }

  static Future<CourseImprovementSummaryDto> getMyImprovementSummary(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
  }) async {
    final course = await _requireStudentEnrolledCourse(
      session,
      studentAuthUserId,
      courseId,
    );
    return buildCourseImprovementSummary(
      session,
      studentAuthUserId: studentAuthUserId,
      course: course,
    );
  }

  static Future<CourseImprovementSummaryDto> buildCourseImprovementSummary(
    Session session, {
    required UuidValue studentAuthUserId,
    required Course course,
  }) async {
    final sessions = await ReassessmentSession.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(course.id!),
    );
    final records = await ImprovementSnapshot.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(course.id!),
      orderBy: (t) => t.computedAt.desc(),
    );

    final completedCount = sessions
        .where(
          (s) =>
              s.status == ReassessmentStatus.completed ||
              s.status == ReassessmentStatus.evaluated,
        )
        .length;
    final deltas = records
        .map((r) => r.improvementDelta)
        .whereType<double>()
        .toList();
    final avgDelta = deltas.isEmpty
        ? null
        : ((deltas.fold<double>(0.0, (a, b) => a + b) / deltas.length) * 100.0)
                  .round() /
              100.0;

    return CourseImprovementSummaryDto(
      courseId: course.id!.toString(),
      courseCode: course.code,
      algorithmVersion: ImprovementAnalyticsEngine.algorithmVersion,
      totalReassessmentSessions: sessions.length,
      completedReassessments: completedCount,
      measuredConceptCount: records.length,
      improvedCount: records
          .where((r) => r.category == ImprovementCategory.improved)
          .length,
      unchangedCount: records
          .where((r) => r.category == ImprovementCategory.unchanged)
          .length,
      declinedCount: records
          .where((r) => r.category == ImprovementCategory.declined)
          .length,
      insufficientEvidenceCount: records
          .where((r) => r.category == ImprovementCategory.insufficientEvidence)
          .length,
      averageImprovementDelta: avgDelta,
      lastEvaluatedAt: records.isEmpty ? null : records.first.computedAt,
    );
  }

  static Future<ConceptImprovementDto> getMyConceptImprovement(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
    required UuidValue conceptId,
  }) async {
    final course = await _requireStudentEnrolledCourse(
      session,
      studentAuthUserId,
      courseId,
    );
    final concept = await Concept.db.findById(session, conceptId);
    if (concept == null ||
        concept.courseId != courseId ||
        concept.status != ConceptStatus.approved) {
      throw ReassessmentException(
        reason: ReassessmentErrorReason.notFound,
        message: 'Approved concept not found in this course.',
      );
    }

    final latest = await ImprovementSnapshot.db.findFirstRow(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId) &
          t.conceptId.equals(conceptId),
      orderBy: (t) => t.computedAt.desc(),
    );
    if (latest == null) {
      return ConceptImprovementDto(
        courseId: courseId.toString(),
        courseCode: course.code,
        conceptId: conceptId.toString(),
        conceptName: concept.normalizedName,
        baselineBand: MasteryBand.unassessed,
        reassessmentBand: MasteryBand.unassessed,
        category: ImprovementCategory.insufficientEvidence,
        algorithmVersion: ImprovementAnalyticsEngine.algorithmVersion,
        recordedAt: DateTime.now().toUtc(),
      );
    }

    return ConceptImprovementDto(
      courseId: courseId.toString(),
      courseCode: course.code,
      conceptId: conceptId.toString(),
      conceptName: concept.normalizedName,
      baselineMasteryPercent: latest.baselineMasteryPercent,
      reassessmentMasteryPercent: latest.reassessmentMasteryPercent,
      improvementDelta: latest.improvementDelta,
      baselineBand: latest.baselineBand,
      reassessmentBand: latest.reassessmentBand,
      category: latest.category,
      algorithmVersion: latest.algorithmVersion,
      recordedAt: latest.computedAt,
    );
  }

  static Future<StudentImprovementHistoryDto> getMyImprovementHistory(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
  }) async {
    final course = await _requireStudentEnrolledCourse(
      session,
      studentAuthUserId,
      courseId,
    );
    final sessions = await ReassessmentSession.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId),
      orderBy: (t) => t.createdAt.desc(),
    );
    final records = await ImprovementSnapshot.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId),
      orderBy: (t) => t.computedAt.desc(),
    );
    return StudentImprovementHistoryDto(
      courseId: courseId.toString(),
      courseCode: course.code,
      reassessments: await _toSummaries(session, sessions, course.code),
      records: await _hydrateImprovementDtos(session, records, course),
    );
  }

  static Future<List<ImprovementTrendDto>> getMyImprovementTrends(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
  }) async {
    await _requireStudentEnrolledCourse(session, studentAuthUserId, courseId);
    final records = await ImprovementSnapshot.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.courseId.equals(courseId),
      orderBy: (t) => t.computedAt,
    );
    final valid = records
        .where(
          (r) =>
              r.baselineMasteryPercent != null &&
              r.reassessmentMasteryPercent != null &&
              r.improvementDelta != null,
        )
        .toList();
    if (valid.isEmpty) return const [];

    final byDay = <String, List<ImprovementSnapshot>>{};
    for (final r in valid) {
      final d = r.computedAt.toUtc();
      final key =
          '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
      byDay.putIfAbsent(key, () => <ImprovementSnapshot>[]).add(r);
    }

    return byDay.entries.map((entry) {
      final list = entry.value;
      final avgBase =
          list.fold<double>(0.0, (s, r) => s + r.baselineMasteryPercent!) /
          list.length;
      final avgPost =
          list.fold<double>(0.0, (s, r) => s + r.reassessmentMasteryPercent!) /
          list.length;
      final avgDelta =
          list.fold<double>(0.0, (s, r) => s + r.improvementDelta!) /
          list.length;
      return ImprovementTrendDto(
        label: entry.key,
        recordedAt: list.last.computedAt,
        averageBaselineMastery: (avgBase * 100.0).round() / 100.0,
        averageReassessmentMastery: (avgPost * 100.0).round() / 100.0,
        averageDelta: (avgDelta * 100.0).round() / 100.0,
        measuredConceptCount: list.length,
      );
    }).toList();
  }

  static Future<Set<String>> _loadPreviouslyAttemptedFingerprints(
    Session session, {
    required UuidValue studentAuthUserId,
    required UuidValue courseId,
  }) async {
    final assessments = await Assessment.db.find(
      session,
      where: (t) => t.courseId.equals(courseId),
    );
    if (assessments.isEmpty) return const {};
    final attempts = await AssessmentAttempt.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentAuthUserId) &
          t.assessmentId.inSet(assessments.map((a) => a.id!).toSet()),
    );
    if (attempts.isEmpty) return const {};
    final answers = await AttemptAnswer.db.find(
      session,
      where: (t) => t.attemptId.inSet(attempts.map((a) => a.id!).toSet()),
    );
    final qIds = answers.map((a) => a.questionId).toSet();
    if (qIds.isEmpty) return const {};
    final questions = await Question.db.find(
      session,
      where: (t) => t.id.inSet(qIds),
    );
    return questions.map((q) => q.fingerprint).toSet();
  }

  static Future<ReassessmentDetailDto> _buildDetail(
    Session session,
    ReassessmentSession reSession,
    Course course,
  ) async {
    final targets = await ReassessmentConcept.db.find(
      session,
      where: (t) => t.reassessmentSessionId.equals(reSession.id!),
      orderBy: (t) => t.targetOrder,
    );
    final conceptIds = targets.map((t) => t.conceptId).toSet();
    final concepts = conceptIds.isEmpty
        ? const <Concept>[]
        : await Concept.db.find(
            session,
            where: (t) => t.id.inSet(conceptIds),
          );
    final conceptById = {for (final c in concepts) c.id!: c};
    final improvements = await ImprovementSnapshot.db.find(
      session,
      where: (t) => t.reassessmentSessionId.equals(reSession.id!),
      orderBy: (t) => t.computedAt,
    );
    final summary = (await _toSummaries(
      session,
      [reSession],
      course.code,
    )).first;

    return ReassessmentDetailDto(
      summary: summary,
      targetConceptNames: targets
          .map((t) => conceptById[t.conceptId]?.normalizedName)
          .whereType<String>()
          .toList(),
      improvements: await _hydrateImprovementDtos(
        session,
        improvements,
        course,
      ),
    );
  }

  static Future<List<ReassessmentSummaryDto>> _toSummaries(
    Session session,
    List<ReassessmentSession> sessions,
    String courseCode,
  ) async {
    if (sessions.isEmpty) return const [];
    final sessionIds = sessions.map((s) => s.id!).toSet();
    final assessmentIds = sessions
        .map((s) => s.assessmentId)
        .whereType<UuidValue>()
        .toSet();
    final targets = await ReassessmentConcept.db.find(
      session,
      where: (t) => t.reassessmentSessionId.inSet(sessionIds),
    );
    final targetCounts = <UuidValue, int>{};
    for (final t in targets) {
      targetCounts[t.reassessmentSessionId] =
          (targetCounts[t.reassessmentSessionId] ?? 0) + 1;
    }
    final assessments = assessmentIds.isEmpty
        ? const <Assessment>[]
        : await Assessment.db.find(
            session,
            where: (t) => t.id.inSet(assessmentIds),
          );
    final questionCounts = {
      for (final a in assessments) a.id!: a.questionCount,
    };

    return sessions
        .map(
          (s) => ReassessmentSummaryDto(
            reassessmentId: s.id!.toString(),
            courseId: s.courseId.toString(),
            courseCode: courseCode,
            assessmentId: s.assessmentId?.toString(),
            attemptId: s.attemptId?.toString(),
            title: s.title,
            status: s.status,
            targetConceptCount: targetCounts[s.id!] ?? 0,
            questionCount: s.assessmentId == null
                ? 0
                : (questionCounts[s.assessmentId!] ?? 0),
            planningVersion: s.planningVersion,
            createdAt: s.createdAt,
            updatedAt: s.updatedAt,
            submittedAt: s.submittedAt,
            evaluatedAt: s.evaluatedAt,
          ),
        )
        .toList();
  }

  static Future<List<ConceptImprovementDto>> _hydrateImprovementDtos(
    Session session,
    List<ImprovementSnapshot> records,
    Course course,
  ) async {
    if (records.isEmpty) return const [];
    final conceptIds = records.map((r) => r.conceptId).toSet();
    final concepts = await Concept.db.find(
      session,
      where: (t) => t.id.inSet(conceptIds),
    );
    final conceptNameById = {for (final c in concepts) c.id!: c.normalizedName};
    return records
        .map(
          (r) => ConceptImprovementDto(
            courseId: course.id!.toString(),
            courseCode: course.code,
            conceptId: r.conceptId.toString(),
            conceptName: conceptNameById[r.conceptId] ?? 'Concept',
            baselineMasteryPercent: r.baselineMasteryPercent,
            reassessmentMasteryPercent: r.reassessmentMasteryPercent,
            improvementDelta: r.improvementDelta,
            baselineBand: r.baselineBand,
            reassessmentBand: r.reassessmentBand,
            category: r.category,
            algorithmVersion: r.algorithmVersion,
            recordedAt: r.computedAt,
          ),
        )
        .toList();
  }

  static CalculatedMasteryBand _toCalculatedBand(MasteryBand band) =>
      switch (band) {
        MasteryBand.mastered => CalculatedMasteryBand.mastered,
        MasteryBand.proficient => CalculatedMasteryBand.proficient,
        MasteryBand.developing => CalculatedMasteryBand.developing,
        MasteryBand.critical => CalculatedMasteryBand.critical,
        MasteryBand.unassessed => CalculatedMasteryBand.unassessed,
      };

  static MasteryBand _toMasteryBand(CalculatedMasteryBand band) =>
      switch (band) {
        CalculatedMasteryBand.mastered => MasteryBand.mastered,
        CalculatedMasteryBand.proficient => MasteryBand.proficient,
        CalculatedMasteryBand.developing => MasteryBand.developing,
        CalculatedMasteryBand.critical => MasteryBand.critical,
        CalculatedMasteryBand.unassessed => MasteryBand.unassessed,
      };

  static ImprovementCategory _toCategory(CalculatedImprovementCategory cat) =>
      switch (cat) {
        CalculatedImprovementCategory.improved => ImprovementCategory.improved,
        CalculatedImprovementCategory.unchanged =>
          ImprovementCategory.unchanged,
        CalculatedImprovementCategory.declined => ImprovementCategory.declined,
        CalculatedImprovementCategory.insufficientEvidence =>
          ImprovementCategory.insufficientEvidence,
      };
}
