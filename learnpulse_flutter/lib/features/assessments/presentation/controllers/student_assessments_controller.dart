import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../domain/models/assessment_models.dart';
import '../../domain/repositories/assessments_repository.dart';

/// Lifecycle states for loading student assessments.
enum StudentAssessmentsStatus {
  initial,
  loading,
  loaded,
  empty,
  error,
}

/// Active view state within the Student Assessments flow.
enum StudentAssessmentsViewMode {
  list,
  instructions,
  taking,
  result,
}

/// Manages student assessment discovery, filters, instructions confirmation,
/// timed quiz navigation, answer recording, submission, and post-submission review.
class StudentAssessmentsController extends ChangeNotifier {
  StudentAssessmentsController({
    required this.repository,
    this.enableCountdownTimer = true,
  });

  final AssessmentsRepository repository;
  final bool enableCountdownTimer;

  StudentAssessmentsStatus _status = StudentAssessmentsStatus.initial;
  StudentAssessmentsViewMode _viewMode = StudentAssessmentsViewMode.list;

  List<StudentAssessmentSummary> _assessments = const [];
  List<AssessmentAttemptResult> _history = const [];
  List<AssessmentCourseOption> _courses = const [];
  bool _isDevelopmentFixture = true;
  String? _notice;
  String? _errorMessage;
  String? _actionError;

  // Filters
  String? _courseFilterId;
  StudentAssessmentBucket? _bucketFilter;
  String _searchQuery = '';

  // Active attempt / review state
  StudentAssessmentSummary? _selectedAssessment;
  StudentAssessmentSession? _activeSession;
  AssessmentAttemptResult? _activeResult;
  final Map<String, String> _answers = {};
  int _currentQuestionIndex = 0;
  int _remainingSeconds = 0;
  bool _isStartingAttempt = false;
  bool _isSubmitting = false;
  Timer? _countdownTimer;
  bool _isDisposed = false;

  StudentAssessmentsStatus get status => _status;
  StudentAssessmentsViewMode get viewMode => _viewMode;
  List<StudentAssessmentSummary> get assessments => _assessments;
  List<AssessmentAttemptResult> get history => _history;
  List<AssessmentCourseOption> get courses => _courses;
  bool get isDevelopmentFixture => _isDevelopmentFixture;
  String? get notice => _notice;
  String? get errorMessage => _errorMessage;
  String? get actionError => _actionError;

  String? get courseFilterId => _courseFilterId;
  StudentAssessmentBucket? get bucketFilter => _bucketFilter;
  String get searchQuery => _searchQuery;

  StudentAssessmentSummary? get selectedAssessment => _selectedAssessment;
  StudentAssessmentSession? get activeSession => _activeSession;
  AssessmentAttemptResult? get activeResult => _activeResult;
  Map<String, String> get answers => Map.unmodifiable(_answers);
  int get currentQuestionIndex => _currentQuestionIndex;
  int get remainingSeconds => _remainingSeconds;
  bool get isStartingAttempt => _isStartingAttempt;
  bool get isSubmitting => _isSubmitting;

  StudentQuestionItem? get currentQuestion {
    final session = _activeSession;
    if (session == null ||
        _currentQuestionIndex < 0 ||
        _currentQuestionIndex >= session.questions.length) {
      return null;
    }
    return session.questions[_currentQuestionIndex];
  }

  int get answeredCount {
    final session = _activeSession;
    if (session == null) return 0;
    return session.questions.where((q) {
      final ans = _answers[q.questionId];
      return ans != null && ans.trim().isNotEmpty;
    }).length;
  }

