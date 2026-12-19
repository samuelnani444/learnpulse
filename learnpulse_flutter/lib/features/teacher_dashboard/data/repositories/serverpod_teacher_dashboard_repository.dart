import 'package:learnpulse_client/learnpulse_client.dart';

import '../../domain/models/cohort_analytics.dart';
import '../../domain/models/teacher_course_overview.dart';
import '../../domain/models/teacher_dashboard_data.dart';
import '../../domain/models/teacher_student_record.dart';
import '../../domain/repositories/teacher_dashboard_repository.dart';

/// Production adapter skeleton for future Serverpod teacher RPC integration.
///
/// None of these endpoints exist in `learnpulse_client` yet. Once the backend
/// developer adds them to `learnpulse_server` and runs `serverpod generate`,
/// implement the RPC mappings here without modifying Teacher Dashboard UI code.
class ServerpodTeacherDashboardRepository
    implements TeacherDashboardRepository {
  ServerpodTeacherDashboardRepository(this.client);

  final Client client;

  Never _missingEndpoint(String endpointMethod) {
    throw UnimplementedError(
      'Serverpod endpoint "$endpointMethod" is not yet available in '
      'learnpulse_client. Coordinate backend schema and generation before '
      'enabling ServerpodTeacherDashboardRepository.',
    );
  }

  @override
  Future<TeacherDashboardData> getDashboard({String? courseId}) async {
    // Proposed: await client.teacherDashboard.getDashboard(courseId: courseId)
    _missingEndpoint('teacherDashboard.getDashboard(courseId?)');
  }

  @override
  Future<List<TeacherCourseSummary>> getTeacherCourses() async {
    // Proposed: await client.teacherCourse.getMyCourses()
    _missingEndpoint('teacherCourse.getMyCourses()');
  }

  @override
  Future<TeacherCourseOverview> getCourseOverview(String courseId) async {
    // Proposed: await client.teacherCourse.getCourseOverview(courseId: courseId)
    _missingEndpoint('teacherCourse.getCourseOverview(courseId)');
  }

  @override
  Future<TeacherClassAnalyticsSummary> getClassAnalytics({
    String? courseId,
  }) async {
    // Proposed: await client.teacherAnalytics.getClassAnalytics(courseId: courseId)
    _missingEndpoint('teacherAnalytics.getClassAnalytics(courseId?)');
  }

  @override
  Future<List<TeacherStudentSummary>> getCourseStudents({
    String? courseId,
    String? query,
    StudentRiskFilter filter = StudentRiskFilter.all,
  }) async {
    // Proposed: await client.teacherRoster.getStudents(...)
    _missingEndpoint('teacherRoster.getStudents(courseId?, query?, filter?)');
  }

  @override
  Future<StudentPerformanceDetail> getStudentPerformanceDetails({
    required String studentId,
    required String courseId,
  }) async {
    // Proposed: await client.teacherRoster.getStudentPerformance(studentId, courseId)
    _missingEndpoint(
      'teacherRoster.getStudentPerformance(studentId, courseId)',
    );
  }
}
