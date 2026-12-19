import 'package:flutter/foundation.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/models/cohort_analytics.dart';
import '../../domain/models/teacher_course_overview.dart';
import '../../domain/models/teacher_dashboard_data.dart';
import '../../domain/models/teacher_dashboard_error.dart';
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

/// Manages state, course scoping, roster search/filtering, pagination, and
/// drill-down loading for the Teacher Dashboard without coupling UI to data sources.
class TeacherDashboardController extends ChangeNotifier {
  TeacherDashboardController({
    required this.repository,
  });

  static const int studentPageSize = 20;
  static const int activityPageSize = 10;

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
  bool _isLoadingMoreStudents = false;
  String? _studentsPaginationError;
  bool _isLoadingMoreActivities = false;
  String? _activitiesPaginationError;
  bool _isDisposed = false;

  int _loadSequence = 0;
  int _rosterSequence = 0;
  int _courseOverviewSequence = 0;
  int _studentDetailSequence = 0;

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
  bool get isLoadingMoreStudents => _isLoadingMoreStudents;
  String? get studentsPaginationError => _studentsPaginationError;
  bool get hasMoreStudents =>
      _selectedCourseId != null && (_data?.hasMoreStudents ?? false);
  bool get isLoadingMoreActivities => _isLoadingMoreActivities;
  String? get activitiesPaginationError => _activitiesPaginationError;
  bool get hasMoreActivities =>
      _activeCourseIdForActivities != null &&
      (_data?.analytics.recentActivities?.hasMore ?? false);
  bool get hasActiveListeners => hasListeners;
  bool get isDisposed => _isDisposed;

  TeacherCourseOverview? get selectedCourseOverview => _selectedCourseOverview;
  bool get isLoadingCourseOverview => _isLoadingCourseOverview;
  String? get courseOverviewError => _courseOverviewError;

  StudentPerformanceDetail? get selectedStudentDetail => _selectedStudentDetail;
  bool get isLoadingStudentDetail => _isLoadingStudentDetail;
  String? get studentDetailError => _studentDetailError;

  String? get _activeCourseIdForActivities {
    if (_selectedCourseId != null) return _selectedCourseId;
    final courses = _data?.courses;
    if (courses == null || courses.isEmpty) return null;
    return courses.first.courseId;
  }

