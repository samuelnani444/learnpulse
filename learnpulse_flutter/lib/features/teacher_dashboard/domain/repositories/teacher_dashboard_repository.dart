import '../models/cohort_analytics.dart';
import '../models/teacher_course_overview.dart';
import '../models/teacher_dashboard_data.dart';
import '../models/teacher_student_record.dart';

/// Repository abstraction decoupling the Teacher Dashboard UI from data
/// sources (production Serverpod `teacherDashboard` RPCs vs. offline demo fixtures).
abstract interface class TeacherDashboardRepository {
  /// Loads the composite Teacher Dashboard view, optionally scoped to [courseId].
  Future<TeacherDashboardData> getDashboard({String? courseId});

  /// Maps to `teacherDashboard.getDashboardSummary()`.
  Future<TeacherClassAnalyticsSummary> getDashboardSummary();

  /// Maps to `teacherDashboard.getMyCoursesOverview()`.
  Future<List<TeacherCourseSummary>> getTeacherCourses();

  /// Maps to `teacherDashboard.getCourseAnalytics(courseId)` and supporting
  /// course-level analytics endpoints for the course overview modal.
  Future<TeacherCourseOverview> getCourseOverview(String courseId);

  /// Maps to `teacherDashboard.getCourseAnalytics(courseId)`.
  Future<TeacherCourseSummary> getCourseAnalytics(String courseId);

  /// Maps to `teacherDashboard.getCourseConceptAnalytics(courseId)`.
  Future<List<ConceptBottleneckItem>> getCourseConceptAnalytics(
    String courseId,
  );

  /// Maps to course analytics / cohort analytics aggregation.
  Future<TeacherClassAnalyticsSummary> getClassAnalytics({String? courseId});

  /// Maps to `teacherDashboard.getCourseStudentProgress(courseId, page, pageSize)`.
  Future<PaginatedTeacherStudents> getCourseStudentProgress(
    String courseId, {
    int page = 1,
    int pageSize = 20,
  });

  /// Filters loaded or fetched students by course scope, search query, and risk filter.
  Future<List<TeacherStudentSummary>> getCourseStudents({
    String? courseId,
    String? query,
    StudentRiskFilter filter = StudentRiskFilter.all,
  });

  /// Maps to `teacherDashboard.getStudentCourseProgress(courseId, studentEnrollmentId)`.
  Future<StudentPerformanceDetail> getStudentPerformanceDetails({
    required String studentId,
    required String courseId,
  });

  /// Maps to `teacherDashboard.getCourseImprovementAnalytics(courseId)`.
  Future<TeacherImprovementAnalytics> getCourseImprovementAnalytics(
    String courseId,
  );

  /// Maps to `teacherDashboard.getCourseRecoveryAnalytics(courseId)`.
  Future<TeacherRecoveryAnalytics> getCourseRecoveryAnalytics(
    String courseId,
  );

  /// Maps to `teacherDashboard.getCourseAssessmentAnalytics(courseId)`.
  Future<TeacherAssessmentAnalytics> getCourseAssessmentAnalytics(
    String courseId,
  );

  /// Maps to `teacherDashboard.getRecentCourseActivities(courseId, limit, offset)`.
  Future<PaginatedCourseActivities> getRecentCourseActivities(
    String courseId, {
    int limit = 10,
    int offset = 0,
  });
}
