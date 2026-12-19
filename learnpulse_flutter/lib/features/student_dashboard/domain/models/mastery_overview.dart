import 'package:flutter/foundation.dart';

import '../../../../core/theme/app_colors.dart';

/// Aggregated learning overview metrics across the student's courses.
@immutable
class LearningOverviewMetrics {
  const LearningOverviewMetrics({
    required this.enrolledCoursesCount,
    required this.overallProgressPercent,
    required this.averageMasteryPercent,
    required this.overallBand,
    required this.masteryDeltaPercent,
    required this.bandDistribution,
  });

  final int enrolledCoursesCount;
  final double overallProgressPercent;
  final double averageMasteryPercent;
  final MasteryBand overallBand;
  final double masteryDeltaPercent;
  final Map<MasteryBand, int> bandDistribution;

  int get totalTrackedConcepts =>
      bandDistribution.values.fold<int>(0, (sum, count) => sum + count);
}

/// Single longitudinal mastery point returned by `learningProgress.getProgressTrends()`.
@immutable
class ProgressTrendPoint {
  const ProgressTrendPoint({
    required this.label,
    required this.recordedAt,
    required this.masteryPercent,
    required this.completionPercent,
  });

  final String label;
  final DateTime recordedAt;
  final double masteryPercent;
  final double completionPercent;
}

/// Concept-level mastery snapshot returned by `learningProgress.getWeakConcepts()`.
@immutable
class WeakConceptItem {
  const WeakConceptItem({
    required this.conceptId,
    required this.title,
    required this.courseId,
    required this.courseCode,
    required this.masteryPercent,
    required this.confidencePercent,
    required this.band,
    required this.suggestedAction,
    required this.targetRouteHint,
  });

  final String conceptId;
  final String title;
  final String courseId;
  final String courseCode;
  final double masteryPercent;
  final double confidencePercent;
  final MasteryBand band;
  final String suggestedAction;
  final String targetRouteHint;
}
