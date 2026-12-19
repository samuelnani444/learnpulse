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
  });

  final int activeCoursesCount;
  final int totalStudentsCount;
  final int studentsRequiringAttention;
  final double cohortAverageMasteryPercent;
  final double cohortMasteryDeltaPercent;
  final double assessmentCompletionPercent;
  final MasteryBand overallBand;
  final Map<MasteryBand, int> bandDistribution;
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
  });

  final String conceptId;
  final String title;
  final String courseId;
  final String courseCode;
  final double averageMasteryPercent;
  final MasteryBand band;
  final int studentsBelowProficient;
  final int totalAssessedStudents;
}

/// Class analytics summary returned by `teacherAnalytics.getClassAnalytics()`.
@immutable
class TeacherClassAnalyticsSummary {
  const TeacherClassAnalyticsSummary({
    required this.metrics,
    required this.trends,
    required this.conceptBottlenecks,
  });

  final TeacherCohortMetrics metrics;
  final List<CohortTrendPoint> trends;
  final List<ConceptBottleneckItem> conceptBottlenecks;
}
