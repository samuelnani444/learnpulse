import 'package:flutter/foundation.dart';

import '../../../../core/theme/app_colors.dart';

/// Summary of an owned course managed by the teacher.
@immutable
class TeacherCourseSummary {
  const TeacherCourseSummary({
    required this.courseId,
    required this.code,
    required this.title,
    required this.termLabel,
    required this.inviteCode,
    required this.enrolledCount,
    required this.atRiskCount,
    required this.averageMasteryPercent,
    required this.completionPercent,
    required this.masteryBand,
    required this.conceptCount,
    required this.publishedAssessmentCount,
    required this.pendingDraftCount,
  });

  final String courseId;
  final String code;
  final String title;
  final String termLabel;
  final String inviteCode;
  final int enrolledCount;
  final int atRiskCount;
  final double averageMasteryPercent;
  final double completionPercent;
  final MasteryBand masteryBand;
  final int conceptCount;
  final int publishedAssessmentCount;
  final int pendingDraftCount;
}

/// Expanded course overview returned by `teacherCourse.getCourseOverview(courseId)`.
@immutable
class TeacherCourseOverview {
  const TeacherCourseOverview({
    required this.course,
    required this.description,
    required this.activeRecoveryPlanCount,
    required this.recentDocumentTitle,
    required this.topBottleneckConcept,
    required this.upcomingDeadlineTitle,
  });

  final TeacherCourseSummary course;
  final String description;
  final int activeRecoveryPlanCount;
  final String recentDocumentTitle;
  final String topBottleneckConcept;
  final String upcomingDeadlineTitle;
}
