import 'package:flutter/foundation.dart';

import '../../domain/models/recovery_models.dart';
import '../../domain/repositories/recovery_repository.dart';

/// Lifecycle states for the Student Learning Recovery screen.
enum StudentRecoveryStatus {
  initial,
  loading,
  loaded,
  empty,
  error,
}

/// Manages Student Recovery plan state, prerequisite concept nodes, daily
/// study budget scheduling, task status updates, and filters.
class StudentRecoveryController extends ChangeNotifier {
  StudentRecoveryController({required this.repository});

  final RecoveryRepository repository;

  StudentRecoveryStatus _status = StudentRecoveryStatus.initial;
  StudentRecoveryPlanSnapshot? _plan;
  String? _courseFilterId;
  RecoveryTaskStatus? _taskStatusFilter;
  String? _errorMessage;
  String? _actionFeedback;
  String? _actionError;
  bool _isUpdating = false;
  bool _isDisposed = false;

  StudentRecoveryStatus get status => _status;
  StudentRecoveryPlanSnapshot? get plan => _plan;
  String? get courseFilterId => _courseFilterId;
  RecoveryTaskStatus? get taskStatusFilter => _taskStatusFilter;
  String? get errorMessage => _errorMessage;
  String? get actionFeedback => _actionFeedback;
  String? get actionError => _actionError;
  bool get isUpdating => _isUpdating;

  Future<void> load({bool silent = false}) async {
    if (_status == StudentRecoveryStatus.loading) return;
    if (!silent || _plan == null) {
      _status = StudentRecoveryStatus.loading;
      _errorMessage = null;
      _notifySafely();
    }

    await _fetchPlan(setInitialEmpty: !silent);
  }

  Future<void> _fetchPlan({bool setInitialEmpty = false}) async {
    try {
      final snapshot = await repository.getStudentPlan(
        courseId: _courseFilterId,
        statusFilter: _taskStatusFilter,
      );
      if (_isDisposed) return;

      _plan = snapshot;
      _errorMessage = null;

      final noFilters = _courseFilterId == null && _taskStatusFilter == null;
      if (setInitialEmpty &&
          snapshot.tasks.isEmpty &&
          snapshot.prerequisiteNodes.isEmpty &&
          noFilters) {
        _status = StudentRecoveryStatus.empty;
      } else {
        _status = StudentRecoveryStatus.loaded;
      }
    } catch (error) {
      if (_isDisposed) return;
      _errorMessage = _toSafeMessage(error);
      if (_plan == null) {
        _status = StudentRecoveryStatus.error;
      } else {
        _actionError = _errorMessage;
      }
    } finally {
      _notifySafely();
    }
  }

  Future<void> setCourseFilter(String? courseId) async {
    _courseFilterId = courseId;
    await _fetchPlan();
  }

  Future<void> setStatusFilter(RecoveryTaskStatus? status) async {
    _taskStatusFilter = status;
    await _fetchPlan();
  }

  Future<void> resetFilters() async {
    _courseFilterId = null;
    _taskStatusFilter = null;
    await _fetchPlan();
  }

  Future<void> setDailyBudget(int minutes) async {
    if (_isUpdating) return;
    _isUpdating = true;
    _actionError = null;
    _actionFeedback = null;
    _notifySafely();

    try {
      await repository.updateDailyBudget(minutes);
      if (_isDisposed) return;
      _actionFeedback =
          'Updated daily study target to ${minutes.clamp(10, 180)} min/day and rescheduled tasks.';
      await _fetchPlan();
    } catch (error) {
      if (_isDisposed) return;
      _actionError = _toSafeMessage(error);
    } finally {
      _isUpdating = false;
      _notifySafely();
    }
  }

  Future<void> updateTaskStatus(
    RecoveryTaskItem task,
    RecoveryTaskStatus nextStatus,
  ) async {
    if (_isUpdating) return;
    _isUpdating = true;
    _actionError = null;
    _actionFeedback = null;
    _notifySafely();

    try {
      await repository.updateTaskStatus(
        taskId: task.taskId,
        status: nextStatus,
      );
      if (_isDisposed) return;
      _actionFeedback =
          'Marked "${task.title}" as ${nextStatus.label.toLowerCase()}.';
      await _fetchPlan();
    } catch (error) {
      if (_isDisposed) return;
      _actionError = _toSafeMessage(error);
    } finally {
      _isUpdating = false;
      _notifySafely();
    }
  }

  String _toSafeMessage(Object error) {
    if (error is UnimplementedError) {
      return error.message ??
          'Required recovery backend endpoint is not yet connected.';
    }
    if (error is StateError) {
      return error.message;
    }
    return 'Unable to load learning recovery plan right now. Please try again.';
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
