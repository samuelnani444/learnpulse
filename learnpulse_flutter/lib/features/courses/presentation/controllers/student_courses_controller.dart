import 'package:flutter/foundation.dart';

import '../../domain/models/course_models.dart';
import '../../domain/repositories/courses_repository.dart';

/// Filter options for browsing the student course catalog.
enum StudentCatalogFilter {
  all,
  enrolled,
  available,
}

/// Manages student course discovery, course detail & subject inspection,
/// self-enrollment, withdrawal, and enrollment history.
class StudentCoursesController extends ChangeNotifier {
  StudentCoursesController({
    required this.repository,
    this.onCoursesChanged,
  });

  final CoursesRepository repository;
  final VoidCallback? onCoursesChanged;

  List<CourseCatalogItem> _catalog = const [];
  List<CourseMasterySnapshot> _myCourses = const [];
  List<CourseEnrollmentRecord> _enrollments = const [];
  StudentCatalogFilter _filter = StudentCatalogFilter.all;
  String _searchQuery = '';

  bool _isLoading = false;
  bool _hasLoaded = false;
  bool _isDisposed = false;
  String? _errorMessage;
  String? _actionCourseId;
  String? _actionError;
  String? _successMessage;

  CourseCatalogItem? _inspectedCatalogItem;
  CourseDetails? _selectedDetails;
  List<CourseSubjectItem> _selectedSubjects = const [];
  bool _isLoadingDetails = false;
  String? _detailsError;
  int _inspectRequestSequence = 0;

  bool get isDevelopmentFixture => repository.isDevelopmentFixture;
  bool get hasActiveListeners => hasListeners;
  bool get isDisposed => _isDisposed;
  List<CourseCatalogItem> get catalog => _catalog;
  List<CourseMasterySnapshot> get myCourses => _myCourses;
  List<CourseEnrollmentRecord> get enrollments => _enrollments;
  StudentCatalogFilter get filter => _filter;
  String get searchQuery => _searchQuery;

  bool get isLoading => _isLoading;
  bool get hasLoaded => _hasLoaded;
  String? get errorMessage => _errorMessage;
  String? get actionCourseId => _actionCourseId;
  String? get actionError => _actionError;
  String? get successMessage => _successMessage;

  CourseCatalogItem? get inspectedCatalogItem => _inspectedCatalogItem;
  CourseDetails? get selectedDetails => _selectedDetails;
  List<CourseSubjectItem> get selectedSubjects => _selectedSubjects;
  bool get isLoadingDetails => _isLoadingDetails;
  String? get detailsError => _detailsError;

  List<CourseCatalogItem> get filteredCatalog {
    final query = _searchQuery.trim().toLowerCase();
    return _catalog.where((course) {
      final matchesFilter = switch (_filter) {
        StudentCatalogFilter.all => true,
        StudentCatalogFilter.enrolled => course.isEnrolled,
        StudentCatalogFilter.available => !course.isEnrolled,
      };
      if (!matchesFilter) return false;
      if (query.isEmpty) return true;
      return course.code.toLowerCase().contains(query) ||
          course.title.toLowerCase().contains(query) ||
          course.instructorName.toLowerCase().contains(query) ||
          (course.description?.toLowerCase().contains(query) ?? false);
    }).toList();
  }

  CourseMasterySnapshot? masteryForCourse(String courseId) {
    for (final course in _myCourses) {
      if (course.courseId == courseId) return course;
    }
    return null;
  }

  Future<void> loadAll({bool preserveFeedback = false}) async {
    if (_isLoading) return;
    _isLoading = true;
    _errorMessage = null;
    if (!preserveFeedback) {
      _actionError = null;
      _successMessage = null;
    }
    _notifySafely();

    try {
      final results = await Future.wait([
        repository.listAvailableCourses(),
        repository.getMyCourses(),
        repository.getMyEnrollments(),
      ]);
      if (_isDisposed) return;

      _catalog = results[0] as List<CourseCatalogItem>;
      _myCourses = results[1] as List<CourseMasterySnapshot>;
      _enrollments = results[2] as List<CourseEnrollmentRecord>;
      _hasLoaded = true;
      _errorMessage = null;
    } catch (error) {
      if (_isDisposed) return;
      _errorMessage = _messageForError(error);
    } finally {
      _isLoading = false;
      _notifySafely();
    }
  }

