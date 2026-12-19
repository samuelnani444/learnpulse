import 'package:learnpulse_client/learnpulse_client.dart' as dto;

import '../../../../core/theme/app_colors.dart';
import '../../domain/models/cohort_analytics.dart';
import '../../domain/models/teacher_course_overview.dart';
import '../../domain/models/teacher_profile.dart';
import '../../domain/models/teacher_student_record.dart';

/// Pure static mappers converting generated Serverpod Teacher Dashboard and
/// analytics DTOs into frontend domain models.
abstract final class TeacherDashboardDtoMapper {
  static const int defaultStudentPageSize = 20;
  static const int defaultActivityPageSize = 10;

  static TeacherProfileSummary buildProfile({
    String displayName = '',
    String email = '',
  }) {
    final trimmedName = displayName.trim();
    final safeName = trimmedName.isNotEmpty
        ? trimmedName
        : (email.trim().contains('@')
              ? email.trim().split('@').first
              : 'Instructor');
    return TeacherProfileSummary(
      userId: '',
      displayName: safeName,
      email: email,
      department: 'Instructor Workspace',
      termLabel: '',
    );
  }

  static TeacherClassAnalyticsSummary fromDashboardDto(
    dto.TeacherDashboardDto summary, {
    List<ConceptBottleneckItem> conceptBottlenecks = const [],
    TeacherImprovementAnalytics? improvementAnalytics,
    TeacherRecoveryAnalytics? recoveryAnalytics,
    TeacherAssessmentAnalytics? assessmentAnalytics,
    PaginatedCourseActivities? recentActivities,
  }) {
    final mastery = summary.averageCourseMasteryPercent;
    final delta = summary.averageImprovementDelta;
    final distribution = parseBandDistribution(summary.bandDistribution);

    return TeacherClassAnalyticsSummary(
      metrics: TeacherCohortMetrics(
        activeCoursesCount: summary.totalOwnedCourses,
        totalStudentsCount: summary.totalActiveEnrollments,
        // Never treat provisional snapshot bandDistribution counts as unique students.
        studentsRequiringAttention: summary.totalActiveKnowledgeGaps,
        cohortAverageMasteryPercent: mastery ?? 0,
        cohortMasteryDeltaPercent: delta ?? 0,
        assessmentCompletionPercent: summary.totalRecoveryActivities == 0
            ? 0
            : (summary.totalCompletedRecoveryActivities /
                      summary.totalRecoveryActivities) *
                  100,
        overallBand: deriveBandFromAverage(
          mastery,
          assessedCount: summary.studentsWithEvidenceCount,
        ),
        bandDistribution: distribution,
        isMasteryAssessed: mastery != null,
        hasImprovementDelta: delta != null,
        publishedCoursesCount: summary.publishedCourses,
        totalAssessmentsCount: summary.totalAssessments,
        assessedStudentsCount: summary.studentsWithEvidenceCount,
        unassessedStudentsCount:
            (summary.totalActiveEnrollments - summary.studentsWithEvidenceCount)
                .clamp(0, summary.totalActiveEnrollments),
        isBandDistributionProvisional: true,
        usesActiveGapsForAttention: true,
      ),
      // TeacherDashboardDto does not provide longitudinal weekly trend points.
      trends: const [],
      conceptBottlenecks: conceptBottlenecks,
      improvementAnalytics: improvementAnalytics,
      recoveryAnalytics: recoveryAnalytics,
      assessmentAnalytics: assessmentAnalytics,
      recentActivities: recentActivities,
    );
  }

