import 'package:flutter/foundation.dart';

import '../../../../core/theme/app_colors.dart';

/// Aggregated cohort metrics for the teacher overview.
@immutable
class TeacherCohortMetrics {
  const TeacherCohortMetrics({
    required this.activeCoursesCount,
    required this.totalStudentsCount,
    required this.studentsRequiringAttention,
    required this.cohortAverageMasteryPercent,
    required this.cohortMasteryDeltaPercent,
    required this.assessmentCompletionPercent,
    required this.overallBand,
    required this.bandDistribution,
    this.isMasteryAssessed = true,
    this.hasImprovementDelta = true,
    this.publishedCoursesCount = 0,
    this.totalAssessmentsCount = 0,
    this.assessedStudentsCount = 0,
    this.unassessedStudentsCount = 0,
    this.averageAssessmentScorePercent,
    this.isBandDistributionProvisional = false,
    this.usesActiveGapsForAttention = false,
  });

  final int activeCoursesCount;
  final int totalStudentsCount;
  final int studentsRequiringAttention;
  final double cohortAverageMasteryPercent;
  final double cohortMasteryDeltaPercent;
  final double assessmentCompletionPercent;
  final MasteryBand overallBand;
  final Map<MasteryBand, int> bandDistribution;
  final bool isMasteryAssessed;
  final bool hasImprovementDelta;
  final int publishedCoursesCount;
  final int totalAssessmentsCount;
  final int assessedStudentsCount;
  final int unassessedStudentsCount;
  final double? averageAssessmentScorePercent;
  final bool isBandDistributionProvisional;
  final bool usesActiveGapsForAttention;
}

/// Longitudinal cohort mastery snapshot point.
@immutable
class CohortTrendPoint {
  const CohortTrendPoint({
    required this.label,
    required this.averageMasteryPercent,
    required this.completionPercent,
  });

  final String label;
  final double averageMasteryPercent;
  final double completionPercent;
}

/// Concept-level bottleneck identified across the cohort.
@immutable
class ConceptBottleneckItem {
  const ConceptBottleneckItem({
    required this.conceptId,
    required this.title,
    required this.courseId,
    required this.courseCode,
    required this.averageMasteryPercent,
    required this.band,
    required this.studentsBelowProficient,
    required this.totalAssessedStudents,
    this.isAssessed = true,
    this.unassessedStudentCount = 0,
    this.prerequisiteRelatedGapCount = 0,
    this.averageImprovementDelta,
  });

  final String conceptId;
  final String title;
  final String courseId;
  final String courseCode;
  final double averageMasteryPercent;
  final MasteryBand band;
  final int studentsBelowProficient;
  final int totalAssessedStudents;
  final bool isAssessed;
  final int unassessedStudentCount;
  final int prerequisiteRelatedGapCount;
  final double? averageImprovementDelta;
}

/// Reassessment and improvement summary returned by
/// `teacherDashboard.getCourseImprovementAnalytics(courseId)`.
@immutable
class TeacherImprovementAnalytics {
  const TeacherImprovementAnalytics({
    required this.courseId,
    required this.courseCode,
    required this.totalReassessmentSessions,
    required this.completedReassessments,
    required this.measuredConceptCount,
    required this.improvedCount,
    required this.unchangedCount,
    required this.declinedCount,
    required this.insufficientEvidenceCount,
    this.averageImprovementDelta,
    this.lastEvaluatedAt,
  });

  final String courseId;
  final String courseCode;
  final int totalReassessmentSessions;
  final int completedReassessments;
  final int measuredConceptCount;
  final int improvedCount;
  final int unchangedCount;
  final int declinedCount;
  final int insufficientEvidenceCount;
  final double? averageImprovementDelta;
  final DateTime? lastEvaluatedAt;
}

/// Anonymized recovery progress summary returned by
/// `teacherDashboard.getCourseRecoveryAnalytics(courseId)`.
@immutable
class TeacherRecoveryAnalytics {
  const TeacherRecoveryAnalytics({
    required this.courseId,
    required this.courseCode,
    required this.enrolledStudentCount,
    required this.studentsWithActivePlanCount,
    required this.totalActivePlans,
    required this.totalCompletedActivities,
    required this.totalActivities,
    required this.commonRecoveryConcepts,
    this.lastUpdatedAt,
  });

