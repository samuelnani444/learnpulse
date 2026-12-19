import '../../domain/models/course_summary.dart';
import '../../domain/models/mastery_overview.dart';
import '../../domain/models/student_dashboard_data.dart';
import '../../domain/models/student_profile.dart';
import '../../domain/repositories/student_dashboard_repository.dart';
import '../fixtures/mock_student_dashboard_fixtures.dart';

/// Development [StudentDashboardRepository] backed by
/// [MockStudentDashboardFixtures].
///
/// Replace this implementation with [ServerpodStudentDashboardRepository] once
/// backend domain endpoints are generated into `learnpulse_client`.
class MockStudentDashboardRepository implements StudentDashboardRepository {
  MockStudentDashboardRepository({
    this.simulatedDelay = Duration.zero,
  });

  final Duration simulatedDelay;

  @override
  Future<StudentDashboardData> getDashboard() async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    return MockStudentDashboardFixtures.buildDashboard();
  }

  @override
  Future<StudentProfileSummary> getMyProfile() async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    return MockStudentDashboardFixtures.buildProfile();
  }

  @override
  Future<List<EnrolledCourseSummary>> getMyCourses() async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    return MockStudentDashboardFixtures.buildCourses();
  }

  @override
  Future<CourseDetailSummary> getCourseDetails(String courseId) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    return MockStudentDashboardFixtures.buildCourseDetail(courseId);
  }

  @override
  Future<LearningOverviewMetrics> getMyMastery() async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    return MockStudentDashboardFixtures.buildOverview();
  }

  @override
  Future<List<ProgressTrendPoint>> getProgressTrends() async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    return MockStudentDashboardFixtures.buildProgressTrends(DateTime.now());
  }

  @override
  Future<List<WeakConceptItem>> getWeakConcepts() async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    return MockStudentDashboardFixtures.buildWeakConcepts();
  }
}
