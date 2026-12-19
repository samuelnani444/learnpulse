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
    this.currentStudentPage = 1,
    this.totalStudentCount,
    this.hasMoreStudents = false,
  });

  final TeacherProfileSummary profile;
  final List<TeacherCourseSummary> courses;
  final TeacherClassAnalyticsSummary analytics;
  final List<TeacherStudentSummary> students;
  final bool isDevelopmentFixture;
  final String? selectedCourseId;
  final String? dataSourceNotice;
  final List<String> partialWarnings;
  final int currentStudentPage;
  final int? totalStudentCount;
  final bool hasMoreStudents;

  bool get isCompletelyEmpty =>
      courses.isEmpty &&
      students.isEmpty &&
      analytics.conceptBottlenecks.isEmpty;

  TeacherDashboardData copyWith({
    TeacherProfileSummary? profile,
    List<TeacherCourseSummary>? courses,
    TeacherClassAnalyticsSummary? analytics,
    List<TeacherStudentSummary>? students,
    bool? isDevelopmentFixture,
    String? selectedCourseId,
    String? dataSourceNotice,
    List<String>? partialWarnings,
    int? currentStudentPage,
    int? totalStudentCount,
    bool? hasMoreStudents,
  }) {
    return TeacherDashboardData(
      profile: profile ?? this.profile,
      courses: courses ?? this.courses,
      analytics: analytics ?? this.analytics,
      students: students ?? this.students,
      isDevelopmentFixture: isDevelopmentFixture ?? this.isDevelopmentFixture,
      selectedCourseId: selectedCourseId ?? this.selectedCourseId,
      dataSourceNotice: dataSourceNotice ?? this.dataSourceNotice,
      partialWarnings: partialWarnings ?? this.partialWarnings,
      currentStudentPage: currentStudentPage ?? this.currentStudentPage,
      totalStudentCount: totalStudentCount ?? this.totalStudentCount,
      hasMoreStudents: hasMoreStudents ?? this.hasMoreStudents,
    );
  }
}
