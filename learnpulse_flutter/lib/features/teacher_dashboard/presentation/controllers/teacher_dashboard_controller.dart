import 'package:flutter/foundation.dart';

import '../../domain/models/teacher_course_overview.dart';
import '../../domain/models/teacher_dashboard_data.dart';
import '../../domain/models/teacher_student_record.dart';
import '../../domain/repositories/teacher_dashboard_repository.dart';

/// Lifecycle states for the Teacher Dashboard.
enum TeacherDashboardStatus {
  initial,
  loading,
  loaded,
  empty,
  error,
}

/// Manages state, course scoping, roster search/filtering, and drill-down
/// loading for the Teacher Dashboard without coupling UI to data sources.
class TeacherDashboardController extends ChangeNotifier {
  TeacherDashboardController({
    required this.repository,
  });

  final TeacherDashboardRepository repository;

  TeacherDashboardStatus _status = TeacherDashboardStatus.initial;
  TeacherDashboardData? _data;
  List<TeacherStudentSummary> _filteredStudents = const [];
  String? _selectedCourseId;
  String _searchQuery = '';
  StudentRiskFilter _riskFilter = StudentRiskFilter.all;

  String? _errorMessage;
  bool _isRefreshing = false;
  bool _isFilteringRoster = false;
  bool _isDisposed = false;

  TeacherCourseOverview? _selectedCourseOverview;
  bool _isLoadingCourseOverview = false;
  String? _courseOverviewError;

  StudentPerformanceDetail? _selectedStudentDetail;
  bool _isLoadingStudentDetail = false;
  String? _studentDetailError;

  TeacherDashboardStatus get status => _status;
  TeacherDashboardData? get data => _data;
  List<TeacherStudentSummary> get filteredStudents => _filteredStudents;
  String? get selectedCourseId => _selectedCourseId;
  String get searchQuery => _searchQuery;
  StudentRiskFilter get riskFilter => _riskFilter;
  String? get errorMessage => _errorMessage;
  bool get isRefreshing => _isRefreshing;
  bool get isFilteringRoster => _isFilteringRoster;

  TeacherCourseOverview? get selectedCourseOverview => _selectedCourseOverview;
  bool get isLoadingCourseOverview => _isLoadingCourseOverview;
  String? get courseOverviewError => _courseOverviewError;

  StudentPerformanceDetail? get selectedStudentDetail => _selectedStudentDetail;
  bool get isLoadingStudentDetail => _isLoadingStudentDetail;
  String? get studentDetailError => _studentDetailError;

  Future<void> load({String? courseId, bool refresh = false}) async {
    if (_status == TeacherDashboardStatus.loading || _isRefreshing) return;

    final targetCourseId = courseId ?? _selectedCourseId;
    if (refresh && _data != null) {
      _isRefreshing = true;
    } else {
      _status = TeacherDashboardStatus.loading;
      _errorMessage = null;
    }
    _notifySafely();

    try {
      final result = await repository.getDashboard(courseId: targetCourseId);
      if (_isDisposed) return;

      _data = result;
      _selectedCourseId = result.selectedCourseId;
      _errorMessage = null;
      _status = result.isCompletelyEmpty
          ? TeacherDashboardStatus.empty
          : TeacherDashboardStatus.loaded;

      await _refreshRosterFilterOnly(
        courseId: _selectedCourseId,
        query: _searchQuery,
        filter: _riskFilter,
      );
    } catch (error) {
      if (_isDisposed) return;

      final safeMessage = _toSafeErrorMessage(error);
      if (refresh && _data != null) {
        _data = TeacherDashboardData(
          profile: _data!.profile,
          courses: _data!.courses,
          analytics: _data!.analytics,
          students: _data!.students,
          selectedCourseId: _data!.selectedCourseId,
          isDevelopmentFixture: _data!.isDevelopmentFixture,
          dataSourceNotice: _data!.dataSourceNotice,
          partialWarnings: [
            ..._data!.partialWarnings.where((w) => w != safeMessage),
            safeMessage,
          ],
        );
      } else {
        _errorMessage = safeMessage;
        _status = TeacherDashboardStatus.error;
      }
    } finally {
      _isRefreshing = false;
      _notifySafely();
    }
  }

  Future<void> selectCourse(String? courseId) async {
    if (_selectedCourseId == courseId &&
        _status == TeacherDashboardStatus.loaded) {
      return;
    }
    _selectedCourseId = courseId;
    await load(courseId: courseId, refresh: _data != null);
  }

  Future<void> updateSearchQuery(String query) async {
    _searchQuery = query;
    await _refreshRosterFilterOnly(
      courseId: _selectedCourseId,
      query: _searchQuery,
      filter: _riskFilter,
    );
  }

  Future<void> updateRiskFilter(StudentRiskFilter filter) async {
    if (_riskFilter == filter) return;
    _riskFilter = filter;
    await _refreshRosterFilterOnly(
      courseId: _selectedCourseId,
      query: _searchQuery,
      filter: _riskFilter,
    );
  }

  Future<void> _refreshRosterFilterOnly({
    required String? courseId,
    required String query,
    required StudentRiskFilter filter,
  }) async {
    _isFilteringRoster = true;
    _notifySafely();

    try {
      final filtered = await repository.getCourseStudents(
        courseId: courseId,
        query: query,
        filter: filter,
      );
      if (_isDisposed) return;
      _filteredStudents = filtered;
    } catch (_) {
      if (_isDisposed) return;
      _filteredStudents = _data?.students ?? const [];
    } finally {
      _isFilteringRoster = false;
      _notifySafely();
    }
  }

  Future<void> loadCourseOverview(String courseId) async {
    _isLoadingCourseOverview = true;
    _courseOverviewError = null;
    _selectedCourseOverview = null;
    _notifySafely();

    try {
      final overview = await repository.getCourseOverview(courseId);
      if (_isDisposed) return;
      _selectedCourseOverview = overview;
    } catch (error) {
      if (_isDisposed) return;
      _courseOverviewError = _toSafeErrorMessage(error);
    } finally {
      _isLoadingCourseOverview = false;
      _notifySafely();
    }
  }

  void clearCourseOverview() {
    _selectedCourseOverview = null;
    _courseOverviewError = null;
    _isLoadingCourseOverview = false;
    _notifySafely();
  }

  Future<void> loadStudentPerformanceDetails(
    TeacherStudentSummary student,
  ) async {
    _isLoadingStudentDetail = true;
    _studentDetailError = null;
    _selectedStudentDetail = null;
    _notifySafely();

    try {
      final detail = await repository.getStudentPerformanceDetails(
        studentId: student.studentId,
        courseId: student.courseId,
      );
      if (_isDisposed) return;
      _selectedStudentDetail = detail;
    } catch (error) {
      if (_isDisposed) return;
      _studentDetailError = _toSafeErrorMessage(error);
    } finally {
      _isLoadingStudentDetail = false;
      _notifySafely();
    }
  }

  void clearStudentDetail() {
    _selectedStudentDetail = null;
    _studentDetailError = null;
    _isLoadingStudentDetail = false;
    _notifySafely();
  }

  String _toSafeErrorMessage(Object error) {
    if (error is UnimplementedError) {
      return error.message ??
          'Required teacher dashboard backend endpoint is not yet connected.';
    }
    return 'Unable to load teacher dashboard data right now. Please try again.';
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
