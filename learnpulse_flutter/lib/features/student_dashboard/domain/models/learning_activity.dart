import 'package:flutter/foundation.dart';

/// Category of student learning activity displayed in the timeline.
enum LearningActivityType {
  assessmentCompleted,
  lessonReviewed,
  masteryImproved,
  recoveryTaskCompleted,
}

/// Single recent learning or progress event for the student activity feed.
@immutable
class LearningActivityItem {
  const LearningActivityItem({
    required this.id,
    required this.type,
    required this.title,
    required this.courseCode,
    required this.occurredAt,
    required this.outcomeSummary,
  });

  final String id;
  final LearningActivityType type;
  final String title;
  final String courseCode;
  final DateTime occurredAt;
  final String outcomeSummary;
}

/// Paginated slice of student learning activities returned by
/// `studentDashboard.getRecentActivities(limit, offset)`.
@immutable
class PaginatedLearningActivities {
  const PaginatedLearningActivities({
    required this.items,
    required this.limit,
    required this.offset,
    required this.totalCount,
    required this.hasMore,
  });

  final List<LearningActivityItem> items;
  final int limit;
  final int offset;
  final int totalCount;
  final bool hasMore;
}
