import 'package:flutter/foundation.dart';

import '../../../../core/theme/app_colors.dart';

/// Enrolled course summary returned by `course.getMyCourses()`.
@immutable
class EnrolledCourseSummary {
  const EnrolledCourseSummary({
    required this.courseId,
    required this.code,
    required this.title,
    required this.instructorName,
    required this.completionPercent,
    required this.averageMasteryPercent,
    required this.masteryBand,
    required this.totalConcepts,
    required this.masteredConcepts,
    required this.upcomingAssessmentCount,
  });

  final String courseId;
  final String code;
  final String title;
  final String instructorName;
  final double completionPercent;
  final double averageMasteryPercent;
  final MasteryBand masteryBand;
  final int totalConcepts;
  final int masteredConcepts;
  final int upcomingAssessmentCount;
}

/// Detailed course view returned by `course.getCourseDetails(courseId)`.
@immutable
class CourseDetailSummary {
  const CourseDetailSummary({
    required this.course,
    required this.description,
    required this.conceptHighlights,
    required this.recentMilestone,
    required this.activeRecoveryTaskCount,
  });

  final EnrolledCourseSummary course;
  final String description;
  final List<String> conceptHighlights;
  final String recentMilestone;
  final int activeRecoveryTaskCount;
}
