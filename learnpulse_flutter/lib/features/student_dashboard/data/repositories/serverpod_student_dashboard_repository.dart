import 'package:learnpulse_client/learnpulse_client.dart';

import '../../domain/models/course_summary.dart';
import '../../domain/models/mastery_overview.dart';
import '../../domain/models/student_dashboard_data.dart';
import '../../domain/models/student_profile.dart';
import '../../domain/repositories/student_dashboard_repository.dart';

/// Production adapter skeleton for future Serverpod RPC integration.
///
/// The endpoints listed below do not yet exist in `learnpulse_client`. Once
/// the backend developer defines them in `learnpulse_server` and runs
/// `serverpod generate`, map the generated DTOs to domain models here without
/// modifying any Student Dashboard UI widgets.
class ServerpodStudentDashboardRepository
    implements StudentDashboardRepository {
  ServerpodStudentDashboardRepository(this.client);

  final Client client;

  Never _missingEndpoint(String endpointMethod) {
    throw UnimplementedError(
      'Serverpod endpoint "$endpointMethod" is not yet available in '
      'learnpulse_client. Coordinate backend schema and generation before '
      'enabling ServerpodStudentDashboardRepository.',
    );
  }

  @override
  Future<StudentDashboardData> getDashboard() async {
    // Proposed: await client.studentDashboard.getDashboard()
    _missingEndpoint('studentDashboard.getDashboard()');
  }

  @override
  Future<StudentProfileSummary> getMyProfile() async {
    // Proposed: await client.studentProfile.getMyProfile()
    _missingEndpoint('studentProfile.getMyProfile()');
  }

  @override
  Future<List<EnrolledCourseSummary>> getMyCourses() async {
    // Proposed: await client.course.getMyCourses()
    _missingEndpoint('course.getMyCourses()');
  }

  @override
  Future<CourseDetailSummary> getCourseDetails(String courseId) async {
    // Proposed: await client.course.getCourseDetails(courseId)
    _missingEndpoint('course.getCourseDetails(courseId)');
  }

  @override
  Future<LearningOverviewMetrics> getMyMastery() async {
    // Proposed: await client.learningProgress.getMyMastery()
    _missingEndpoint('learningProgress.getMyMastery()');
  }

  @override
  Future<List<ProgressTrendPoint>> getProgressTrends() async {
    // Proposed: await client.learningProgress.getProgressTrends()
    _missingEndpoint('learningProgress.getProgressTrends()');
  }

  @override
  Future<List<WeakConceptItem>> getWeakConcepts() async {
    // Proposed: await client.learningProgress.getWeakConcepts()
    _missingEndpoint('learningProgress.getWeakConcepts()');
  }
}
