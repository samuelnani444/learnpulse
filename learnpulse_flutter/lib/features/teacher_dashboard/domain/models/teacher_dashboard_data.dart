import 'package:flutter/foundation.dart';

import 'cohort_analytics.dart';
import 'teacher_course_overview.dart';
import 'teacher_profile.dart';
import 'teacher_student_record.dart';

/// Composite view model consumed by the Teacher Dashboard UI.
@immutable
class TeacherDashboardData {
  const TeacherDashboardData({
    required this.profile,
    required this.courses,
    required this.analytics,
    required this.students,
    required this.isDevelopmentFixture,
    this.selectedCourseId,
    this.dataSourceNotice,
    this.partialWarnings = const [],
  });

  final TeacherProfileSummary profile;
  final List<TeacherCourseSummary> courses;
  final TeacherClassAnalyticsSummary analytics;
  final List<TeacherStudentSummary> students;
  final bool isDevelopmentFixture;
  final String? selectedCourseId;
  final String? dataSourceNotice;
  final List<String> partialWarnings;

  bool get isCompletelyEmpty =>
      courses.isEmpty &&
      students.isEmpty &&
      analytics.conceptBottlenecks.isEmpty;
}