  String get formattedRemainingTime {
    final clamped = _remainingSeconds.clamp(0, 86400);
    final minutes = (clamped ~/ 60).toString().padLeft(2, '0');
    final seconds = (clamped % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  Future<void> load() async {
    if (_status == StudentAssessmentsStatus.loading) return;
    _status = StudentAssessmentsStatus.loading;
    _errorMessage = null;
    _notifySafely();

    await _reload(setInitialEmpty: true);
  }

  Future<void> _reload({bool setInitialEmpty = false}) async {
    try {
      final snapshot = await repository.getStudentAssessments(
        courseId: _courseFilterId,
        bucket: _bucketFilter,
        query: _searchQuery,
      );
      if (_isDisposed) return;

      _assessments = snapshot.assessments;
      _history = snapshot.history;
      _courses = snapshot.courses;
      _isDevelopmentFixture = snapshot.isDevelopmentFixture;
      _notice = snapshot.notice;
      _errorMessage = null;

      final noFilters =
          _courseFilterId == null &&
          _bucketFilter == null &&
          _searchQuery.trim().isEmpty;
      if (setInitialEmpty && _assessments.isEmpty && noFilters) {
        _status = StudentAssessmentsStatus.empty;
      } else {
        _status = StudentAssessmentsStatus.loaded;
      }
    } catch (error) {
      if (_isDisposed) return;
      _errorMessage = _toSafeMessage(error);
      _status = StudentAssessmentsStatus.error;
    } finally {
      _notifySafely();
    }
  }

  Future<void> setCourseFilter(String? courseId) async {
    _courseFilterId = courseId;
    await _reload();
  }

  Future<void> setBucketFilter(StudentAssessmentBucket? bucket) async {
    _bucketFilter = bucket;
    await _reload();
  }

  Future<void> setSearchQuery(String query) async {
    _searchQuery = query;
    await _reload();
  }

  Future<void> resetFilters() async {
    _courseFilterId = null;
    _bucketFilter = null;
    _searchQuery = '';
    await _reload();
  }

  void openInstructions(StudentAssessmentSummary assessment) {
    _actionError = null;
    _selectedAssessment = assessment;
    _viewMode = StudentAssessmentsViewMode.instructions;
    _notifySafely();
  }

  Future<void> startSelectedAssessment() async {
    final target = _selectedAssessment;
    if (target == null || _isStartingAttempt) return;
    if (target.bucket != StudentAssessmentBucket.available) {
      _actionError =
          'Only active assessments in the "Available" window can be started.';
      _notifySafely();
      return;
    }

    _isStartingAttempt = true;
    _actionError = null;
    _notifySafely();

    try {
      final session = await repository.startAttempt(target.assessmentId);
      if (_isDisposed) return;

      _stopTimer();
      _activeSession = session;
      _activeResult = null;
      _answers.clear();
      _currentQuestionIndex = 0;
      _remainingSeconds = session.assessment.durationMinutes * 60;
      _viewMode = StudentAssessmentsViewMode.taking;

      if (enableCountdownTimer && _remainingSeconds > 0) {
        _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
          if (_isDisposed) return;
          if (_remainingSeconds > 0) {
            _remainingSeconds -= 1;
            _notifySafely();
          } else {
            _stopTimer();
          }
        });
      }
    } catch (error) {
      if (_isDisposed) return;
      _actionError = _toSafeMessage(error);
    } finally {
      _isStartingAttempt = false;
      _notifySafely();
    }
  }

  void setAnswer(String questionId, String value) {
    _answers[questionId] = value;
    _notifySafely();
  }

  void goToQuestion(int index) {
    final session = _activeSession;
    if (session == null) return;
    if (index < 0 || index >= session.questions.length) return;
    _currentQuestionIndex = index;
    _notifySafely();
  }

  void nextQuestion() {
    goToQuestion(_currentQuestionIndex + 1);
  }

  void previousQuestion() {
    goToQuestion(_currentQuestionIndex - 1);
  }

  Future<void> submitActiveAssessment() async {
    final session = _activeSession;
    if (session == null || _isSubmitting) return;

    _isSubmitting = true;
    _actionError = null;
    _stopTimer();
    _notifySafely();

    try {
      final result = await repository.submitAttempt(
        assessmentId: session.assessment.assessmentId,
        answers: Map<String, String>.from(_answers),
      );
      if (_isDisposed) return;

      _activeResult = result;
      _activeSession = null;
      _viewMode = StudentAssessmentsViewMode.result;
      await _reload();
    } catch (error) {
      if (_isDisposed) return;
      _actionError = _toSafeMessage(error);
    } finally {
      _isSubmitting = false;
      _notifySafely();
    }
  }

  Future<void> openAttemptReview(AssessmentAttemptResult result) async {
    _actionError = null;
    try {
      final loaded = await repository.getAttemptReview(result.attemptId);
      if (_isDisposed) return;
      _activeResult = loaded;
      _activeSession = null;
      _viewMode = StudentAssessmentsViewMode.result;
      _notifySafely();
    } catch (error) {
      if (_isDisposed) return;
      _actionError = _toSafeMessage(error);
      _notifySafely();
    }
  }

  void returnToList() {
    _stopTimer();
    _selectedAssessment = null;
    _activeSession = null;
    _activeResult = null;
    _answers.clear();
    _currentQuestionIndex = 0;
    _actionError = null;
    _viewMode = StudentAssessmentsViewMode.list;
    _notifySafely();
  }

  void _stopTimer() {
    _countdownTimer?.cancel();
    _countdownTimer = null;
  }

  String _toSafeMessage(Object error) {
    if (error is UnimplementedError) {
      return error.message ??
          'Required student assessment endpoint is not yet connected.';
    }
    if (error is StateError) {
      return error.message;
    }
    return 'Unable to complete student assessment operation right now.';
  }

  void _notifySafely() {
    if (!_isDisposed) notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _stopTimer();
    super.dispose();
  }
}
