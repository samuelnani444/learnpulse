import 'package:serverpod/serverpod.dart';

import '../auth/role_service.dart';
import '../courses/course_service.dart';
import '../diagnosis/knowledge_gap_service.dart';
import '../generated/protocol.dart';
import '../mastery/mastery_calculation_engine.dart';
import '../mastery/mastery_service.dart';
import '../recovery/recovery_plan_service.dart';
import 'teacher_analytics_math.dart';

/// Batched, N+1-free backend analytics service strictly scoped to courses
/// owned by the authenticated teacher.
abstract final class TeacherDashboardService {
  static Future<void> _requireTeacher(
    Session session,
    UuidValue authUserId,
  ) async {
    final role = await RoleService.getVerifiedRole(session, authUserId);
    if (role != AppRole.teacher) {
      throw TeacherAnalyticsException(
        reason: TeacherAnalyticsErrorReason.forbidden,
        message: 'Teacher analytics access is restricted to teacher accounts.',
      );
    }
  }

  static Future<Course> _requireOwnedCourse(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId,
  ) async {
    await _requireTeacher(session, teacherAuthUserId);
    final course = await Course.db.findById(session, courseId);
    if (course == null) {
      throw TeacherAnalyticsException(
        reason: TeacherAnalyticsErrorReason.notFound,
        message: 'Course not found.',
      );
    }
    if (course.instructorAuthUserId != teacherAuthUserId) {
      throw TeacherAnalyticsException(
        reason: TeacherAnalyticsErrorReason.forbidden,
        message: 'You do not own this course.',
      );
    }
    return course;
  }

