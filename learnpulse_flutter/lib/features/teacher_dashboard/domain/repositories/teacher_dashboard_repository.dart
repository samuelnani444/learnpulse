import '../models/cohort_analytics.dart';
import '../models/teacher_course_overview.dart';
import '../models/teacher_dashboard_data.dart';
import '../models/teacher_student_record.dart';

/// Repository abstraction decoupling the Teacher Dashboard UI from data
/// sources (temporary development fixtures vs. future Serverpod RPC endpoints).
abstract interface class TeacherDashboardRepository {
  /// Maps to proposed `teacherDashboard.getDashboard({courseId})`.
  Future<TeacherDashboardData> getDashboard({String? courseId});

  /// Maps to proposed `teacherCourse.getMyCourses()`.
  Future<List<TeacherCourseSummary>> getTeacherCourses();

  /// Maps to proposed `teacherCourse.getCourseOverview(courseId)`.
  Future<TeacherCourseOverview> getCourseOverview(String courseId);

  /// Maps to proposed `teacherAnalytics.getClassAnalytics({courseId})`.
  Future<TeacherClassAnalyticsSummary> getClassAnalytics({String? courseId});

  /// Maps to proposed `teacherRoster.getStudents({courseId, query, filter})`.
  Future<List<TeacherStudentSummary>> getCourseStudents({
    String? courseId,
    String? query,
    StudentRiskFilter filter = StudentRiskFilter.all,
  });

  /// Maps to proposed `teacherRoster.getStudentPerformance(studentId, courseId)`.
  Future<StudentPerformanceDetail> getStudentPerformanceDetails({
    required String studentId,
    required String courseId,
  });
}
