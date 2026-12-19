import '../models/course_summary.dart';
import '../models/mastery_overview.dart';
import '../models/student_dashboard_data.dart';
import '../models/student_profile.dart';

/// Repository abstraction decoupling the Student Dashboard UI from data
/// sources (temporary development fixtures vs. future Serverpod RPC endpoints).
abstract interface class StudentDashboardRepository {
  /// Maps to proposed `studentDashboard.getDashboard()`.
  Future<StudentDashboardData> getDashboard();

  /// Maps to proposed `studentProfile.getMyProfile()`.
  Future<StudentProfileSummary> getMyProfile();

  /// Maps to proposed `course.getMyCourses()`.
  Future<List<EnrolledCourseSummary>> getMyCourses();

  /// Maps to proposed `course.getCourseDetails(courseId)`.
  Future<CourseDetailSummary> getCourseDetails(String courseId);

  /// Maps to proposed `learningProgress.getMyMastery()`.
  Future<LearningOverviewMetrics> getMyMastery();

  /// Maps to proposed `learningProgress.getProgressTrends()`.
  Future<List<ProgressTrendPoint>> getProgressTrends();

  /// Maps to proposed `learningProgress.getWeakConcepts()`.
  Future<List<WeakConceptItem>> getWeakConcepts();
}
