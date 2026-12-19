import 'package:flutter/foundation.dart';

import '../../domain/models/assessment_models.dart';
import '../../domain/repositories/assessments_repository.dart';

/// Lifecycle states for Teacher Assessments management.
enum TeacherAssessmentsStatus {
  initial,
  loading,
  loaded,
  empty,
  error,
}

/// Manages teacher assessment overview KPIs, filters, assessment creation/edit
/// drafts, question builder CRUD, preview, publish/unpublish, and deletion.
class TeacherAssessmentsController extends ChangeNotifier {
  TeacherAssessmentsController({required this.repository});

  final AssessmentsRepository repository;

  TeacherAssessmentsStatus _status = TeacherAssessmentsStatus.initial;
  List<AssessmentDefinition> _assessments = const [];
  List<AssessmentCourseOption> _courses = const [];
  TeacherAssessmentsMetrics _metrics = const TeacherAssessmentsMetrics(
    totalAssessments: 0,
    publishedAssessments: 0,
    draftAssessments: 0,
    completedAssessments: 0,
  );
  bool _isDevelopmentFixture = true;
  String? _notice;
  String? _errorMessage;

  // Filters
  String? _courseFilterId;
  AssessmentStatus? _statusFilter;
  String _searchQuery = '';

  // Authoring & Preview state
  AssessmentDefinition? _editingDraft;
  AssessmentDefinition? _previewAssessment;
  bool _isSaving = false;
  bool _isDeleting = false;
  String? _editorError;
  String? _actionFeedback;
  String? _actionError;
  int _questionSequence = 1;
  bool _isDisposed = false;

  TeacherAssessmentsStatus get status => _status;
  List<AssessmentDefinition> get assessments => _assessments;
  List<AssessmentCourseOption> get courses => _courses;
  TeacherAssessmentsMetrics get metrics => _metrics;
  bool get isDevelopmentFixture => _isDevelopmentFixture;
  String? get notice => _notice;
  String? get errorMessage => _errorMessage;

  String? get courseFilterId => _courseFilterId;
  AssessmentStatus? get statusFilter => _statusFilter;
  String get searchQuery => _searchQuery;

  AssessmentDefinition? get editingDraft => _editingDraft;
  bool get isEditing => _editingDraft != null;
  AssessmentDefinition? get previewAssessment => _previewAssessment;
  bool get isSaving => _isSaving;
  bool get isDeleting => _isDeleting;
  String? get editorError => _editorError;
  String? get actionFeedback => _actionFeedback;
  String? get actionError => _actionError;

  Future<void> load() async {
    if (_status == TeacherAssessmentsStatus.loading) return;
    _status = TeacherAssessmentsStatus.loading;
    _errorMessage = null;
    _notifySafely();

    await _reload(setStatus: true);
  }

  Future<void> _reload({bool setStatus = false}) async {
    try {
      final result = await repository.getTeacherAssessments(
        courseId: _courseFilterId,
        status: _statusFilter,
        query: _searchQuery,
      );
      if (_isDisposed) return;

      _assessments = result.assessments;
      _courses = result.courses;
      _metrics = result.metrics;
      _isDevelopmentFixture = result.isDevelopmentFixture;
      _notice = result.notice;
      _errorMessage = null;

      if (setStatus || _status != TeacherAssessmentsStatus.error) {
        final noFilters =
            _courseFilterId == null &&
            _statusFilter == null &&
            _searchQuery.trim().isEmpty;
        _status = (_assessments.isEmpty && noFilters)
            ? TeacherAssessmentsStatus.empty
            : TeacherAssessmentsStatus.loaded;
      }
    } catch (error) {
      if (_isDisposed) return;
      _errorMessage = _toSafeMessage(error);
      _status = TeacherAssessmentsStatus.error;
    } finally {
      _notifySafely();
    }
  }

  Future<void> setSearchQuery(String query) async {
    _searchQuery = query;
    await _reload();
  }

  Future<void> setCourseFilter(String? courseId) async {
    _courseFilterId = courseId;
    await _reload();
  }

  Future<void> setStatusFilter(AssessmentStatus? status) async {
    _statusFilter = status;
    await _reload();
  }

  Future<void> resetFilters() async {
    _courseFilterId = null;
    _statusFilter = null;
    _searchQuery = '';
    await _reload();
  }

  void clearActionMessages() {
    _actionFeedback = null;
    _actionError = null;
    _editorError = null;
    _notifySafely();
  }

