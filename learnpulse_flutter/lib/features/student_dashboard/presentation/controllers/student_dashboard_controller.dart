import 'package:flutter/foundation.dart';

import '../../domain/models/course_summary.dart';
import '../../domain/models/student_dashboard_data.dart';
import '../../domain/repositories/student_dashboard_repository.dart';

/// Lifecycle states for the Student Dashboard.
enum StudentDashboardStatus {
  initial,
  loading,
  loaded,
  empty,
  error,
}

/// Coordinates loading, refreshing, partial-data fallback, and course detail
/// inspection for the Student Dashboard without coupling UI to data sources.
class StudentDashboardController extends ChangeNotifier {
  StudentDashboardController({
    required this.repository,
  });

  final StudentDashboardRepository repository;

  StudentDashboardStatus _status = StudentDashboardStatus.initial;
  StudentDashboardData? _data;
  String? _errorMessage;
  bool _isRefreshing = false;
  bool _isDisposed = false;

  CourseDetailSummary? _selectedCourseDetail;
  bool _isLoadingCourseDetail = false;
  String? _courseDetailError;

  StudentDashboardStatus get status => _status;
  StudentDashboardData? get data => _data;
  String? get errorMessage => _errorMessage;
  bool get isRefreshing => _isRefreshing;

  CourseDetailSummary? get selectedCourseDetail => _selectedCourseDetail;
  bool get isLoadingCourseDetail => _isLoadingCourseDetail;
  String? get courseDetailError => _courseDetailError;

  Future<void> load({bool refresh = false}) async {
    if (_status == StudentDashboardStatus.loading || _isRefreshing) return;

    if (refresh && _data != null) {
      _isRefreshing = true;
    } else {
      _status = StudentDashboardStatus.loading;
      _errorMessage = null;
    }
    _notifySafely();

    try {
      final result = await repository.getDashboard();
      if (_isDisposed) return;

      _data = result;
      _errorMessage = null;
      _status = result.isCompletelyEmpty
          ? StudentDashboardStatus.empty
          : StudentDashboardStatus.loaded;
    } catch (error) {
      if (_isDisposed) return;

      final safeMessage = _toSafeErrorMessage(error);
      if (refresh && _data != null) {
        _data = StudentDashboardData(
          profile: _data!.profile,
          overview: _data!.overview,
          enrolledCourses: _data!.enrolledCourses,
          upcomingAssessments: _data!.upcomingAssessments,
          recentActivities: _data!.recentActivities,
          weakConcepts: _data!.weakConcepts,
          recommendations: _data!.recommendations,
          progressTrends: _data!.progressTrends,
          isDevelopmentFixture: _data!.isDevelopmentFixture,
          dataSourceNotice: _data!.dataSourceNotice,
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
      _isRefreshing = false;
      _notifySafely();
    }
  }

  Future<void> loadCourseDetails(String courseId) async {
    _isLoadingCourseDetail = true;
    _courseDetailError = null;
    _selectedCourseDetail = null;
    _notifySafely();

    try {
      final detail = await repository.getCourseDetails(courseId);
      if (_isDisposed) return;
      _selectedCourseDetail = detail;
    } catch (error) {
      if (_isDisposed) return;
      _courseDetailError = _toSafeErrorMessage(error);
    } finally {
      _isLoadingCourseDetail = false;
      _notifySafely();
    }
  }

  void clearCourseDetail() {
    _selectedCourseDetail = null;
    _courseDetailError = null;
    _isLoadingCourseDetail = false;
    _notifySafely();
  }

  String _toSafeErrorMessage(Object error) {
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