  Future<void> load({String? courseId, bool refresh = false}) async {
    if (!refresh &&
        (_status == TeacherDashboardStatus.loading || _isRefreshing)) {
      return;
    }

    final seq = ++_loadSequence;
    final targetCourseId = courseId ?? _selectedCourseId;
    if (refresh && _data != null) {
      _isRefreshing = true;
    } else {
      _status = TeacherDashboardStatus.loading;
      _errorMessage = null;
    }
    _studentsPaginationError = null;
    _activitiesPaginationError = null;
    _notifySafely();

    try {
      final result = await repository.getDashboard(courseId: targetCourseId);
      if (_isDisposed || seq != _loadSequence) return;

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
        _status = TeacherDashboardStatus.error;
      }
    } finally {
      if (!_isDisposed && seq == _loadSequence) {
        _isRefreshing = false;
        _notifySafely();
      }
    }
  }

  Future<void> selectCourse(String? courseId) async {
    if (_selectedCourseId == courseId &&
        _status == TeacherDashboardStatus.loaded) {
      return;
    }
    _selectedCourseId = courseId;
    await _loadWithExplicitScope(courseId: courseId, refresh: _data != null);
  }

  Future<void> _loadWithExplicitScope({
    required String? courseId,
    required bool refresh,
  }) async {
    final seq = ++_loadSequence;
    if (refresh && _data != null) {
      _isRefreshing = true;
    } else {
      _status = TeacherDashboardStatus.loading;
      _errorMessage = null;
    }
    _studentsPaginationError = null;
    _activitiesPaginationError = null;
    _notifySafely();

    try {
      final result = await repository.getDashboard(courseId: courseId);
      if (_isDisposed || seq != _loadSequence) return;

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
        _status = TeacherDashboardStatus.error;
      }
    } finally {
      if (!_isDisposed && seq == _loadSequence) {
        _isRefreshing = false;
        _notifySafely();
      }
    }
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
    final rosterSeq = ++_rosterSequence;
    _isFilteringRoster = true;
    _notifySafely();

    try {
      final filtered = await repository.getCourseStudents(
        courseId: courseId,
        query: query,
        filter: filter,
      );
      if (_isDisposed || rosterSeq != _rosterSequence) return;
      _filteredStudents = filtered;
    } catch (_) {
      if (_isDisposed || rosterSeq != _rosterSequence) return;
      _filteredStudents = _applyLocalRosterFilter(
        _data?.students ?? const [],
        courseId: courseId,
        query: query,
        filter: filter,
      );
    } finally {
      if (!_isDisposed && rosterSeq == _rosterSequence) {
        _isFilteringRoster = false;
        _notifySafely();
      }
    }
  }

  Future<void> loadMoreStudents() async {
    final current = _data;
    final courseId = _selectedCourseId;
    if (current == null ||
        courseId == null ||
        _isLoadingMoreStudents ||
        !current.hasMoreStudents) {
      return;
    }

    final expectedSeq = _loadSequence;
    _isLoadingMoreStudents = true;
    _studentsPaginationError = null;
    _notifySafely();

    try {
      final page = await repository.getCourseStudentProgress(
        courseId,
        page: current.currentStudentPage + 1,
        pageSize: studentPageSize,
      );
      if (_isDisposed || expectedSeq != _loadSequence) return;

      final existingIds = current.students.map((s) => s.studentId).toSet();
      final combined = [
        ...current.students,
        for (final item in page.items)
          if (!existingIds.contains(item.studentId)) item,
      ];

      _data = current.copyWith(
        students: combined,
        currentStudentPage: page.page,
        totalStudentCount: page.totalCount,
        hasMoreStudents: page.hasMore,
      );
      _filteredStudents = _applyLocalRosterFilter(
        combined,
        courseId: _selectedCourseId,
        query: _searchQuery,
        filter: _riskFilter,
      );
    } catch (error) {
      if (_isDisposed || expectedSeq != _loadSequence) return;
      _studentsPaginationError = _toSafeErrorMessage(error);
    } finally {
      if (!_isDisposed && expectedSeq == _loadSequence) {
        _isLoadingMoreStudents = false;
        _notifySafely();
      }
    }
  }

  Future<void> loadMoreCourseActivities() async {
    final current = _data;
    final currentActivities = current?.analytics.recentActivities;
    final courseId = _activeCourseIdForActivities;
    if (current == null ||
        currentActivities == null ||
        courseId == null ||
        _isLoadingMoreActivities ||
        !currentActivities.hasMore) {
      return;
    }

    final expectedSeq = _loadSequence;
    _isLoadingMoreActivities = true;
    _activitiesPaginationError = null;
    _notifySafely();

    try {
      final page = await repository.getRecentCourseActivities(
        courseId,
        limit: activityPageSize,
        offset: currentActivities.items.length,
      );
      if (_isDisposed || expectedSeq != _loadSequence) return;

      final existingIds = currentActivities.items.map((a) => a.id).toSet();
      final mergedItems = [
        ...currentActivities.items,
        for (final item in page.items)
          if (!existingIds.contains(item.id)) item,
      ];
      _data = current.copyWith(
        analytics: current.analytics.copyWith(
          recentActivities: PaginatedCourseActivities(
            items: mergedItems,
            limit: page.limit,
            offset: page.offset,
            totalCount: page.totalCount,
            hasMore: page.hasMore,
            isProvisional:
                currentActivities.isProvisional || page.isProvisional,
          ),
        ),
      );
    } catch (error) {
      if (_isDisposed || expectedSeq != _loadSequence) return;
      _activitiesPaginationError = _toSafeErrorMessage(error);
    } finally {
      if (!_isDisposed && expectedSeq == _loadSequence) {
        _isLoadingMoreActivities = false;
        _notifySafely();
      }
    }
  }

  Future<void> loadCourseOverview(String courseId) async {
    final seq = ++_courseOverviewSequence;
    _isLoadingCourseOverview = true;
    _courseOverviewError = null;
    _selectedCourseOverview = null;
    _notifySafely();

    try {
      final overview = await repository.getCourseOverview(courseId);
      if (_isDisposed || seq != _courseOverviewSequence) return;
      _selectedCourseOverview = overview;
    } catch (error) {
      if (_isDisposed || seq != _courseOverviewSequence) return;
      _courseOverviewError = _toSafeErrorMessage(error);
    } finally {
      if (!_isDisposed && seq == _courseOverviewSequence) {
        _isLoadingCourseOverview = false;
        _notifySafely();
      }
    }
  }

  void clearCourseOverview() {
    _courseOverviewSequence += 1;
    _selectedCourseOverview = null;
    _courseOverviewError = null;
    _isLoadingCourseOverview = false;
    _notifySafely();
  }

  Future<void> loadStudentPerformanceDetails(
    TeacherStudentSummary student,
  ) async {
    final seq = ++_studentDetailSequence;
    _isLoadingStudentDetail = true;
    _studentDetailError = null;
    _selectedStudentDetail = null;
    _notifySafely();

    try {
      final detail = await repository.getStudentPerformanceDetails(
        studentId: student.studentId,
        courseId: student.courseId,
      );
      if (_isDisposed || seq != _studentDetailSequence) return;
      _selectedStudentDetail = detail;
    } catch (error) {
      if (_isDisposed || seq != _studentDetailSequence) return;
      _studentDetailError = _toSafeErrorMessage(error);
    } finally {
      if (!_isDisposed && seq == _studentDetailSequence) {
        _isLoadingStudentDetail = false;
        _notifySafely();
      }
    }
  }

  void clearStudentDetail() {
    _studentDetailSequence += 1;
    _selectedStudentDetail = null;
    _studentDetailError = null;
    _isLoadingStudentDetail = false;
    _notifySafely();
  }

  List<TeacherStudentSummary> _applyLocalRosterFilter(
    List<TeacherStudentSummary> source, {
    required String? courseId,
    required String query,
    required StudentRiskFilter filter,
  }) {
    var filtered = courseId == null
        ? List<TeacherStudentSummary>.of(source)
        : source.where((s) => s.courseId == courseId).toList();

    final normalizedQuery = query.trim().toLowerCase();
    if (normalizedQuery.isNotEmpty) {
      filtered = filtered.where((s) {
        return s.displayName.toLowerCase().contains(normalizedQuery) ||
            s.courseCode.toLowerCase().contains(normalizedQuery) ||
            s.academicSummary.toLowerCase().contains(normalizedQuery);
      }).toList();
    }

    return switch (filter) {
      StudentRiskFilter.all => filtered,
      StudentRiskFilter.atRisk =>
        filtered.where((s) => s.needsAttention).toList(),
      StudentRiskFilter.developing =>
        filtered.where((s) => s.masteryBand == MasteryBand.developing).toList(),
      StudentRiskFilter.onTrack =>
        filtered
            .where(
              (s) =>
                  s.masteryBand == MasteryBand.proficient ||
                  s.masteryBand == MasteryBand.mastered,
            )
            .toList(),
    };
  }

  String _toSafeErrorMessage(Object error) {
    if (error is TeacherDashboardRepositoryException) {
      return error.userMessage;
    }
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
