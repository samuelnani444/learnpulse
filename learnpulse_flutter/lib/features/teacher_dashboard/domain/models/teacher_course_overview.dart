import 'package:flutter/foundation.dart';

import '../../../../core/theme/app_colors.dart';
import 'cohort_analytics.dart';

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
    this.isPublished = true,
    this.subjectCount = 0,
    this.description = '',
    this.assessedStudentCount = 0,
    this.unassessedStudentCount = 0,
    this.averageImprovementDelta,
    this.atRiskRepresentsActiveGaps = false,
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
  final bool isPublished;
  final int subjectCount;
  final String description;
  final int assessedStudentCount;
  final int unassessedStudentCount;
  final double? averageImprovementDelta;
  final bool atRiskRepresentsActiveGaps;
}

/// Expanded course overview returned by `teacherDashboard.getCourseAnalytics(courseId)`.
@immutable
class TeacherCourseOverview {
  const TeacherCourseOverview({
    required this.course,
    required this.description,
    required this.activeRecoveryPlanCount,
    required this.recentDocumentTitle,
    required this.topBottleneckConcept,
    required this.upcomingDeadlineTitle,
    this.averageAssessmentScorePercent,
    this.recoveryCompletionPercent = 0,
    this.completedReassessments = 0,
    this.averageImprovementDelta,
    this.recoveryAnalytics,
    this.assessmentAnalytics,
    this.improvementAnalytics,
  });

  final TeacherCourseSummary course;
  final String description;
  final int activeRecoveryPlanCount;
  final String recentDocumentTitle;
  final String topBottleneckConcept;
  final String upcomingDeadlineTitle;
  final double? averageAssessmentScorePercent;
  final double recoveryCompletionPercent;
  final int completedReassessments;
  final double? averageImprovementDelta;
  final TeacherRecoveryAnalytics? recoveryAnalytics;
  final TeacherAssessmentAnalytics? assessmentAnalytics;
  final TeacherImprovementAnalytics? improvementAnalytics;
}