  static Future<TeacherDashboardDto> getDashboardSummary(
    Session session,
    UuidValue teacherAuthUserId,
  ) async {
    await _requireTeacher(session, teacherAuthUserId);
    final courses = await Course.db.find(
      session,
      where: (t) => t.instructorAuthUserId.equals(teacherAuthUserId),
      orderBy: (t) => t.createdAt.desc(),
    );
    final courseSummaries = await CourseService.getTeacherCourses(
      session,
      teacherAuthUserId,
    );
    if (courses.isEmpty) {
      return TeacherDashboardDto(
        totalOwnedCourses: 0,
        publishedCourses: 0,
        totalActiveEnrollments: 0,
        totalAssessments: 0,
        studentsWithEvidenceCount: 0,
        bandDistribution: TeacherAnalyticsMath.emptyBandDistribution(),
        totalActiveKnowledgeGaps: 0,
        totalCompletedRecoveryActivities: 0,
        totalRecoveryActivities: 0,
        completedReassessments: 0,
        courses: const [],
      );
    }

    final courseIds = courses.map((c) => c.id!).toSet();
    final enrollments = await CourseEnrollment.db.find(
      session,
      where: (t) =>
          t.courseId.inSet(courseIds) &
          t.status.equals(EnrollmentStatus.active),
    );
    final enrolledStudentIds = enrollments
        .map((e) => e.studentAuthUserId)
        .toSet();
    final assessmentsCount = await Assessment.db.count(
      session,
      where: (t) => t.courseId.inSet(courseIds),
    );

    final snapshots = enrolledStudentIds.isEmpty
        ? const <MasterySnapshot>[]
        : await MasterySnapshot.db.find(
            session,
            where: (t) =>
                t.courseId.inSet(courseIds) &
                t.studentAuthUserId.inSet(enrolledStudentIds) &
                t.isLatest.equals(true),
          );
    final dist = TeacherAnalyticsMath.emptyBandDistribution();
    final studentsWithEvidence = <UuidValue>{};
    DateTime? lastUpdatedAt;
    for (final s in snapshots) {
      studentsWithEvidence.add(s.studentAuthUserId);
      dist[s.band.name] = (dist[s.band.name] ?? 0) + 1;
      if (lastUpdatedAt == null || s.computedAt.isAfter(lastUpdatedAt)) {
        lastUpdatedAt = s.computedAt;
      }
    }

    final openGapsCount = enrolledStudentIds.isEmpty
        ? 0
        : await KnowledgeGap.db.count(
            session,
            where: (t) =>
                t.courseId.inSet(courseIds) &
                t.studentAuthUserId.inSet(enrolledStudentIds) &
                (t.status.equals(GapStatus.active) |
                    t.status.equals(GapStatus.recovering)),
          );

    final activePlans = enrolledStudentIds.isEmpty
        ? const <RecoveryPlan>[]
        : await RecoveryPlan.db.find(
            session,
            where: (t) =>
                t.courseId.inSet(courseIds) &
                t.studentAuthUserId.inSet(enrolledStudentIds) &
                t.status.equals(RecoveryPlanStatus.active),
          );
    final totalRecoveryActivities = activePlans.fold<int>(
      0,
      (s, p) => s + p.totalActivityCount,
    );
    final totalCompletedRecoveryActivities = activePlans.fold<int>(
      0,
      (s, p) => s + p.completedActivityCount,
    );

    final completedReassessments = enrolledStudentIds.isEmpty
        ? 0
        : await ReassessmentSession.db.count(
            session,
            where: (t) =>
                t.courseId.inSet(courseIds) &
                t.studentAuthUserId.inSet(enrolledStudentIds) &
                (t.status.equals(ReassessmentStatus.completed) |
                    t.status.equals(ReassessmentStatus.evaluated)),
          );

    final improvements = enrolledStudentIds.isEmpty
        ? const <ImprovementSnapshot>[]
        : await ImprovementSnapshot.db.find(
            session,
            where: (t) =>
                t.courseId.inSet(courseIds) &
                t.studentAuthUserId.inSet(enrolledStudentIds),
          );
    final avgDelta = TeacherAnalyticsMath.averageOrNull(
      improvements.map((i) => i.improvementDelta).whereType<double>(),
    );

    return TeacherDashboardDto(
      totalOwnedCourses: courses.length,
      publishedCourses: courses.where((c) => c.isPublished).length,
      totalActiveEnrollments: enrollments.length,
      totalAssessments: assessmentsCount,
      studentsWithEvidenceCount: studentsWithEvidence.length,
      averageCourseMasteryPercent: TeacherAnalyticsMath.averageOrNull(
        snapshots.map((s) => s.masteryPercent),
      ),
      bandDistribution: dist,
      totalActiveKnowledgeGaps: openGapsCount,
      totalCompletedRecoveryActivities: totalCompletedRecoveryActivities,
      totalRecoveryActivities: totalRecoveryActivities,
      completedReassessments: completedReassessments,
      averageImprovementDelta: avgDelta,
      courses: courseSummaries,
      lastUpdatedAt: lastUpdatedAt,
    );
  }

