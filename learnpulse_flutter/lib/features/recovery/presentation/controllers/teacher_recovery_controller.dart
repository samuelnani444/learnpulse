import 'package:flutter/foundation.dart';

import '../../domain/models/recovery_models.dart';
import '../../domain/repositories/recovery_repository.dart';

/// Lifecycle states for the Teacher Recovery Monitoring & Intervention screen.
enum TeacherRecoveryStatus {
  initial,
  loading,
  loaded,
  empty,
  error,
}

/// Manages cohort recovery metrics, stalled/blocker filtering, student plan
/// drill-down, task pinning, custom task assignment, and guidance notes.
class TeacherRecoveryController extends ChangeNotifier {
  TeacherRecoveryController({required this.repository});

  final RecoveryRepository repository;

  TeacherRecoveryStatus _status = TeacherRecoveryStatus.initial;
  List<TeacherStudentRecoverySummary> _studentPlans = const [];
  List<RecoveryCourseOption> _courses = const [];
  TeacherRecoveryMetrics _metrics = const TeacherRecoveryMetrics(
    activePlansCount: 0,
    stalledLearnersCount: 0,
    criticalBlockersCount: 0,
    averageAdherencePercent: 0,
  );
  bool _isDevelopmentFixture = true;
  String? _notice;
  String? _errorMessage;

  // Filters & selection
  String? _courseFilterId;
  TeacherRecoveryFilter _filter = TeacherRecoveryFilter.all;
  String _searchQuery = '';
  TeacherStudentRecoverySummary? _selectedPlan;
  bool _isSubmitting = false;
  String? _actionFeedback;
  String? _actionError;
  bool _isDisposed = false;

  TeacherRecoveryStatus get status => _status;
  List<TeacherStudentRecoverySummary> get studentPlans => _studentPlans;
  List<RecoveryCourseOption> get courses => _courses;
  TeacherRecoveryMetrics get metrics => _metrics;
  bool get isDevelopmentFixture => _isDevelopmentFixture;
  String? get notice => _notice;
  String? get errorMessage => _errorMessage;

  String? get courseFilterId => _courseFilterId;
  TeacherRecoveryFilter get filter => _filter;
  String get searchQuery => _searchQuery;
  TeacherStudentRecoverySummary? get selectedPlan => _selectedPlan;
  bool get isSubmitting => _isSubmitting;
  String? get actionFeedback => _actionFeedback;
  String? get actionError => _actionError;

  Future<void> load({bool silent = false}) async {
    if (_status == TeacherRecoveryStatus.loading) return;
    if (!silent || _studentPlans.isEmpty) {
      _status = TeacherRecoveryStatus.loading;
      _errorMessage = null;
      _notifySafely();
    }

    await _reload(setInitialEmpty: !silent);
  }

  Future<void> _reload({bool setInitialEmpty = false}) async {
    try {
      final snapshot = await repository.getTeacherRecoveryPlans(
        courseId: _courseFilterId,
        filter: _filter,
        query: _searchQuery,
      );
      if (_isDisposed) return;

      _studentPlans = snapshot.studentPlans;
      _courses = snapshot.courses;
      _metrics = snapshot.metrics;
      _isDevelopmentFixture = snapshot.isDevelopmentFixture;
      _notice = snapshot.notice;
      _errorMessage = null;

      if (_selectedPlan != null) {
        _selectedPlan =
            _studentPlans
                .where((p) => p.planId == _selectedPlan!.planId)
                .firstOrNull ??
            _studentPlans.firstOrNull;
      } else if (_studentPlans.isNotEmpty) {
        _selectedPlan = _studentPlans.first;
      }

      final noFilters =
          _courseFilterId == null &&
          _filter == TeacherRecoveryFilter.all &&
          _searchQuery.trim().isEmpty;
      if (setInitialEmpty && _studentPlans.isEmpty && noFilters) {
        _status = TeacherRecoveryStatus.empty;
      } else {
        _status = TeacherRecoveryStatus.loaded;
      }
    } catch (error) {
      if (_isDisposed) return;
      _errorMessage = _toSafeMessage(error);
      if (_studentPlans.isEmpty) {
        _status = TeacherRecoveryStatus.error;
      } else {
        _actionError = _errorMessage;
      }
    } finally {
      _notifySafely();
    }
  }

