import '../../domain/models/assessment_models.dart';
import '../../domain/repositories/assessments_repository.dart';
import '../fixtures/mock_assessments_fixtures.dart';

/// Stateful in-memory [AssessmentsRepository] backed by [MockAssessmentsFixtures].
///
/// Simulates assessment authoring, draft/publish workflows, student attempt
/// sessions (without leaking answer keys prior to submission), and local grading.
class MockAssessmentsRepository implements AssessmentsRepository {
  MockAssessmentsRepository({
    this.simulatedLatency = const Duration(milliseconds: 20),
  }) : _courses = MockAssessmentsFixtures.buildCourseOptions(),
       _assessments = MockAssessmentsFixtures.buildInitialAssessments(),
       _history = MockAssessmentsFixtures.buildInitialHistory();

  final Duration simulatedLatency;
  final List<AssessmentCourseOption> _courses;
  final List<AssessmentDefinition> _assessments;
  final List<AssessmentAttemptResult> _history;
  int _counter = 1;

  Future<void> _delay() async {
    if (simulatedLatency > Duration.zero) {
      await Future<void>.delayed(simulatedLatency);
    }
  }

  @override
  Future<TeacherAssessmentsSnapshot> getTeacherAssessments({
    String? courseId,
    AssessmentStatus? status,
    String? query,
  }) async {
    await _delay();
    final all = List<AssessmentDefinition>.unmodifiable(_assessments);
    var filtered = List<AssessmentDefinition>.from(_assessments);

    if (courseId != null) {
      filtered = filtered.where((a) => a.courseId == courseId).toList();
    }
    if (status != null) {
      filtered = filtered.where((a) => a.status == status).toList();
    }
    final normalized = query?.trim().toLowerCase() ?? '';
    if (normalized.isNotEmpty) {
      filtered = filtered.where((a) {
        return a.title.toLowerCase().contains(normalized) ||
            a.description.toLowerCase().contains(normalized) ||
            a.courseCode.toLowerCase().contains(normalized) ||
            a.courseTitle.toLowerCase().contains(normalized);
      }).toList();
    }

    return TeacherAssessmentsSnapshot(
      assessments: filtered,
      courses: _courses,
      metrics: TeacherAssessmentsMetrics.fromAssessments(all),
      isDevelopmentFixture: true,
      notice:
          'Development Assessment Fixtures — Drafts, publishing, and submissions '
          'are stored locally in memory until Serverpod assessment endpoints are connected.',
    );
  }

  @override
  Future<AssessmentDefinition> saveAssessment(
    AssessmentDefinition assessment,
  ) async {
    await _delay();
    final existingIdx = _assessments.indexWhere(
      (a) => a.assessmentId == assessment.assessmentId,
    );
    final persisted = assessment.copyWith(
      assessmentId: assessment.assessmentId.isEmpty
          ? 'asm-local-${_counter++}'
          : assessment.assessmentId,
      isDevelopmentFixture: true,
      updatedAt: DateTime.now(),
    );

    if (existingIdx >= 0) {
      _assessments[existingIdx] = persisted;
    } else {
      _assessments.insert(0, persisted);
    }
    return persisted;
  }

  @override
  Future<AssessmentDefinition> setPublishState({
    required String assessmentId,
    required bool publish,
  }) async {
    await _delay();
    final idx = _assessments.indexWhere((a) => a.assessmentId == assessmentId);
    if (idx < 0) {
      throw StateError('Assessment not found: $assessmentId');
    }
    final current = _assessments[idx];
    if (publish && current.questions.isEmpty) {
      throw StateError(
        'Add at least one question before publishing "${current.title}".',
      );
    }
    final updated = current.copyWith(
      status: publish ? AssessmentStatus.published : AssessmentStatus.draft,
      updatedAt: DateTime.now(),
    );
    _assessments[idx] = updated;
    return updated;
  }

  @override
  Future<void> deleteAssessment(String assessmentId) async {
    await _delay();
    _assessments.removeWhere((a) => a.assessmentId == assessmentId);
  }

  @override
  Future<StudentAssessmentsSnapshot> getStudentAssessments({
    String? courseId,
    StudentAssessmentBucket? bucket,
    String? query,
  }) async {
    await _delay();
    final now = DateTime.now();
    final normalized = query?.trim().toLowerCase() ?? '';

    final visible = _assessments.where(
      (a) => a.status != AssessmentStatus.draft,
    );
    var mapped = visible
        .map((doc) => _toStudentSummary(doc, now))
        .where((item) {
          if (courseId != null && item.courseId != courseId) return false;
          if (bucket != null && item.bucket != bucket) return false;
          if (normalized.isNotEmpty) {
            final matchTitle = item.title.toLowerCase().contains(normalized);
            final matchCourse = item.courseCode.toLowerCase().contains(
              normalized,
            );
            final matchCourseTitle = item.courseTitle.toLowerCase().contains(
              normalized,
            );
            if (!matchTitle && !matchCourse && !matchCourseTitle) {
              return false;
            }
          }
          return true;
        })
        .toList(growable: false);

    return StudentAssessmentsSnapshot(
      assessments: mapped,
      history: List<AssessmentAttemptResult>.unmodifiable(_history),
      courses: _courses,
      isDevelopmentFixture: true,
      notice:
          'Simulated Student Assessments — Quiz sessions and grading run in local '
          'development memory. Production grading remains strictly server-authoritative.',
    );
  }