  static TeacherClassAnalyticsSummary fromScopedAnalytics({
    required int totalOwnedCourses,
    required dto.TeacherCourseAnalyticsDto courseAnalytics,
    required List<ConceptBottleneckItem> conceptBottlenecks,
    TeacherImprovementAnalytics? improvementAnalytics,
    TeacherRecoveryAnalytics? recoveryAnalytics,
    TeacherAssessmentAnalytics? assessmentAnalytics,
    PaginatedCourseActivities? recentActivities,
  }) {
    final mastery = courseAnalytics.averageMasteryPercent;
    final delta = courseAnalytics.averageImprovementDelta;
    final distribution = parseBandDistribution(
      courseAnalytics.bandDistribution,
    );

    return TeacherClassAnalyticsSummary(
      metrics: TeacherCohortMetrics(
        activeCoursesCount: 1,
        totalStudentsCount: courseAnalytics.enrolledStudentCount,
        // Never treat provisional snapshot bandDistribution counts as unique students.
        studentsRequiringAttention: courseAnalytics.activeGapCount,
        cohortAverageMasteryPercent: mastery ?? 0,
        cohortMasteryDeltaPercent: delta ?? 0,
        assessmentCompletionPercent: courseAnalytics.recoveryCompletionPercent,
        overallBand: deriveBandFromAverage(
          mastery,
          assessedCount: courseAnalytics.assessedStudentCount,
        ),
        bandDistribution: distribution,
        isMasteryAssessed: mastery != null,
        hasImprovementDelta: delta != null,
        publishedCoursesCount: totalOwnedCourses > 0 ? 1 : 0,
        totalAssessmentsCount: courseAnalytics.assessmentCount,
        assessedStudentsCount: courseAnalytics.assessedStudentCount,
        unassessedStudentsCount: courseAnalytics.unassessedStudentCount,
        averageAssessmentScorePercent:
            courseAnalytics.averageAssessmentScorePercent,
        isBandDistributionProvisional: true,
        usesActiveGapsForAttention: true,
      ),
      trends: const [],
      conceptBottlenecks: conceptBottlenecks,
      improvementAnalytics: improvementAnalytics,
      recoveryAnalytics: recoveryAnalytics,
      assessmentAnalytics: assessmentAnalytics,
      recentActivities: recentActivities,
    );
  }

  static TeacherCourseSummary fromCourseSummaryDto(
    dto.TeacherCourseSummaryDto summary, {
    dto.TeacherCourseAnalyticsDto? analytics,
    dto.TeacherAssessmentAnalyticsDto? assessmentAnalytics,
    int? conceptCount,
  }) {
    final mastery = analytics?.averageMasteryPercent;
    final enrolledCount =
        analytics?.enrolledStudentCount ?? summary.activeEnrollmentCount;
    final assessedCount = analytics?.assessedStudentCount ?? 0;

    return TeacherCourseSummary(
      courseId: summary.courseId,
      code: summary.code,
      title: summary.title,
      termLabel: summary.isPublished ? 'Published' : 'Draft',
      inviteCode: '',
      enrolledCount: enrolledCount,
      atRiskCount: analytics?.activeGapCount ?? 0,
      averageMasteryPercent: mastery ?? 0,
      completionPercent: analytics?.recoveryCompletionPercent ?? 0,
      masteryBand: deriveBandFromAverage(mastery, assessedCount: assessedCount),
      conceptCount: conceptCount ?? 0,
      publishedAssessmentCount:
          assessmentAnalytics?.publishedAssessments ??
          analytics?.assessmentCount ??
          0,
      pendingDraftCount: assessmentAnalytics?.draftAssessments ?? 0,
      isPublished: summary.isPublished,
      subjectCount: summary.subjectCount,
      description: summary.description ?? '',
      assessedStudentCount: assessedCount,
      unassessedStudentCount:
          analytics?.unassessedStudentCount ?? enrolledCount,
      averageImprovementDelta: analytics?.averageImprovementDelta,
      atRiskRepresentsActiveGaps: true,
    );
  }

