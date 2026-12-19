import '../models/assessment_models.dart';

/// Snapshot returned for teacher assessment management screens.
class TeacherAssessmentsSnapshot {
  const TeacherAssessmentsSnapshot({
    required this.assessments,
    required this.courses,
    required this.metrics,
    required this.isDevelopmentFixture,
    this.notice,
  });

  final List<AssessmentDefinition> assessments;
  final List<AssessmentCourseOption> courses;
  final TeacherAssessmentsMetrics metrics;
  final bool isDevelopmentFixture;
  final String? notice;
}

/// Snapshot returned for student assessment discovery and attempt history.
class StudentAssessmentsSnapshot {
  const StudentAssessmentsSnapshot({
    required this.assessments,
    required this.history,
    required this.courses,
    required this.isDevelopmentFixture,
    this.notice,
  });

  final List<StudentAssessmentSummary> assessments;
  final List<AssessmentAttemptResult> history;
  final List<AssessmentCourseOption> courses;
  final bool isDevelopmentFixture;
  final String? notice;
}

/// Repository abstraction decoupling assessment screens from data sources
/// (in-memory development fixtures vs. future Serverpod endpoints).
abstract interface class AssessmentsRepository {
  /// Maps to proposed `assessment.listTeacherAssessments({courseId, status, query})`.
  Future<TeacherAssessmentsSnapshot> getTeacherAssessments({
    String? courseId,
    AssessmentStatus? status,
    String? query,
  });

  /// Maps to proposed `assessment.saveAssessment(AssessmentDefinitionDto)`.
  Future<AssessmentDefinition> saveAssessment(AssessmentDefinition assessment);

  /// Maps to proposed `assessment.setPublishState(assessmentId, published)`.
  Future<AssessmentDefinition> setPublishState({
    required String assessmentId,
    required bool publish,
  });

  /// Maps to proposed `assessment.deleteAssessment(assessmentId)`.
  Future<void> deleteAssessment(String assessmentId);

  /// Maps to proposed `studentAssessment.listStudentAssessments({courseId, bucket, query})`.
  Future<StudentAssessmentsSnapshot> getStudentAssessments({
    String? courseId,
    StudentAssessmentBucket? bucket,
    String? query,
  });

  /// Maps to proposed `studentAssessment.startAttempt(assessmentId)`.
  ///
  /// Implementations must omit answer keys and explanations from returned items.
  Future<StudentAssessmentSession> startAttempt(String assessmentId);

  /// Maps to proposed `studentAssessment.submitAttempt(assessmentId, answers)`.
  Future<AssessmentAttemptResult> submitAttempt({
    required String assessmentId,
    required Map<String, String> answers,
  });

  /// Maps to proposed `studentAssessment.getAttemptReview(attemptId)`.
  Future<AssessmentAttemptResult> getAttemptReview(String attemptId);
}
