import 'package:flutter/foundation.dart';

import 'assessment_preview.dart';
import 'course_summary.dart';
import 'learning_activity.dart';
import 'mastery_overview.dart';
import 'recommended_activity.dart';
import 'student_profile.dart';

/// Composite view model consumed by the Student Dashboard UI.
@immutable
class StudentDashboardData {
  const StudentDashboardData({
    required this.profile,
    required this.overview,
    required this.enrolledCourses,
    required this.upcomingAssessments,
    required this.recentActivities,
    required this.weakConcepts,
    required this.recommendations,
    required this.progressTrends,
    required this.isDevelopmentFixture,
    this.hasMoreRecentActivities = false,
    this.dataSourceNotice,
    this.partialWarnings = const [],
  });

  final StudentProfileSummary profile;
  final LearningOverviewMetrics overview;
  final List<EnrolledCourseSummary> enrolledCourses;
  final List<UpcomingAssessmentItem> upcomingAssessments;
  final List<LearningActivityItem> recentActivities;
  final List<WeakConceptItem> weakConcepts;
  final List<RecommendedActivityItem> recommendations;
  final List<ProgressTrendPoint> progressTrends;
  final bool isDevelopmentFixture;
  final bool hasMoreRecentActivities;
  final String? dataSourceNotice;
  final List<String> partialWarnings;

  bool get isCompletelyEmpty =>
      enrolledCourses.isEmpty &&
      upcomingAssessments.isEmpty &&
      recentActivities.isEmpty &&
      weakConcepts.isEmpty &&
      recommendations.isEmpty;

  StudentDashboardData copyWith({
    StudentProfileSummary? profile,
    LearningOverviewMetrics? overview,
    List<EnrolledCourseSummary>? enrolledCourses,
    List<UpcomingAssessmentItem>? upcomingAssessments,
    List<LearningActivityItem>? recentActivities,
    List<WeakConceptItem>? weakConcepts,
    List<RecommendedActivityItem>? recommendations,
    List<ProgressTrendPoint>? progressTrends,
    bool? isDevelopmentFixture,
    bool? hasMoreRecentActivities,
    String? dataSourceNotice,
    List<String>? partialWarnings,
  }) {
    return StudentDashboardData(
      profile: profile ?? this.profile,
      overview: overview ?? this.overview,
      enrolledCourses: enrolledCourses ?? this.enrolledCourses,
      upcomingAssessments: upcomingAssessments ?? this.upcomingAssessments,
      recentActivities: recentActivities ?? this.recentActivities,
      weakConcepts: weakConcepts ?? this.weakConcepts,
      recommendations: recommendations ?? this.recommendations,
      progressTrends: progressTrends ?? this.progressTrends,
      isDevelopmentFixture: isDevelopmentFixture ?? this.isDevelopmentFixture,
      hasMoreRecentActivities:
          hasMoreRecentActivities ?? this.hasMoreRecentActivities,
      dataSourceNotice: dataSourceNotice ?? this.dataSourceNotice,
      partialWarnings: partialWarnings ?? this.partialWarnings,
    );
  }
}