  static Future<TeacherCourseAnalyticsDto> getCourseAnalytics(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId,
  ) async {
    final course = await _requireOwnedCourse(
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

    final assessments = await Assessment.db.find(
      session,
      where: (t) => t.courseId.equals(courseId),
    );
    final assessmentIds = assessments.map((a) => a.id!).toSet();
    final submittedAttempts = assessmentIds.isEmpty || studentIds.isEmpty
        ? const <AssessmentAttempt>[]
        : await AssessmentAttempt.db.find(
            session,
            where: (t) =>
                t.assessmentId.inSet(assessmentIds) &
                t.studentAuthUserId.inSet(studentIds) &
                t.status.equals(AttemptStatus.submitted) &
                t.gradingStatus.equals(GradingStatus.graded),
          );

    final snapshots = studentIds.isEmpty
        ? const <MasterySnapshot>[]
        : await MasterySnapshot.db.find(
            session,
            where: (t) =>
                t.courseId.equals(courseId) &
                t.studentAuthUserId.inSet(studentIds) &
                t.isLatest.equals(true),
          );
    final dist = TeacherAnalyticsMath.emptyBandDistribution();
    final assessedStudents = <UuidValue>{};
    DateTime? lastUpdatedAt;
    for (final s in snapshots) {
      assessedStudents.add(s.studentAuthUserId);
      dist[s.band.name] = (dist[s.band.name] ?? 0) + 1;
      if (lastUpdatedAt == null || s.computedAt.isAfter(lastUpdatedAt)) {
        lastUpdatedAt = s.computedAt;
      }
    }

    final gapSummary = await KnowledgeGapService.getTeacherCourseGapSummary(
      session,
      teacherAuthUserId: teacherAuthUserId,
      courseId: courseId,
    );
    final recoverySummary = await RecoveryPlanService.getTeacherRecoverySummary(
      session,
      teacherAuthUserId: teacherAuthUserId,
      courseId: courseId,
    );
    final improvementSummary = await getCourseImprovementAnalytics(
      session,
      teacherAuthUserId,
      courseId,
    );

    return TeacherCourseAnalyticsDto(
      courseId: courseId.toString(),
      courseCode: course.code,
      title: course.title,
      enrolledStudentCount: studentIds.length,
      assessedStudentCount: assessedStudents.length,
      unassessedStudentCount: (studentIds.length - assessedStudents.length)
          .clamp(0, studentIds.length),
      assessmentCount: assessments.length,
      completedAttemptCount: submittedAttempts.length,
      averageAssessmentScorePercent: TeacherAnalyticsMath.averageOrNull(
        submittedAttempts.map((a) => a.percentageScore).whereType<double>(),
      ),
      averageMasteryPercent: TeacherAnalyticsMath.averageOrNull(
        snapshots.map((s) => s.masteryPercent),
      ),
      bandDistribution: dist,
      activeGapCount: gapSummary.totalActiveGaps,
      recoveryCompletionPercent: TeacherAnalyticsMath.percentage(
        recoverySummary.totalCompletedActivities,
        recoverySummary.totalActivities,
      ),
      completedReassessments: improvementSummary.completedReassessments,
      averageImprovementDelta: improvementSummary.averageImprovementDelta,
      weakestConceptNames: gapSummary.conceptStats
          .take(5)
          .map((c) => c.conceptName)
          .toList(),
      lastUpdatedAt: lastUpdatedAt ?? gapSummary.lastUpdatedAt,
    );
  }

  static Future<List<TeacherConceptAnalyticsDto>> getCourseConceptAnalytics(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId,
  ) async {
    await _requireOwnedCourse(session, teacherAuthUserId, courseId);
    final concepts = await Concept.db.find(
      session,
      where: (t) =>
          t.courseId.equals(courseId) & t.status.equals(ConceptStatus.approved),
      orderBy: (t) => t.normalizedName,
    );
    if (concepts.isEmpty) return const [];

    final enrollments = await CourseEnrollment.db.find(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.status.equals(EnrollmentStatus.active),
    );
    final studentIds = enrollments.map((e) => e.studentAuthUserId).toSet();
    final conceptIds = concepts.map((c) => c.id!).toSet();

    final snapshots = studentIds.isEmpty
        ? const <MasterySnapshot>[]
        : await MasterySnapshot.db.find(
            session,
            where: (t) =>
                t.courseId.equals(courseId) &
                t.conceptId.inSet(conceptIds) &
                t.studentAuthUserId.inSet(studentIds) &
                t.isLatest.equals(true),
          );
    final openGaps = studentIds.isEmpty
        ? const <KnowledgeGap>[]
        : await KnowledgeGap.db.find(
            session,
            where: (t) =>
                t.courseId.equals(courseId) &
                t.conceptId.inSet(conceptIds) &
                t.studentAuthUserId.inSet(studentIds) &
                (t.status.equals(GapStatus.active) |
                    t.status.equals(GapStatus.recovering)),
          );
    final improvements = studentIds.isEmpty
        ? const <ImprovementSnapshot>[]
        : await ImprovementSnapshot.db.find(
            session,
            where: (t) =>
                t.courseId.equals(courseId) &
                t.conceptId.inSet(conceptIds) &
                t.studentAuthUserId.inSet(studentIds),
          );

    final snapsByConcept = <UuidValue, List<MasterySnapshot>>{};
    for (final s in snapshots) {
      snapsByConcept.putIfAbsent(s.conceptId, () => []).add(s);
    }
    final gapsByConcept = <UuidValue, List<KnowledgeGap>>{};
    for (final g in openGaps) {
      gapsByConcept.putIfAbsent(g.conceptId, () => []).add(g);
    }
    final deltasByConcept = <UuidValue, List<double>>{};
    for (final i in improvements) {
      final d = i.improvementDelta;
      if (d != null) {
        deltasByConcept.putIfAbsent(i.conceptId, () => []).add(d);
      }
    }

    return concepts.map((c) {
      final snaps = snapsByConcept[c.id!] ?? const [];
      final gaps = gapsByConcept[c.id!] ?? const [];
      final deltas = deltasByConcept[c.id!] ?? const [];
      final assessedStudents = snaps.map((s) => s.studentAuthUserId).toSet();
      return TeacherConceptAnalyticsDto(
        conceptId: c.id!.toString(),
        conceptName: c.normalizedName,
        assessedStudentCount: assessedStudents.length,
        masteredCount: snaps
            .where((s) => s.band == MasteryBand.mastered)
            .length,
        proficientCount: snaps
            .where((s) => s.band == MasteryBand.proficient)
            .length,
        developingCount: snaps
            .where((s) => s.band == MasteryBand.developing)
            .length,
        criticalCount: snaps
            .where((s) => s.band == MasteryBand.critical)
            .length,
        unassessedStudentCount: (studentIds.length - assessedStudents.length)
            .clamp(0, studentIds.length),
        averageMasteryPercent: TeacherAnalyticsMath.averageOrNull(
          snaps.map((s) => s.masteryPercent),
        ),
        activeGapCount: gaps.length,
        prerequisiteRelatedGapCount: gaps
            .where((g) => g.isPrerequisiteRelated)
            .length,
        averageImprovementDelta: TeacherAnalyticsMath.averageOrNull(deltas),
      );
    }).toList();
  }

  static Future<PaginatedTeacherStudentsDto> getCourseStudentProgress(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId, {
    required int page,
    required int pageSize,
  }) async {
    await _requireOwnedCourse(session, teacherAuthUserId, courseId);
    final paging = _validatePageOrThrow(page: page, pageSize: pageSize);

    final totalCount = await CourseEnrollment.db.count(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.status.equals(EnrollmentStatus.active),
    );
    final enrollments = await CourseEnrollment.db.find(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.status.equals(EnrollmentStatus.active),
      orderBy: (t) => t.enrolledAt,
      limit: paging.pageSize,
      offset: paging.offset,
    );
    if (enrollments.isEmpty) {
      return PaginatedTeacherStudentsDto(
        items: const [],
        page: paging.page,
        pageSize: paging.pageSize,
        totalCount: totalCount,
        hasMore: false,
      );
    }

    final rows = await _buildStudentRows(session, courseId, enrollments);
    return PaginatedTeacherStudentsDto(
      items: rows,
      page: paging.page,
      pageSize: paging.pageSize,
      totalCount: totalCount,
      hasMore: paging.offset + rows.length < totalCount,
    );
  }

  static Future<TeacherStudentDetailDto> getStudentCourseProgress(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId,
    UuidValue studentEnrollmentId,
  ) async {
    final course = await _requireOwnedCourse(
      session,
      teacherAuthUserId,
      courseId,
    );
    final enrollment = await CourseEnrollment.db.findById(
      session,
      studentEnrollmentId,
    );
    if (enrollment == null || enrollment.courseId != courseId) {
      throw TeacherAnalyticsException(
        reason: TeacherAnalyticsErrorReason.notFound,
        message: 'Student enrollment not found in this course.',
      );
    }

    final studentId = enrollment.studentAuthUserId;
    final row = (await _buildStudentRows(session, courseId, [
      enrollment,
    ])).first;
    final profile = await StudentProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(studentId),
    );

    final assessments = await Assessment.db.find(
      session,
      where: (t) => t.courseId.equals(courseId),
    );
    final assessmentById = {for (final a in assessments) a.id!: a};
    final attempts = assessments.isEmpty
        ? const <AssessmentAttempt>[]
        : await AssessmentAttempt.db.find(
            session,
            where: (t) =>
                t.studentAuthUserId.equals(studentId) &
                t.assessmentId.inSet(assessmentById.keys.toSet()),
            orderBy: (t) => t.createdAt.desc(),
            limit: 10,
          );

    final gaps = await KnowledgeGapService.getTeacherStudentGaps(
      session,
      teacherAuthUserId: teacherAuthUserId,
      courseId: courseId,
      studentEnrollmentId: studentEnrollmentId,
    );
    final recoveryPlans = await RecoveryPlan.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentId) & t.courseId.equals(courseId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 5,
    );
    final recoveryPlanIds = recoveryPlans.map((p) => p.id!).toSet();
    final recoveryActivities = recoveryPlanIds.isEmpty
        ? const <RecoveryActivity>[]
        : await RecoveryActivity.db.find(
            session,
            where: (t) => t.recoveryPlanId.inSet(recoveryPlanIds),
          );
    final estimatedMinutesByPlan = <UuidValue, int>{};
    for (final act in recoveryActivities) {
      estimatedMinutesByPlan[act.recoveryPlanId] =
          (estimatedMinutesByPlan[act.recoveryPlanId] ?? 0) +
          act.estimatedMinutes;
    }
    final reassessments = await ReassessmentSession.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentId) & t.courseId.equals(courseId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 10,
    );
    final improvements = await ImprovementSnapshot.db.find(
      session,
      where: (t) =>
          t.studentAuthUserId.equals(studentId) & t.courseId.equals(courseId),
      orderBy: (t) => t.computedAt.desc(),
      limit: 20,
    );
    final conceptIds = improvements.map((i) => i.conceptId).toSet();
    final concepts = conceptIds.isEmpty
        ? const <Concept>[]
        : await Concept.db.find(
            session,
            where: (t) => t.id.inSet(conceptIds),
          );
    final conceptNameById = {for (final c in concepts) c.id!: c.normalizedName};

    return TeacherStudentDetailDto(
      student: row,
      institution: profile?.institution,
      courseId: courseId.toString(),
      courseCode: course.code,
      recentAttempts: attempts
          .map(
            (a) => AttemptSummaryDto(
              attemptId: a.id!.toString(),
              assessmentId: a.assessmentId.toString(),
              courseId: courseId.toString(),
              assessmentTitle:
                  assessmentById[a.assessmentId]?.title ?? 'Assessment',
              assessmentType:
                  assessmentById[a.assessmentId]?.type ??
                  AssessmentType.diagnostic,
              status: a.status,
              gradingStatus: a.gradingStatus,
              startedAt: a.startedAt,
              submittedAt: a.submittedAt,
              totalEarnedMarks: a.totalEarnedMarks,
              totalMaxMarks: a.totalMaxMarks,
              percentageScore: a.percentageScore,
            ),
          )
          .toList(),
      activeGaps: gaps
          .where(
            (g) =>
                g.status == GapStatus.active ||
                g.status == GapStatus.recovering,
          )
          .toList(),
      recoveryPlans: recoveryPlans
          .map(
            (p) => RecoveryPlanSummaryDto(
              planId: p.id!.toString(),
              courseId: courseId.toString(),
              courseCode: course.code,
              title: p.title,
              description: p.description,
              status: p.status,
              diagnosisVersion: p.diagnosisVersion,
              planGenerationVersion: p.planGenerationVersion,
              aiEnriched: p.aiEnriched,
              totalActivityCount: p.totalActivityCount,
              completedActivityCount: p.completedActivityCount,
              progressPercent: TeacherAnalyticsMath.percentage(
                p.completedActivityCount,
                p.totalActivityCount,
              ),
              estimatedTotalMinutes: estimatedMinutesByPlan[p.id!] ?? 0,
              teacherNote: p.teacherNote,
              teacherNoteUpdatedAt: p.teacherNoteUpdatedAt,
              createdAt: p.createdAt,
              updatedAt: p.updatedAt,
              startedAt: p.startedAt,
              completedAt: p.completedAt,
            ),
          )
          .toList(),
      reassessments: reassessments
          .map(
            (r) => ReassessmentSummaryDto(
              reassessmentId: r.id!.toString(),
              courseId: courseId.toString(),
              courseCode: course.code,
              assessmentId: r.assessmentId?.toString(),
              attemptId: r.attemptId?.toString(),
              title: r.title,
              status: r.status,
              targetConceptCount: 0,
              questionCount: r.assessmentId == null
                  ? 0
                  : (assessmentById[r.assessmentId!]?.questionCount ?? 0),
              planningVersion: r.planningVersion,
              createdAt: r.createdAt,
              updatedAt: r.updatedAt,
              submittedAt: r.submittedAt,
              evaluatedAt: r.evaluatedAt,
            ),
          )
          .toList(),
      improvements: improvements
          .map(
            (i) => ConceptImprovementDto(
              courseId: courseId.toString(),
              courseCode: course.code,
              conceptId: i.conceptId.toString(),
              conceptName: conceptNameById[i.conceptId] ?? 'Concept',
              baselineMasteryPercent: i.baselineMasteryPercent,
              reassessmentMasteryPercent: i.reassessmentMasteryPercent,
              improvementDelta: i.improvementDelta,
              baselineBand: i.baselineBand,
              reassessmentBand: i.reassessmentBand,
              category: i.category,
              algorithmVersion: i.algorithmVersion,
              recordedAt: i.computedAt,
            ),
          )
          .toList(),
    );
  }

  static Future<TeacherImprovementAnalyticsDto> getCourseImprovementAnalytics(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId,
  ) async {
    final course = await _requireOwnedCourse(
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
    final sessions = studentIds.isEmpty
        ? const <ReassessmentSession>[]
        : await ReassessmentSession.db.find(
            session,
            where: (t) =>
                t.courseId.equals(courseId) &
                t.studentAuthUserId.inSet(studentIds),
          );
    final records = studentIds.isEmpty
        ? const <ImprovementSnapshot>[]
        : await ImprovementSnapshot.db.find(
            session,
            where: (t) =>
                t.courseId.equals(courseId) &
                t.studentAuthUserId.inSet(studentIds),
            orderBy: (t) => t.computedAt.desc(),
          );

    return TeacherImprovementAnalyticsDto(
      courseId: courseId.toString(),
      courseCode: course.code,
      totalReassessmentSessions: sessions.length,
      completedReassessments: sessions
          .where(
            (s) =>
                s.status == ReassessmentStatus.completed ||
                s.status == ReassessmentStatus.evaluated,
          )
          .length,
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
      averageImprovementDelta: TeacherAnalyticsMath.averageOrNull(
        records.map((r) => r.improvementDelta).whereType<double>(),
      ),
      lastEvaluatedAt: records.isEmpty ? null : records.first.computedAt,
    );
  }

  static Future<TeacherAssessmentAnalyticsDto> getCourseAssessmentAnalytics(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId,
  ) async {
    final course = await _requireOwnedCourse(
      session,
      teacherAuthUserId,
      courseId,
    );
    final assessments = await Assessment.db.find(
      session,
      where: (t) => t.courseId.equals(courseId),
    );
    final assessmentIds = assessments.map((a) => a.id!).toSet();
    final submitted = assessmentIds.isEmpty
        ? const <AssessmentAttempt>[]
        : await AssessmentAttempt.db.find(
            session,
            where: (t) =>
                t.assessmentId.inSet(assessmentIds) &
                t.status.equals(AttemptStatus.submitted) &
                t.gradingStatus.equals(GradingStatus.graded),
          );

    return TeacherAssessmentAnalyticsDto(
      courseId: courseId.toString(),
      courseCode: course.code,
      totalAssessments: assessments.length,
      publishedAssessments: assessments
          .where((a) => a.status == AssessmentStatus.published)
          .length,
      draftAssessments: assessments
          .where((a) => a.status == AssessmentStatus.draft)
          .length,
      totalSubmittedAttempts: submitted.length,
      averageScorePercent: TeacherAnalyticsMath.averageOrNull(
        submitted.map((a) => a.percentageScore).whereType<double>(),
      ),
      diagnosticCount: assessments
          .where((a) => a.type == AssessmentType.diagnostic)
          .length,
      practiceCount: assessments
          .where((a) => a.type == AssessmentType.practice)
          .length,
      reassessmentCount: assessments
          .where((a) => a.type == AssessmentType.reassessment)
          .length,
    );
  }

  static Future<PaginatedActivitiesDto> getRecentCourseActivities(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId, {
    required int limit,
    required int offset,
  }) async {
    await _requireOwnedCourse(session, teacherAuthUserId, courseId);
    final paging = _validateLimitOffsetOrThrow(limit: limit, offset: offset);

    final totalCount = await LearningActivity.db.count(
      session,
      where: (t) => t.courseId.equals(courseId),
    );
    final rows = await LearningActivity.db.find(
      session,
      where: (t) => t.courseId.equals(courseId),
      orderBy: (t) => t.occurredAt.desc(),
      limit: paging.limit,
      offset: paging.offset,
    );
    return PaginatedActivitiesDto(
      items: rows
          .map(
            (a) => LearningActivityDto(
              id: a.id!.toString(),
              type: a.type,
              title: a.title,
              courseCode: a.courseCode,
              occurredAt: a.occurredAt,
              outcomeSummary: a.outcomeSummary,
            ),
          )
          .toList(),
      limit: paging.limit,
      offset: paging.offset,
      totalCount: totalCount,
      hasMore: paging.offset + rows.length < totalCount,
    );
  }

  static Future<List<TeacherStudentRowDto>> _buildStudentRows(
    Session session,
    UuidValue courseId,
    List<CourseEnrollment> enrollments,
  ) async {
    final studentIds = enrollments.map((e) => e.studentAuthUserId).toSet();
    final profiles = await StudentProfile.db.find(
      session,
      where: (t) => t.authUserId.inSet(studentIds),
    );
    final snapshots = await MasterySnapshot.db.find(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.studentAuthUserId.inSet(studentIds) &
          t.isLatest.equals(true),
    );
    final openGaps = await KnowledgeGap.db.find(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.studentAuthUserId.inSet(studentIds) &
          (t.status.equals(GapStatus.active) |
              t.status.equals(GapStatus.recovering)),
    );
    final activePlans = await RecoveryPlan.db.find(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.studentAuthUserId.inSet(studentIds) &
          t.status.equals(RecoveryPlanStatus.active),
    );
    final reassessments = await ReassessmentSession.db.find(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.studentAuthUserId.inSet(studentIds) &
          (t.status.equals(ReassessmentStatus.completed) |
              t.status.equals(ReassessmentStatus.evaluated)),
    );
    final improvements = await ImprovementSnapshot.db.find(
      session,
      where: (t) =>
          t.courseId.equals(courseId) & t.studentAuthUserId.inSet(studentIds),
    );

    final profileById = {for (final p in profiles) p.authUserId: p};
    final snapsByStudent = <UuidValue, List<MasterySnapshot>>{};
    for (final s in snapshots) {
      snapsByStudent.putIfAbsent(s.studentAuthUserId, () => []).add(s);
    }
    final gapCountByStudent = <UuidValue, int>{};
    for (final g in openGaps) {
      gapCountByStudent[g.studentAuthUserId] =
          (gapCountByStudent[g.studentAuthUserId] ?? 0) + 1;
    }
    final planByStudent = <UuidValue, RecoveryPlan>{};
    for (final p in activePlans) {
      planByStudent.putIfAbsent(p.studentAuthUserId, () => p);
    }
    final reCountByStudent = <UuidValue, int>{};
    for (final r in reassessments) {
      reCountByStudent[r.studentAuthUserId] =
          (reCountByStudent[r.studentAuthUserId] ?? 0) + 1;
    }
    final deltasByStudent = <UuidValue, List<double>>{};
    for (final i in improvements) {
      final d = i.improvementDelta;
      if (d != null) {
        deltasByStudent.putIfAbsent(i.studentAuthUserId, () => []).add(d);
      }
    }

    return enrollments.map((e) {
      final sId = e.studentAuthUserId;
      final profile = profileById[sId];
      final snaps = snapsByStudent[sId] ?? const [];
      final avgMastery = TeacherAnalyticsMath.averageOrNull(
        snaps.map((s) => s.masteryPercent),
      );
      final avgConfidence = TeacherAnalyticsMath.averageOrNull(
        snaps.map((s) => s.confidence),
      );
      final band = avgMastery == null
          ? MasteryBand.unassessed
          : MasteryService.toMasteryBand(
              MasteryCalculationEngine.classifyOverallBand(
                assessedConceptCount: snaps.length,
                averageMasteryPercent: avgMastery,
                averageConfidence: avgConfidence ?? 0.0,
              ),
            );
      final plan = planByStudent[sId];
      return TeacherStudentRowDto(
        studentEnrollmentId: e.id!.toString(),
        displayName: profile?.displayName ?? 'Enrolled Student',
        program: profile?.program,
        yearOfStudy: profile?.yearOfStudy,
        enrollmentStatus: e.status,
        assessedConceptCount: snaps.length,
        averageMasteryPercent: avgMastery,
        overallBand: band,
        activeGapCount: gapCountByStudent[sId] ?? 0,
        activeRecoveryProgressPercent: plan == null
            ? 0.0
            : TeacherAnalyticsMath.percentage(
                plan.completedActivityCount,
                plan.totalActivityCount,
              ),
        completedReassessments: reCountByStudent[sId] ?? 0,
        averageImprovementDelta: TeacherAnalyticsMath.averageOrNull(
          deltasByStudent[sId] ?? const [],
        ),
      );
    }).toList();
  }

  static ({int page, int pageSize, int offset}) _validatePageOrThrow({
    required int page,
    required int pageSize,
  }) {
    try {
      return TeacherAnalyticsMath.validatePage(page: page, pageSize: pageSize);
    } on FormatException catch (e) {
      throw TeacherAnalyticsException(
        reason: TeacherAnalyticsErrorReason.invalidInput,
        message: e.message,
      );
    }
  }

  static ({int limit, int offset}) _validateLimitOffsetOrThrow({
    required int limit,
    required int offset,
  }) {
    try {
      return TeacherAnalyticsMath.validateLimitOffset(
        limit: limit,
        offset: offset,
      );
    } on FormatException catch (e) {
      throw TeacherAnalyticsException(
        reason: TeacherAnalyticsErrorReason.invalidInput,
        message: e.message,
      );
    }
  }
}