  void beginCreateAssessment() {
    final defaultCourse = _courses.firstOrNull;
    if (defaultCourse == null) {
      _actionError =
          'At least one course is required before creating an assessment.';
      _notifySafely();
      return;
    }
    final now = DateTime.now();
    _editorError = null;
    _actionError = null;
    _actionFeedback = null;
    _editingDraft = AssessmentDefinition(
      assessmentId: '',
      title: '',
      description: '',
      instructions:
          'Answer all questions carefully before submitting. Simulated grading runs in local development mode.',
      courseId: defaultCourse.courseId,
      courseCode: defaultCourse.code,
      courseTitle: defaultCourse.title,
      subject: defaultCourse.subject,
      durationMinutes: 20,
      totalMarks: 0,
      startDate: now,
      dueDate: now.add(const Duration(days: 7)),
      status: AssessmentStatus.draft,
      questions: const [],
      isDevelopmentFixture: true,
    );
    _notifySafely();
  }

  void beginEditAssessment(AssessmentDefinition assessment) {
    _editorError = null;
    _actionError = null;
    _actionFeedback = null;
    _editingDraft = assessment.copyWith(
      questions: List<AssessmentQuestion>.from(assessment.questions),
    );
    _notifySafely();
  }

  void cancelEditing() {
    _editingDraft = null;
    _editorError = null;
    _notifySafely();
  }

  void updateDraftFields({
    String? title,
    String? description,
    String? instructions,
    String? courseId,
    int? durationMinutes,
    int? totalMarks,
    DateTime? startDate,
    DateTime? dueDate,
  }) {
    final draft = _editingDraft;
    if (draft == null) return;

    var resolvedCode = draft.courseCode;
    var resolvedTitle = draft.courseTitle;
    var resolvedSubject = draft.subject;
    if (courseId != null && courseId != draft.courseId) {
      final course = _courses.where((c) => c.courseId == courseId).firstOrNull;
      if (course != null) {
        resolvedCode = course.code;
        resolvedTitle = course.title;
        resolvedSubject = course.subject;
      }
    }

    _editingDraft = draft.copyWith(
      title: title,
      description: description,
      instructions: instructions,
      courseId: courseId,
      courseCode: resolvedCode,
      courseTitle: resolvedTitle,
      subject: resolvedSubject,
      durationMinutes: durationMinutes,
      totalMarks: totalMarks,
      startDate: startDate,
      dueDate: dueDate,
    );
    _editorError = null;
    _notifySafely();
  }

  void addQuestion(AssessmentQuestion question) {
    final draft = _editingDraft;
    if (draft == null) return;
    final assigned = question.questionId.isEmpty
        ? question.copyWith(questionId: 'q-draft-${_questionSequence++}')
        : question;
    final oldComputed = draft.computedQuestionMarks;
    final nextQuestions = [...draft.questions, assigned];
    final nextComputed = nextQuestions.fold<int>(0, (sum, q) => sum + q.marks);
    final shouldSyncTotal =
        draft.totalMarks == 0 || draft.totalMarks == oldComputed;

    _editingDraft = draft.copyWith(
      questions: nextQuestions,
      totalMarks: shouldSyncTotal ? nextComputed : draft.totalMarks,
    );
    _editorError = null;
    _notifySafely();
  }

  void updateQuestion(AssessmentQuestion updated) {
    final draft = _editingDraft;
    if (draft == null) return;
    final oldComputed = draft.computedQuestionMarks;
    final nextQuestions = [
      for (final q in draft.questions)
        if (q.questionId == updated.questionId) updated else q,
    ];
    final nextComputed = nextQuestions.fold<int>(0, (sum, q) => sum + q.marks);
    final shouldSyncTotal = draft.totalMarks == oldComputed;

    _editingDraft = draft.copyWith(
      questions: nextQuestions,
      totalMarks: shouldSyncTotal ? nextComputed : draft.totalMarks,
    );
    _editorError = null;
    _notifySafely();
  }

  void deleteQuestion(String questionId) {
    final draft = _editingDraft;
    if (draft == null) return;
    final oldComputed = draft.computedQuestionMarks;
    final nextQuestions = draft.questions
        .where((q) => q.questionId != questionId)
        .toList(growable: false);
    final nextComputed = nextQuestions.fold<int>(0, (sum, q) => sum + q.marks);
    final shouldSyncTotal = draft.totalMarks == oldComputed;

    _editingDraft = draft.copyWith(
      questions: nextQuestions,
      totalMarks: shouldSyncTotal ? nextComputed : draft.totalMarks,
    );
    _notifySafely();
  }

