import 'package:flutter/foundation.dart';

/// Priority level for recommended recovery or practice actions.
enum RecommendationPriority {
  high,
  medium,
  routine,
}

/// Category of recommended learning action.
enum RecommendedActivityKind {
  practiceQuiz,
  conceptReview,
  prerequisiteRecovery,
}

/// Recommended next learning step surfaced on the student dashboard.
@immutable
class RecommendedActivityItem {
  const RecommendedActivityItem({
    required this.id,
    required this.title,
    required this.conceptName,
    required this.courseCode,
    required this.kind,
    required this.priority,
    required this.estimatedMinutes,
    required this.rationale,
    required this.actionLabel,
  });

  final String id;
  final String title;
  final String conceptName;
  final String courseCode;
  final RecommendedActivityKind kind;
  final RecommendationPriority priority;
  final int estimatedMinutes;
  final String rationale;
  final String actionLabel;
}
