import 'package:flutter/foundation.dart';

/// Status of an assessment from the student's perspective.
enum AssessmentScheduleStatus {
  scheduled,
  dueSoon,
  inProgress,
  completed,
}

/// Upcoming or active assessment preview shown on the student dashboard.
@immutable
class UpcomingAssessmentItem {
  const UpcomingAssessmentItem({
    required this.assessmentId,
    required this.title,
    required this.courseId,
    required this.courseCode,
    required this.courseTitle,
    required this.dueAt,
    required this.status,
    required this.questionCount,
    required this.estimatedMinutes,
  });

  final String assessmentId;
  final String title;
  final String courseId;
  final String courseCode;
  final String courseTitle;
  final DateTime dueAt;
  final AssessmentScheduleStatus status;
  final int questionCount;
  final int estimatedMinutes;
}