  void openPreview(AssessmentDefinition assessment) {
    _previewAssessment = assessment;
    _notifySafely();
  }

  void openCurrentDraftPreview() {
    if (_editingDraft == null) return;
    _previewAssessment = _editingDraft;
    _notifySafely();
  }

  void closePreview() {
    _previewAssessment = null;
    _notifySafely();
  }

  Future<bool> saveDraft({bool publish = false}) async {
    final draft = _editingDraft;
    if (draft == null || _isSaving) return false;

    final validation = _validateDraft(draft, requireQuestions: publish);
    if (validation != null) {
      _editorError = validation;
      _notifySafely();
      return false;
    }

    _isSaving = true;
    _editorError = null;
    _actionFeedback = null;
    _actionError = null;
    _notifySafely();

    try {
      final resolvedMarks = draft.totalMarks > 0
          ? draft.totalMarks
          : draft.computedQuestionMarks;
      final saved = await repository.saveAssessment(
        draft.copyWith(
          title: draft.title.trim(),
          description: draft.description.trim(),
          instructions: draft.instructions.trim(),
          totalMarks: resolvedMarks,
          status: publish
              ? AssessmentStatus.published
              : (draft.status == AssessmentStatus.completed
                    ? AssessmentStatus.completed
                    : AssessmentStatus.draft),
        ),
      );
      if (_isDisposed) return false;

      _editingDraft = null;
      _actionFeedback = publish
          ? 'Published "${saved.title}" in local development fixtures.'
          : 'Saved draft "${saved.title}" in local development fixtures.';
      await _reload(setStatus: true);
      return true;
    } catch (error) {
      if (_isDisposed) return false;
      _editorError = _toSafeMessage(error);
      return false;
    } finally {
      _isSaving = false;
      _notifySafely();
    }
  }

  Future<void> togglePublishState(AssessmentDefinition assessment) async {
    if (_isSaving || _isDeleting) return;
    final publish = assessment.status == AssessmentStatus.draft;
    _actionFeedback = null;
    _actionError = null;
    _notifySafely();

    try {
      final updated = await repository.setPublishState(
        assessmentId: assessment.assessmentId,
        publish: publish,
      );
      if (_isDisposed) return;
      _actionFeedback = publish
          ? 'Published "${updated.title}" to enrolled students.'
          : 'Moved "${updated.title}" back to Draft.';
      await _reload();
    } catch (error) {
      if (_isDisposed) return;
      _actionError = _toSafeMessage(error);
      _notifySafely();
    }
  }

  Future<void> deleteAssessment(AssessmentDefinition assessment) async {
    if (_isDeleting) return;
    _isDeleting = true;
    _actionFeedback = null;
    _actionError = null;
    _notifySafely();

    try {
      await repository.deleteAssessment(assessment.assessmentId);
      if (_isDisposed) return;
      if (_editingDraft?.assessmentId == assessment.assessmentId) {
        _editingDraft = null;
      }
      if (_previewAssessment?.assessmentId == assessment.assessmentId) {
        _previewAssessment = null;
      }
      _actionFeedback =
          'Deleted "${assessment.title}" from development fixtures.';
      await _reload(setStatus: true);
    } catch (error) {
      if (_isDisposed) return;
      _actionError = _toSafeMessage(error);
    } finally {
      _isDeleting = false;
      _notifySafely();
    }
  }

  String? _validateDraft(
    AssessmentDefinition draft, {
    required bool requireQuestions,
  }) {
    if (draft.title.trim().isEmpty) {
      return 'Enter an assessment title before saving.';
    }
    if (draft.durationMinutes <= 0) {
      return 'Duration must be greater than 0 minutes.';
    }
    if (draft.dueDate.isBefore(draft.startDate)) {
      return 'Due date cannot be earlier than the start date.';
    }
    if (requireQuestions && draft.questions.isEmpty) {
      return 'Add at least one question before publishing.';
    }
    return null;
  }

  String _toSafeMessage(Object error) {
    if (error is UnimplementedError) {
      return error.message ??
          'Required assessment backend endpoint is not yet connected.';
    }
    if (error is StateError) {
      return error.message;
    }
    return 'Unable to complete assessment operation right now. Please try again.';
  }

  void _notifySafely() {
    if (!_isDisposed) notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