  void setFilter(StudentCatalogFilter nextFilter) {
    if (_filter == nextFilter) return;
    _filter = nextFilter;
    _notifySafely();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    _notifySafely();
  }

  Future<void> inspectCourse(CourseCatalogItem item) async {
    final requestSeq = ++_inspectRequestSequence;
    _inspectedCatalogItem = item;
    _selectedDetails = null;
    _selectedSubjects = const [];
    _detailsError = null;

    if (!item.isEnrolled) {
      _isLoadingDetails = false;
      _notifySafely();
      return;
    }

    _isLoadingDetails = true;
    _notifySafely();

    try {
      final results = await Future.wait([
        repository.getCourseDetails(item.courseId),
        repository.getCourseSubjects(item.courseId),
      ]);
      if (_isDisposed || requestSeq != _inspectRequestSequence) return;
      _selectedDetails = results[0] as CourseDetails;
      _selectedSubjects = results[1] as List<CourseSubjectItem>;
      _detailsError = null;
    } catch (error) {
      if (_isDisposed || requestSeq != _inspectRequestSequence) return;
      _detailsError = _messageForError(error);
    } finally {
      if (!_isDisposed && requestSeq == _inspectRequestSequence) {
        _isLoadingDetails = false;
        _notifySafely();
      }
    }
  }

  Future<bool> enroll(String courseId) async {
    if (_actionCourseId != null) return false;
    _actionCourseId = courseId;
    _actionError = null;
    _successMessage = null;
    _notifySafely();

    try {
      final record = await repository.enrollInCourse(courseId);
      if (_isDisposed) return false;

      _successMessage =
          'Enrolled in ${record.courseCode} · ${record.courseTitle}.';
      _actionCourseId = null;
      _notifySafely();

      await loadAll(preserveFeedback: true);
      if (!_isDisposed && _inspectedCatalogItem?.courseId == courseId) {
        final refreshedItem = _catalog.cast<CourseCatalogItem?>().firstWhere(
          (c) => c?.courseId == courseId,
          orElse: () => _inspectedCatalogItem?.copyWith(isEnrolled: true),
        );
        if (refreshedItem != null) {
          await inspectCourse(refreshedItem);
        }
      }
      onCoursesChanged?.call();
      return true;
    } catch (error) {
      if (_isDisposed) return false;
      _actionError = _messageForError(error);
      _actionCourseId = null;
      _notifySafely();
      return false;
    }
  }

  Future<bool> withdraw(String courseId) async {
    if (_actionCourseId != null) return false;
    _actionCourseId = courseId;
    _actionError = null;
    _successMessage = null;
    _notifySafely();

    try {
      final record = await repository.withdrawFromCourse(courseId);
      if (_isDisposed) return false;

      _successMessage =
          'Withdrew from ${record.courseCode} · ${record.courseTitle}.';
      _actionCourseId = null;
      _notifySafely();

      await loadAll(preserveFeedback: true);
      if (!_isDisposed && _inspectedCatalogItem?.courseId == courseId) {
        _inspectedCatalogItem = _inspectedCatalogItem?.copyWith(
          isEnrolled: false,
        );
        _selectedDetails = null;
        _selectedSubjects = const [];
      }
      onCoursesChanged?.call();
      return true;
    } catch (error) {
      if (_isDisposed) return false;
      _actionError = _messageForError(error);
      _actionCourseId = null;
      _notifySafely();
      return false;
    }
  }

  void clearFeedback() {
    if (_actionError == null && _successMessage == null) return;
    _actionError = null;
    _successMessage = null;
    _notifySafely();
  }

  void clearDetails() {
    _inspectRequestSequence += 1;
    _inspectedCatalogItem = null;
    _selectedDetails = null;
    _selectedSubjects = const [];
    _detailsError = null;
    _isLoadingDetails = false;
    _notifySafely();
  }

  String _messageForError(Object error) {
    if (error is CourseRepositoryException) {
      return error.userMessage;
    }
    return 'Unable to complete the course request right now.';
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