  static TeacherCourseSummary fromCourseAnalyticsDto(
    dto.TeacherCourseAnalyticsDto analytics, {
    dto.TeacherCourseSummaryDto? summary,
    dto.TeacherAssessmentAnalyticsDto? assessmentAnalytics,
    int? conceptCount,
  }) {
    final mastery = analytics.averageMasteryPercent;

    return TeacherCourseSummary(
      courseId: analytics.courseId,
      code: analytics.courseCode,
      title: analytics.title,
      termLabel: summary == null
          ? 'Active Course'
          : (summary.isPublished ? 'Published' : 'Draft'),
      inviteCode: '',
      enrolledCount: analytics.enrolledStudentCount,
      atRiskCount: analytics.activeGapCount,
      averageMasteryPercent: mastery ?? 0,
      completionPercent: analytics.recoveryCompletionPercent,
      masteryBand: deriveBandFromAverage(
        mastery,
        assessedCount: analytics.assessedStudentCount,
      ),
      conceptCount: conceptCount ?? analytics.weakestConceptNames.length,
      publishedAssessmentCount:
          assessmentAnalytics?.publishedAssessments ??
          analytics.assessmentCount,
      pendingDraftCount: assessmentAnalytics?.draftAssessments ?? 0,
      isPublished: summary?.isPublished ?? true,
      subjectCount: summary?.subjectCount ?? 0,
      description: summary?.description ?? '',
      assessedStudentCount: analytics.assessedStudentCount,
      unassessedStudentCount: analytics.unassessedStudentCount,
      averageImprovementDelta: analytics.averageImprovementDelta,
      atRiskRepresentsActiveGaps: true,
    );
  }

  static TeacherCourseOverview fromCourseOverviewDtos({
    required dto.TeacherCourseAnalyticsDto analytics,
    dto.TeacherCourseSummaryDto? summary,
    dto.TeacherRecoverySummaryDto? recoveryDto,
    dto.TeacherAssessmentAnalyticsDto? assessmentDto,
    dto.TeacherImprovementAnalyticsDto? improvementDto,
    int? conceptCount,
  }) {
    final courseSummary = fromCourseAnalyticsDto(
      analytics,
      summary: summary,
      assessmentAnalytics: assessmentDto,
      conceptCount: conceptCount,
    );
    final recoveryAnalytics = recoveryDto == null
        ? null
        : fromRecoverySummaryDto(recoveryDto);
    final assessmentAnalytics = assessmentDto == null
        ? null
        : fromAssessmentAnalyticsDto(assessmentDto);
    final improvementAnalytics = improvementDto == null
        ? null
        : fromImprovementAnalyticsDto(improvementDto);

    final topBottleneck = analytics.weakestConceptNames.isNotEmpty
        ? analytics.weakestConceptNames.join(', ')
        : (recoveryDto != null && recoveryDto.commonRecoveryConcepts.isNotEmpty
              ? recoveryDto.commonRecoveryConcepts.join(', ')
              : 'No weak concepts flagged yet');

    final description = summary?.description?.trim();
    final safeDescription = description != null && description.isNotEmpty
        ? description
        : '${analytics.enrolledStudentCount} enrolled · '
              '${analytics.assessedStudentCount} assessed · '
              '${analytics.unassessedStudentCount} unassessed.';

    return TeacherCourseOverview(
      course: courseSummary,
      description: safeDescription,
      activeRecoveryPlanCount: recoveryDto?.totalActivePlans ?? 0,
      recentDocumentTitle: 'Available in Materials & PDFs',
      topBottleneckConcept: topBottleneck,
      upcomingDeadlineTitle: assessmentDto != null
          ? '${assessmentDto.publishedAssessments} published, '
                '${assessmentDto.draftAssessments} draft'
          : '${analytics.assessmentCount} total assessments',
      averageAssessmentScorePercent:
          assessmentDto?.averageScorePercent ??
          analytics.averageAssessmentScorePercent,
      recoveryCompletionPercent: analytics.recoveryCompletionPercent,
      completedReassessments:
          improvementDto?.completedReassessments ??
          analytics.completedReassessments,
      averageImprovementDelta:
          improvementDto?.averageImprovementDelta ??
          analytics.averageImprovementDelta,
      recoveryAnalytics: recoveryAnalytics,
      assessmentAnalytics: assessmentAnalytics,
      improvementAnalytics: improvementAnalytics,
    );
  }