  final String courseId;
  final String courseCode;
  final int enrolledStudentCount;
  final int studentsWithActivePlanCount;
  final int totalActivePlans;
  final int totalCompletedActivities;
  final int totalActivities;
  final List<String> commonRecoveryConcepts;
  final DateTime? lastUpdatedAt;

  double get completionPercent => totalActivities == 0
      ? 0
      : (totalCompletedActivities / totalActivities) * 100;
}

/// Course assessment breakdown returned by
/// `teacherDashboard.getCourseAssessmentAnalytics(courseId)`.
@immutable
class TeacherAssessmentAnalytics {
  const TeacherAssessmentAnalytics({
    required this.courseId,
    required this.courseCode,
    required this.totalAssessments,
    required this.publishedAssessments,
    required this.draftAssessments,
    required this.totalSubmittedAttempts,
    this.averageScorePercent,
    required this.diagnosticCount,
    required this.practiceCount,
    required this.reassessmentCount,
    this.areSubmittedAttemptsProvisional = false,
  });

  final String courseId;
  final String courseCode;
  final int totalAssessments;
  final int publishedAssessments;
  final int draftAssessments;
  final int totalSubmittedAttempts;
  final double? averageScorePercent;
  final int diagnosticCount;
  final int practiceCount;
  final int reassessmentCount;
  final bool areSubmittedAttemptsProvisional;
}

/// Single recent course activity item from
/// `teacherDashboard.getRecentCourseActivities(courseId, limit, offset)`.
@immutable
class TeacherCourseActivity {
  const TeacherCourseActivity({
    required this.id,
    required this.typeLabel,
    required this.title,
    required this.courseCode,
    required this.occurredAt,
    required this.outcomeSummary,
  });

  final String id;
  final String typeLabel;
  final String title;
  final String courseCode;
  final DateTime occurredAt;
  final String outcomeSummary;
}

/// Paginated response for recent teacher course activities.
@immutable
class PaginatedCourseActivities {
  const PaginatedCourseActivities({
    required this.items,
    required this.limit,
    required this.offset,
    required this.totalCount,
    required this.hasMore,
    this.isProvisional = false,
  });

  final List<TeacherCourseActivity> items;
  final int limit;
  final int offset;
  final int totalCount;
  final bool hasMore;
  final bool isProvisional;
}

/// Class analytics summary returned by `teacherDashboard` analytics endpoints.
@immutable
class TeacherClassAnalyticsSummary {
  const TeacherClassAnalyticsSummary({
    required this.metrics,
    required this.trends,
    required this.conceptBottlenecks,
    this.improvementAnalytics,
    this.recoveryAnalytics,
    this.assessmentAnalytics,
    this.recentActivities,
  });

  final TeacherCohortMetrics metrics;
  final List<CohortTrendPoint> trends;
  final List<ConceptBottleneckItem> conceptBottlenecks;
  final TeacherImprovementAnalytics? improvementAnalytics;
  final TeacherRecoveryAnalytics? recoveryAnalytics;
  final TeacherAssessmentAnalytics? assessmentAnalytics;
  final PaginatedCourseActivities? recentActivities;

  TeacherClassAnalyticsSummary copyWith({
    TeacherCohortMetrics? metrics,
    List<CohortTrendPoint>? trends,
    List<ConceptBottleneckItem>? conceptBottlenecks,
    TeacherImprovementAnalytics? improvementAnalytics,
    TeacherRecoveryAnalytics? recoveryAnalytics,
    TeacherAssessmentAnalytics? assessmentAnalytics,
    PaginatedCourseActivities? recentActivities,
  }) {
    return TeacherClassAnalyticsSummary(
      metrics: metrics ?? this.metrics,
      trends: trends ?? this.trends,
      conceptBottlenecks: conceptBottlenecks ?? this.conceptBottlenecks,
      improvementAnalytics: improvementAnalytics ?? this.improvementAnalytics,
      recoveryAnalytics: recoveryAnalytics ?? this.recoveryAnalytics,
      assessmentAnalytics: assessmentAnalytics ?? this.assessmentAnalytics,
      recentActivities: recentActivities ?? this.recentActivities,
    );
  }
}
