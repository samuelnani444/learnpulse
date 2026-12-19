import '../../../../core/theme/app_colors.dart';
import '../../domain/models/cohort_analytics.dart';
import '../../domain/models/teacher_course_overview.dart';
import '../../domain/models/teacher_dashboard_data.dart';
import '../../domain/models/teacher_student_record.dart';
import '../../domain/repositories/teacher_dashboard_repository.dart';
import '../fixtures/mock_teacher_dashboard_fixtures.dart';

/// Development [TeacherDashboardRepository] backed by
/// [MockTeacherDashboardFixtures].
///
/// Replace with [ServerpodTeacherDashboardRepository] once backend teacher
/// endpoints are generated into `learnpulse_client`.
class MockTeacherDashboardRepository implements TeacherDashboardRepository {
  MockTeacherDashboardRepository({
    this.simulatedDelay = Duration.zero,
  });

  final Duration simulatedDelay;

  @override
  Future<TeacherDashboardData> getDashboard({String? courseId}) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    return MockTeacherDashboardFixtures.buildDashboard(courseId: courseId);
  }

  @override
  Future<List<TeacherCourseSummary>> getTeacherCourses() async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    return MockTeacherDashboardFixtures.buildCourses();
  }

  @override
  Future<TeacherCourseOverview> getCourseOverview(String courseId) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    return MockTeacherDashboardFixtures.buildCourseOverview(courseId);
  }

  @override
  Future<TeacherClassAnalyticsSummary> getClassAnalytics({
    String? courseId,
  }) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    return MockTeacherDashboardFixtures.buildClassAnalytics(courseId: courseId);
  }

  @override
  Future<List<TeacherStudentSummary>> getCourseStudents({
    String? courseId,
    String? query,
    StudentRiskFilter filter = StudentRiskFilter.all,
  }) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }

    var students = MockTeacherDashboardFixtures.buildStudents(DateTime.now());
    if (courseId != null) {
      students = students.where((s) => s.courseId == courseId).toList();
    }

    final normalizedQuery = query?.trim().toLowerCase() ?? '';
    if (normalizedQuery.isNotEmpty) {
      students = students.where((s) {
        return s.displayName.toLowerCase().contains(normalizedQuery) ||
            s.email.toLowerCase().contains(normalizedQuery) ||
            s.courseCode.toLowerCase().contains(normalizedQuery);
      }).toList();
    }

    return switch (filter) {
      StudentRiskFilter.all => students,
      StudentRiskFilter.atRisk =>
        students.where((s) => s.needsAttention).toList(),
      StudentRiskFilter.developing =>
        students.where((s) => s.masteryBand == MasteryBand.developing).toList(),
      StudentRiskFilter.onTrack =>
        students
            .where(
              (s) =>
                  s.masteryBand == MasteryBand.proficient ||
                  s.masteryBand == MasteryBand.mastered,
            )
            .toList(),
    };
  }

  @override
  Future<StudentPerformanceDetail> getStudentPerformanceDetails({
    required String studentId,
    required String courseId,
  }) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    return MockTeacherDashboardFixtures.buildStudentDetail(
      studentId: studentId,
      courseId: courseId,
    );
  }
}