  static ConceptBottleneckItem fromConceptAnalyticsDto(
    dto.TeacherConceptAnalyticsDto item, {
    required String courseId,
    required String courseCode,
  }) {
    final mastery = item.averageMasteryPercent;
    final assessed = item.assessedStudentCount;
    final belowProficient = item.developingCount + item.criticalCount;

    return ConceptBottleneckItem(
      conceptId: item.conceptId,
      title: item.conceptName,
      courseId: courseId,
      courseCode: courseCode,
      averageMasteryPercent: mastery ?? 0,
      band: deriveBandFromAverage(mastery, assessedCount: assessed),
      studentsBelowProficient: belowProficient > 0
          ? belowProficient
          : item.activeGapCount,
      totalAssessedStudents: assessed,
      isAssessed: mastery != null && assessed > 0,
      unassessedStudentCount: item.unassessedStudentCount,
      prerequisiteRelatedGapCount: item.prerequisiteRelatedGapCount,
      averageImprovementDelta: item.averageImprovementDelta,
    );
  }

  static PaginatedTeacherStudents fromPaginatedStudentsDto(
    dto.PaginatedTeacherStudentsDto page, {
    required String courseId,
    required String courseCode,
  }) {
    return PaginatedTeacherStudents(
      items: page.items
          .map(
            (row) => fromStudentRowDto(
              row,
              courseId: courseId,
              courseCode: courseCode,
            ),
          )
          .toList(),
      page: page.page,
      pageSize: page.pageSize,
      totalCount: page.totalCount,
      hasMore: page.hasMore,
    );
  }

  static TeacherStudentSummary fromStudentRowDto(
    dto.TeacherStudentRowDto row, {
    required String courseId,
    required String courseCode,
    DateTime? fallbackTimestamp,
  }) {
    final mastery = row.averageMasteryPercent;
    final band = fromClientMasteryBand(row.overallBand);
    final isAssessed = mastery != null && band != MasteryBand.unassessed;
    final delta = row.averageImprovementDelta;

    return TeacherStudentSummary(
      // Opaque enrollment identifier only; never exposes raw authUserId or email.
      studentId: row.studentEnrollmentId,
      displayName: row.displayName,
      email: '',
      courseId: courseId,
      courseCode: courseCode,
      overallMasteryPercent: mastery ?? 0,
      masteryDeltaPercent: delta ?? 0,
      completionPercent: row.activeRecoveryProgressPercent,
      masteryBand: band,
      activeRecoveryTasks: row.activeGapCount,
      lastActiveAt: fallbackTimestamp ?? DateTime.utc(1970),
      program: row.program ?? '',
      yearOfStudy: row.yearOfStudy,
      isMasteryAssessed: isAssessed,
      hasImprovementDelta: delta != null,
      completedReassessments: row.completedReassessments,
      assessedConceptCount: row.assessedConceptCount,
    );
  }

