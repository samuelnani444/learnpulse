import '../models/assessment_preview.dart';
import '../models/course_summary.dart';
import '../models/learning_activity.dart';
import '../models/mastery_overview.dart';
import '../models/student_dashboard_data.dart';
import '../models/student_profile.dart';

/// Repository abstraction decoupling the Student Dashboard UI from data
/// sources (temporary development fixtures vs. Serverpod RPC endpoints).
abstract interface class StudentDashboardRepository {
  /// Maps to `studentDashboard.getDashboard()`.
  Future<StudentDashboardData> getDashboard();

  /// Maps to `studentDashboard.getRecentActivities(limit, offset)`.
  Future<PaginatedLearningActivities> getRecentActivities({
    int limit = 10,
    int offset = 0,
  });

  /// Maps to `studentDashboard.getUpcomingAssessments()`.
  Future<List<UpcomingAssessmentItem>> getUpcomingAssessments();

  /// Maps to `studentDashboard.getLearningSummary()`.
  Future<LearningOverviewMetrics> getLearningSummary();

  /// Maps to `studentProfile.getMyProfile()`.
  Future<StudentProfileSummary> getMyProfile();

  /// Maps to `course.getMyCourses()`.
  Future<List<EnrolledCourseSummary>> getMyCourses();

  /// Maps to `course.getCourseDetails(courseId)`.
  Future<CourseDetailSummary> getCourseDetails(String courseId);

  /// Maps to `learningProgress.getMyMastery()`.
  Future<LearningOverviewMetrics> getMyMastery();

  /// Maps to `learningProgress.getProgressTrends()`.
  Future<List<ProgressTrendPoint>> getProgressTrends();

  /// Maps to `learningProgress.getWeakConcepts()`.
  Future<List<WeakConceptItem>> getWeakConcepts();
}