  StudentAssessmentSummary _toStudentSummary(
    AssessmentDefinition doc,
    DateTime now,
  ) {
    final attempt = _history
        .where((h) => h.assessmentId == doc.assessmentId)
        .firstOrNull;

    final StudentAssessmentBucket bucket;
    if (attempt != null || doc.status == AssessmentStatus.completed) {
      bucket = StudentAssessmentBucket.completed;
    } else if (doc.startDate.isAfter(now)) {
      bucket = StudentAssessmentBucket.upcoming;
    } else if (doc.dueDate.isBefore(now)) {
      bucket = StudentAssessmentBucket.expired;
    } else {
      bucket = StudentAssessmentBucket.available;
    }

    return StudentAssessmentSummary(
      assessmentId: doc.assessmentId,
      title: doc.title,
      description: doc.description,
      instructions: doc.instructions,
      courseId: doc.courseId,
      courseCode: doc.courseCode,
      courseTitle: doc.courseTitle,
      subject: doc.subject,
      durationMinutes: doc.durationMinutes,
      totalMarks: doc.totalMarks,
      questionCount: doc.questions.length,
      startDate: doc.startDate,
      dueDate: doc.dueDate,
      bucket: bucket,
      isDevelopmentFixture: doc.isDevelopmentFixture,
      latestAttempt: attempt,
    );
  }

  @override
  Future<StudentAssessmentSession> startAttempt(String assessmentId) async {
    await _delay();
    final doc = _assessments.firstWhere(
      (a) => a.assessmentId == assessmentId,
      orElse: () => throw StateError('Assessment not found: $assessmentId'),
    );
    if (doc.status == AssessmentStatus.draft) {
      throw StateError('Draft assessments cannot be taken by students.');
    }

    final summary = _toStudentSummary(doc, DateTime.now());
    final safeQuestions = [
      for (final q in doc.questions)
        StudentQuestionItem(
          questionId: q.questionId,
          type: q.type,
          prompt: q.prompt,
          options: List<String>.unmodifiable(q.options),
          marks: q.marks,
        ),
    ];

    return StudentAssessmentSession(
      assessment: summary,
      questions: safeQuestions,
      startedAt: DateTime.now(),
    );
  }

  @override
  Future<AssessmentAttemptResult> submitAttempt({
    required String assessmentId,
    required Map<String, String> answers,
  }) async {
    await _delay();
    final idx = _assessments.indexWhere((a) => a.assessmentId == assessmentId);
    if (idx < 0) {
      throw StateError('Assessment not found: $assessmentId');
    }
    final doc = _assessments[idx];

    var earnedTotal = 0;
    final feedback = <QuestionFeedbackItem>[];

    for (final q in doc.questions) {
      final rawSubmitted = (answers[q.questionId] ?? '').trim();
      final bool isCorrect;
      final String submittedDisplay;

      if (q.type == QuestionType.shortAnswer) {
        final normalizedSub = rawSubmitted.toLowerCase().replaceAll(' ', '');
        final normalizedKey = q.correctAnswer.trim().toLowerCase().replaceAll(
          ' ',
          '',
        );
        isCorrect = normalizedSub.isNotEmpty && normalizedSub == normalizedKey;
        submittedDisplay = rawSubmitted.isEmpty
            ? 'No answer submitted'
            : rawSubmitted;
      } else {
        isCorrect = rawSubmitted == q.correctAnswer;
        final optIdx = int.tryParse(rawSubmitted);
        submittedDisplay =
            (optIdx != null && optIdx >= 0 && optIdx < q.options.length)
            ? q.options[optIdx]
            : 'No option selected';
      }

      final earned = isCorrect ? q.marks : 0;
      earnedTotal += earned;

      feedback.add(
        QuestionFeedbackItem(
          questionId: q.questionId,
          type: q.type,
          prompt: q.prompt,
          marksEarned: earned,
          maxMarks: q.marks,
          submittedAnswerDisplay: submittedDisplay,
          correctAnswerDisplay: q.correctAnswerDisplay,
          isCorrect: isCorrect,
          explanation: q.explanation,
        ),
      );
    }

    final result = AssessmentAttemptResult(
      attemptId: 'att-local-${_counter++}',
      assessmentId: doc.assessmentId,
      assessmentTitle: doc.title,
      courseCode: doc.courseCode,
      courseTitle: doc.courseTitle,
      submittedAt: DateTime.now(),
      scoreEarned: earnedTotal,
      totalMarks: doc.totalMarks,
      isSimulatedGrading: true,
      feedback: feedback,
    );

    _history.removeWhere((item) => item.assessmentId == doc.assessmentId);
    _history.insert(0, result);
    _assessments[idx] = doc.copyWith(submissionCount: doc.submissionCount + 1);
    return result;
  }

  @override
  Future<AssessmentAttemptResult> getAttemptReview(String attemptId) async {
    await _delay();
    return _history.firstWhere(
      (item) => item.attemptId == attemptId,
      orElse: () => throw StateError('Attempt review not found: $attemptId'),
    );
  }
}