  static StudentPerformanceDetail fromStudentDetailDto(
    dto.TeacherStudentDetailDto detail, {
    String? courseTitle,
  }) {
    final studentSummary = fromStudentRowDto(
      detail.student,
      courseId: detail.courseId,
      courseCode: detail.courseCode,
    );

    final conceptScores = [
      for (final gap in detail.activeGaps)
        StudentConceptScore(
          conceptTitle: gap.conceptName,
          masteryPercent: gap.masteryPercent,
          confidencePercent: gap.confidencePercent,
          band: gap.isUnassessed
              ? MasteryBand.unassessed
              : fromClientMasteryBand(gap.band),
          isAssessed: !gap.isUnassessed,
          diagnosisReason: gap.diagnosisReason,
        ),
      for (final imp in detail.improvements)
        if (!detail.activeGaps.any((g) => g.conceptId == imp.conceptId))
          StudentConceptScore(
            conceptTitle: imp.conceptName,
            masteryPercent: imp.reassessmentMasteryPercent ?? 0,
            confidencePercent: 0,
            band: imp.reassessmentMasteryPercent == null
                ? MasteryBand.unassessed
                : fromClientMasteryBand(imp.reassessmentBand),
            isAssessed: imp.reassessmentMasteryPercent != null,
          ),
    ];

    final recentAssessments = [
      for (final attempt in detail.recentAttempts)
        if (attempt.percentageScore != null)
          StudentAssessmentScore(
            assessmentTitle: attempt.assessmentTitle,
            scorePercent: attempt.percentageScore!,
            submittedAt: attempt.submittedAt ?? attempt.startedAt,
          ),
    ];

    var completedTasks = 0;
    var totalTasks = 0;
    String? latestTeacherNote;
    for (final plan in detail.recoveryPlans) {
      completedTasks += plan.completedActivityCount;
      totalTasks += plan.totalActivityCount;
      final note = plan.teacherNote?.trim() ?? '';
      if (note.isNotEmpty) {
        latestTeacherNote = note;
      }
    }

    final statusSummary = detail.recoveryPlans.isNotEmpty
        ? detail.recoveryPlans.first.status.name.toUpperCase()
        : (detail.activeGaps.isEmpty ? 'NO ACTIVE PLAN' : 'GAP FLAGGED');

    final improvedCount = detail.improvements
        .where((i) => i.category == dto.ImprovementCategory.improved)
        .length;
    final declinedCount = detail.improvements
        .where((i) => i.category == dto.ImprovementCategory.declined)
        .length;

    final reassessments = [
      for (final r in detail.reassessments)
        StudentReassessmentSummary(
          reassessmentId: r.reassessmentId,
          title: r.title,
          statusLabel: r.status.name,
          questionCount: r.questionCount,
          // Backend currently returns a hardcoded 0 placeholder for targetConceptCount.
          targetConceptCount: null,
          isTargetConceptCountAvailable: false,
        ),
    ];

    return StudentPerformanceDetail(
      student: studentSummary,
      courseTitle: courseTitle ?? detail.courseCode,
      conceptScores: conceptScores,
      recentAssessments: recentAssessments,
      recoveryPlanStatus: statusSummary,
      completedRecoveryTasks: completedTasks,
      totalRecoveryTasks: totalTasks,
      teacherNote:
          latestTeacherNote ??
          'No instructor guidance note recorded on an active recovery plan.',
      reassessmentCount: detail.reassessments.length,
      improvedConceptCount: improvedCount,
      declinedConceptCount: declinedCount,
      reassessments: reassessments,
    );
  }

  static TeacherImprovementAnalytics fromImprovementAnalyticsDto(
    dto.TeacherImprovementAnalyticsDto item,
  ) {
    return TeacherImprovementAnalytics(
      courseId: item.courseId,
      courseCode: item.courseCode,
      totalReassessmentSessions: item.totalReassessmentSessions,
      completedReassessments: item.completedReassessments,
      measuredConceptCount: item.measuredConceptCount,
      improvedCount: item.improvedCount,
      unchangedCount: item.unchangedCount,
      declinedCount: item.declinedCount,
      insufficientEvidenceCount: item.insufficientEvidenceCount,
      averageImprovementDelta: item.averageImprovementDelta,
      lastEvaluatedAt: item.lastEvaluatedAt,
    );
  }

