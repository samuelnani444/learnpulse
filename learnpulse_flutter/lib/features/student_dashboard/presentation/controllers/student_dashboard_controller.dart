import 'package:flutter/foundation.dart';

import '../../domain/models/course_summary.dart';
import '../../domain/models/learning_activity.dart';
import '../../domain/models/student_dashboard_data.dart';
import '../../domain/models/student_dashboard_error.dart';
import '../../domain/repositories/student_dashboard_repository.dart';

/// Lifecycle states for the Student Dashboard.
enum StudentDashboardStatus {
  initial,
  loading,
  loaded,
  empty,
  error,
}

/// Coordinates loading, refreshing, activity pagination, partial-data
/// fallback, and course detail inspection for the Student Dashboard without
/// coupling UI to data sources.
class StudentDashboardController extends ChangeNotifier {
  StudentDashboardController({
    required this.repository,
  });

  static const int activityPageSize = 10;

  final StudentDashboardRepository repository;

  StudentDashboardStatus _status = StudentDashboardStatus.initial;
  StudentDashboardData? _data;
  String? _errorMessage;
  bool _isRefreshing = false;
  bool _isLoadingMoreActivities = false;
  String? _activitiesError;
  bool _isDisposed = false;

  int _loadSequence = 0;
  int _courseDetailSequence = 0;

  CourseDetailSummary? _selectedCourseDetail;
  bool _isLoadingCourseDetail = false;
  String? _courseDetailError;

  StudentDashboardStatus get status => _status;
  StudentDashboardData? get data => _data;
  String? get errorMessage => _errorMessage;
  bool get isRefreshing => _isRefreshing;
  bool get isLoadingMoreActivities => _isLoadingMoreActivities;
  String? get activitiesError => _activitiesError;
  bool get hasMoreActivities => _data?.hasMoreRecentActivities ?? false;
  bool get hasActiveListeners => hasListeners;
  bool get isDisposed => _isDisposed;

  CourseDetailSummary? get selectedCourseDetail => _selectedCourseDetail;
  bool get isLoadingCourseDetail => _isLoadingCourseDetail;
  String? get courseDetailError => _courseDetailError;

  Future<void> load({bool refresh = false}) async {
    if (!refresh &&
        (_status == StudentDashboardStatus.loading || _isRefreshing)) {
      return;
    }
    final seq = ++_loadSequence;

    if (refresh && _data != null) {
      _isRefreshing = true;
    } else {
      _status = StudentDashboardStatus.loading;
      _errorMessage = null;
    }
    _activitiesError = null;
    _notifySafely();

    try {
      final result = await repository.getDashboard();
      if (_isDisposed || seq != _loadSequence) return;

      _data = result;
      _errorMessage = null;
      _status = result.isCompletelyEmpty
          ? StudentDashboardStatus.empty
          : StudentDashboardStatus.loaded;
    } catch (error) {
      if (_isDisposed || seq != _loadSequence) return;

      final safeMessage = _toSafeErrorMessage(error);
      if (refresh && _data != null) {
        _data = _data!.copyWith(
          partialWarnings: [
            ..._data!.partialWarnings.where((w) => w != safeMessage),
            safeMessage,
          ],
        );
      } else {
        _errorMessage = safeMessage;
        _status = StudentDashboardStatus.error;
      }
    } finally {
      if (!_isDisposed && seq == _loadSequence) {
        _isRefreshing = false;
        _notifySafely();
      }
    }
  }

  /// Loads the next backend page of recent learning activities using
  /// `studentDashboard.getRecentActivities(limit, offset)`.
  Future<void> loadMoreActivities() async {
    final current = _data;
    if (current == null ||
        _isLoadingMoreActivities ||
        !current.hasMoreRecentActivities) {
      return;
    }

    final expectedLoadSeq = _loadSequence;
    _isLoadingMoreActivities = true;
    _activitiesError = null;
    _notifySafely();

    try {
      final page = await repository.getRecentActivities(
        limit: activityPageSize,
        offset: current.recentActivities.length,
      );
      if (_isDisposed || expectedLoadSeq != _loadSequence || _data == null) {
        return;
      }

      final existingIds = _data!.recentActivities.map((e) => e.id).toSet();
      final merged = <LearningActivityItem>[
        ..._data!.recentActivities,
        ...page.items.where((item) => !existingIds.contains(item.id)),
      ];

      _data = _data!.copyWith(
        recentActivities: merged,
        hasMoreRecentActivities: page.hasMore,
      );
      _activitiesError = null;
    } catch (error) {
      if (_isDisposed || expectedLoadSeq != _loadSequence) return;
      _activitiesError = _toSafeErrorMessage(error);
    } finally {
      if (!_isDisposed && expectedLoadSeq == _loadSequence) {
        _isLoadingMoreActivities = false;
        _notifySafely();
      }
    }
  }

  Future<void> loadCourseDetails(String courseId) async {
    final seq = ++_courseDetailSequence;
    _isLoadingCourseDetail = true;
    _courseDetailError = null;
    _selectedCourseDetail = null;
    _notifySafely();

    try {
      final detail = await repository.getCourseDetails(courseId);
      if (_isDisposed || seq != _courseDetailSequence) return;
      _selectedCourseDetail = detail;
    } catch (error) {
      if (_isDisposed || seq != _courseDetailSequence) return;
      _courseDetailError = _toSafeErrorMessage(error);
    } finally {
      if (!_isDisposed && seq == _courseDetailSequence) {
        _isLoadingCourseDetail = false;
        _notifySafely();
      }
    }
  }

  void clearCourseDetail() {
    _courseDetailSequence += 1;
    _selectedCourseDetail = null;
    _courseDetailError = null;
    _isLoadingCourseDetail = false;
    _notifySafely();
  }

  String _toSafeErrorMessage(Object error) {
    if (error is StudentDashboardRepositoryException) {
      return error.userMessage;
    }
    if (error is UnimplementedError) {
      return error.message ??
          'Required student dashboard backend endpoint is not yet connected.';
    }
    return 'Unable to load student dashboard data right now. Please try again.';
  }

  void _notifySafely() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