  Future<void> setCourseFilter(String? courseId) async {
    _courseFilterId = courseId;
    await _reload();
  }

  Future<void> setFilter(TeacherRecoveryFilter filter) async {
    _filter = filter;
    await _reload();
  }

  Future<void> setSearchQuery(String query) async {
    _searchQuery = query;
    await _reload();
  }

  Future<void> resetFilters() async {
    _courseFilterId = null;
    _filter = TeacherRecoveryFilter.all;
    _searchQuery = '';
    await _reload();
  }

  void selectPlan(TeacherStudentRecoverySummary plan) {
    _selectedPlan = plan;
    _actionError = null;
    _actionFeedback = null;
    _notifySafely();
  }

  Future<void> toggleTaskPin(RecoveryTaskItem task) async {
    final plan = _selectedPlan;
    if (plan == null || _isSubmitting) return;

    _isSubmitting = true;
    _actionError = null;
    _actionFeedback = null;
    _notifySafely();

    try {
      final updated = await repository.toggleTaskPin(
        planId: plan.planId,
        taskId: task.taskId,
        pinned: !task.isTeacherPinned,
      );
      if (_isDisposed) return;
      _selectedPlan = updated;
      _actionFeedback =
          updated.tasks
                  .where((t) => t.taskId == task.taskId)
                  .firstOrNull
                  ?.isTeacherPinned ==
              true
          ? 'Pinned "${task.title}" to top of ${plan.displayName}\'s queue.'
          : 'Unpinned "${task.title}".';
      await _reload();
    } catch (error) {
      if (_isDisposed) return;
      _actionError = _toSafeMessage(error);
    } finally {
      _isSubmitting = false;
      _notifySafely();
    }
  }

  Future<bool> assignInterventionTask({
    required String courseId,
    required String conceptId,
    required String conceptTitle,
    required String title,
    required String rationale,
    required int estimatedMinutes,
    required RecoveryPriority priority,
    bool pinToTop = true,
  }) async {
    final plan = _selectedPlan;
    if (plan == null || _isSubmitting) return false;
    if (title.trim().isEmpty) {
      _actionError = 'Intervention task title is required.';
      _notifySafely();
      return false;
    }

    _isSubmitting = true;
    _actionError = null;
    _actionFeedback = null;
    _notifySafely();

    try {
      final updated = await repository.assignInterventionTask(
        AssignRecoveryTaskRequest(
          planId: plan.planId,
          studentId: plan.studentId,
          courseId: courseId,
          conceptId: conceptId,
          conceptTitle: conceptTitle,
          title: title,
          rationale: rationale.trim().isEmpty
              ? 'Assigned directly by instructor for concept reinforcement.'
              : rationale,
          estimatedMinutes: estimatedMinutes,
          priority: priority,
          pinToTop: pinToTop,
        ),
      );
      if (_isDisposed) return false;
      _selectedPlan = updated;
      _actionFeedback =
          'Assigned "$title" to ${plan.displayName}\'s recovery plan.';
      await _reload();
      return true;
    } catch (error) {
      if (_isDisposed) return false;
      _actionError = _toSafeMessage(error);
      return false;
    } finally {
      _isSubmitting = false;
      _notifySafely();
    }
  }

  Future<bool> saveGuidanceNote(String note) async {
    final plan = _selectedPlan;
    if (plan == null || _isSubmitting) return false;

    _isSubmitting = true;
    _actionError = null;
    _actionFeedback = null;
    _notifySafely();

    try {
      final updated = await repository.saveTeacherGuidanceNote(
        planId: plan.planId,
        guidanceNote: note,
      );
      if (_isDisposed) return false;
      _selectedPlan = updated;
      _actionFeedback =
          'Updated instructor guidance note for ${plan.displayName}.';
      await _reload();
      return true;
    } catch (error) {
      if (_isDisposed) return false;
      _actionError = _toSafeMessage(error);
      return false;
    } finally {
      _isSubmitting = false;
      _notifySafely();
    }
  }

  String _toSafeMessage(Object error) {
    if (error is UnimplementedError) {
      return error.message ??
          'Required teacher recovery endpoint is not yet connected.';
    }
    if (error is StateError) {
      return error.message;
    }
    return 'Unable to complete teacher recovery operation right now.';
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