  static TeacherRecoveryAnalytics fromRecoverySummaryDto(
    dto.TeacherRecoverySummaryDto item,
  ) {
    return TeacherRecoveryAnalytics(
      courseId: item.courseId,
      courseCode: item.courseCode,
      enrolledStudentCount: item.enrolledStudentCount,
      studentsWithActivePlanCount: item.studentsWithActivePlanCount,
      totalActivePlans: item.totalActivePlans,
      totalCompletedActivities: item.totalCompletedActivities,
      totalActivities: item.totalActivities,
      commonRecoveryConcepts: List<String>.unmodifiable(
        item.commonRecoveryConcepts,
      ),
      lastUpdatedAt: item.lastUpdatedAt,
    );
  }

  static TeacherAssessmentAnalytics fromAssessmentAnalyticsDto(
    dto.TeacherAssessmentAnalyticsDto item,
  ) {
    return TeacherAssessmentAnalytics(
      courseId: item.courseId,
      courseCode: item.courseCode,
      totalAssessments: item.totalAssessments,
      publishedAssessments: item.publishedAssessments,
      draftAssessments: item.draftAssessments,
      totalSubmittedAttempts: item.totalSubmittedAttempts,
      averageScorePercent: item.averageScorePercent,
      diagnosticCount: item.diagnosticCount,
      practiceCount: item.practiceCount,
      reassessmentCount: item.reassessmentCount,
      areSubmittedAttemptsProvisional: true,
    );
  }

  static PaginatedCourseActivities fromPaginatedActivitiesDto(
    dto.PaginatedActivitiesDto page,
  ) {
    return PaginatedCourseActivities(
      items: page.items.map(fromActivityDto).toList(),
      limit: page.limit,
      offset: page.offset,
      totalCount: page.totalCount,
      hasMore: page.hasMore,
      isProvisional: true,
    );
  }

  static TeacherCourseActivity fromActivityDto(dto.LearningActivityDto item) {
    final typeLabel = switch (item.type) {
      dto.LearningActivityType.assessmentCompleted => 'Assessment',
      dto.LearningActivityType.lessonReviewed => 'Material',
      dto.LearningActivityType.masteryImproved => 'Mastery',
      dto.LearningActivityType.recoveryTaskCompleted => 'Recovery',
    };

    return TeacherCourseActivity(
      id: item.id,
      typeLabel: typeLabel,
      title: item.title,
      courseCode: item.courseCode,
      occurredAt: item.occurredAt,
      outcomeSummary: item.outcomeSummary,
    );
  }

  static MasteryBand fromClientMasteryBand(dto.MasteryBand band) {
    return switch (band) {
      dto.MasteryBand.unassessed => MasteryBand.unassessed,
      dto.MasteryBand.critical => MasteryBand.critical,
      dto.MasteryBand.developing => MasteryBand.developing,
      dto.MasteryBand.proficient => MasteryBand.proficient,
      dto.MasteryBand.mastered => MasteryBand.mastered,
    };
  }

  static MasteryBand deriveBandFromAverage(
    double? averagePercent, {
    int? assessedCount,
  }) {
    if (averagePercent == null ||
        (assessedCount != null && assessedCount <= 0)) {
      return MasteryBand.unassessed;
    }
    if (averagePercent >= 80) return MasteryBand.mastered;
    if (averagePercent >= 65) return MasteryBand.proficient;
    if (averagePercent >= 45) return MasteryBand.developing;
    return MasteryBand.critical;
  }

  static Map<MasteryBand, int> parseBandDistribution(Map<String, int> raw) {
    final result = <MasteryBand, int>{
      for (final band in MasteryBand.values) band: 0,
    };
    for (final entry in raw.entries) {
      final normalized = entry.key.trim().toLowerCase();
      final band = switch (normalized) {
        'mastered' => MasteryBand.mastered,
        'proficient' => MasteryBand.proficient,
        'developing' => MasteryBand.developing,
        'critical' || 'weak' => MasteryBand.critical,
        'unassessed' => MasteryBand.unassessed,
        _ => null,
      };
      if (band != null && entry.value > 0) {
        result[band] = (result[band] ?? 0) + entry.value;
      }
    }
    return result;
  }
}
