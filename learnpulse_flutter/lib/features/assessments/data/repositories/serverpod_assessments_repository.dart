import 'package:learnpulse_client/learnpulse_client.dart' hide AssessmentStatus;

import '../../domain/models/assessment_models.dart';
import '../../domain/repositories/assessments_repository.dart';

/// Production adapter skeleton for future Serverpod Assessment endpoints.
///
/// None of these endpoints exist in `learnpulse_client` yet. Once the backend
/// developer implements server-authoritative assessment authoring, attempt
/// lifecycle, and grading endpoints in `learnpulse_server`, map them here
/// without altering assessment UI screens.
class ServerpodAssessmentsRepository implements AssessmentsRepository {
  ServerpodAssessmentsRepository(this.client);

  final Client client;

  Never _missingEndpoint(String endpointMethod) {
    throw UnimplementedError(
      'Serverpod endpoint "$endpointMethod" is not yet available in '
      'learnpulse_client. Coordinate backend schema and client generation before '
      'enabling ServerpodAssessmentsRepository.',
    );
  }

  @override
  Future<TeacherAssessmentsSnapshot> getTeacherAssessments({
    String? courseId,
    AssessmentStatus? status,
    String? query,
  }) async {
    _missingEndpoint('assessment.listTeacherAssessments');
  }

  @override
  Future<AssessmentDefinition> saveAssessment(
    AssessmentDefinition assessment,
  ) async {
    _missingEndpoint('assessment.saveAssessment');
  }

  @override
  Future<AssessmentDefinition> setPublishState({
    required String assessmentId,
    required bool publish,
  }) async {
    _missingEndpoint('assessment.setPublishState');
  }

  @override
  Future<void> deleteAssessment(String assessmentId) async {
    _missingEndpoint('assessment.deleteAssessment');
  }

  @override
  Future<StudentAssessmentsSnapshot> getStudentAssessments({
    String? courseId,
    StudentAssessmentBucket? bucket,
    String? query,
  }) async {
    _missingEndpoint('studentAssessment.listStudentAssessments');
  }

  @override
  Future<StudentAssessmentSession> startAttempt(String assessmentId) async {
    _missingEndpoint('studentAssessment.startAttempt');
  }

  @override
  Future<AssessmentAttemptResult> submitAttempt({
    required String assessmentId,
    required Map<String, String> answers,
  }) async {
    _missingEndpoint('studentAssessment.submitAttempt');
  }

  @override
  Future<AssessmentAttemptResult> getAttemptReview(String attemptId) async {
    _missingEndpoint('studentAssessment.getAttemptReview');
  }
}
