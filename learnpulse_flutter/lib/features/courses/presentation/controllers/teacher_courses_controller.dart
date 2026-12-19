import 'package:flutter/foundation.dart';

import '../../domain/models/course_models.dart';
import '../../domain/repositories/courses_repository.dart';

/// Filter options for teacher-owned courses.
enum TeacherCourseFilter {
  all,
  published,
  draft,
}

/// Manages teacher course creation, editing, publish toggles, and subject
/// administration backed by [CoursesRepository].
class TeacherCoursesController extends ChangeNotifier {
  TeacherCoursesController({
    required this.repository,
    this.onCoursesChanged,
  });

  final CoursesRepository repository;
  final VoidCallback? onCoursesChanged;

  List<TeacherCourseItem> _courses = const [];
  TeacherCourseFilter _filter = TeacherCourseFilter.all;
  String _searchQuery = '';

  bool _isLoading = false;
  bool _hasLoaded = false;
  bool _isSubmitting = false;
  bool _isDisposed = false;
  String? _busyCourseId;
  String? _errorMessage;
  String? _actionError;
  String? _successMessage;

  TeacherCourseItem? _selectedCourse;
  List<CourseSubjectItem> _subjects = const [];
  bool _isLoadingSubjects = false;
  bool _isSavingSubject = false;
  String? _subjectsError;
  String? _subjectSaveError;
  int _subjectsRequestSequence = 0;

  bool get isDevelopmentFixture => repository.isDevelopmentFixture;
  bool get hasActiveListeners => hasListeners;
  bool get isDisposed => _isDisposed;
  List<TeacherCourseItem> get courses => _courses;
  TeacherCourseFilter get filter => _filter;
  String get searchQuery => _searchQuery;

  bool get isLoading => _isLoading;
  bool get hasLoaded => _hasLoaded;
  bool get isSubmitting => _isSubmitting;
  String? get busyCourseId => _busyCourseId;
  String? get errorMessage => _errorMessage;
  String? get actionError => _actionError;
  String? get successMessage => _successMessage;

  TeacherCourseItem? get selectedCourse => _selectedCourse;
  List<CourseSubjectItem> get subjects => _subjects;
  bool get isLoadingSubjects => _isLoadingSubjects;
  bool get isSavingSubject => _isSavingSubject;
  String? get subjectsError => _subjectsError;
  String? get subjectSaveError => _subjectSaveError;

  int get totalCoursesCount => _courses.length;
  int get publishedCount => _courses.where((c) => c.isPublished).length;
  int get draftCount => _courses.where((c) => !c.isPublished).length;
  int get totalActiveEnrollments =>
      _courses.fold<int>(0, (sum, c) => sum + c.activeEnrollmentCount);

  List<TeacherCourseItem> get filteredCourses {
    final query = _searchQuery.trim().toLowerCase();
    return _courses.where((course) {
      final matchesFilter = switch (_filter) {
        TeacherCourseFilter.all => true,
        TeacherCourseFilter.published => course.isPublished,
        TeacherCourseFilter.draft => !course.isPublished,
      };
      if (!matchesFilter) return false;
      if (query.isEmpty) return true;
      return course.code.toLowerCase().contains(query) ||
          course.title.toLowerCase().contains(query) ||
          course.instructorName.toLowerCase().contains(query) ||
          (course.description?.toLowerCase().contains(query) ?? false);
    }).toList();
  }

  Future<void> loadCourses({bool preserveFeedback = false}) async {
    if (_isLoading) return;
    _isLoading = true;
    _errorMessage = null;
    if (!preserveFeedback) {
      _actionError = null;
      _successMessage = null;
    }
    _notifySafely();

    try {
      final result = await repository.getTeacherCourses();
      if (_isDisposed) return;
      _courses = result;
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

  void setFilter(TeacherCourseFilter nextFilter) {
    if (_filter == nextFilter) return;
    _filter = nextFilter;
    _notifySafely();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    _notifySafely();
  }

  /// Creates a new course. Returns `(course: created, error: null)` on success
  /// or `(course: null, error: message)` so modal forms can show server errors
  /// inline without closing.
  Future<({TeacherCourseItem? course, String? error})> createCourse(
    CourseFormInput input,
  ) async {
    if (_isSubmitting) {
      return (course: null, error: 'A course save is already in progress.');
    }
    _isSubmitting = true;
    _actionError = null;
    _successMessage = null;
    _notifySafely();

    try {
      final created = await repository.createCourse(input);
      if (_isDisposed) return (course: created, error: null);
      _courses = [created, ..._courses];
      _hasLoaded = true;
      _successMessage = 'Created course ${created.code} · ${created.title}.';
      onCoursesChanged?.call();
      return (course: created, error: null);
    } catch (error) {
      final message = _messageForError(error);
      if (!_isDisposed) {
        _actionError = message;
      }
      return (course: null, error: message);
    } finally {
      _isSubmitting = false;
      _notifySafely();
    }
  }

  Future<({TeacherCourseItem? course, String? error})> updateCourse(
    String courseId,
    CourseFormInput input,
  ) async {
    if (_isSubmitting) {
      return (course: null, error: 'A course save is already in progress.');
    }
    _isSubmitting = true;
    _busyCourseId = courseId;
    _actionError = null;
    _successMessage = null;
    _notifySafely();

    try {
      final updated = await repository.updateCourse(courseId, input);
      if (_isDisposed) return (course: updated, error: null);
      _replaceCourse(updated);
      _successMessage = 'Updated course ${updated.code} · ${updated.title}.';
      onCoursesChanged?.call();
      return (course: updated, error: null);
    } catch (error) {
      final message = _messageForError(error);
      if (!_isDisposed) {
        _actionError = message;
      }
      return (course: null, error: message);
    } finally {
      _isSubmitting = false;
      _busyCourseId = null;
      _notifySafely();
    }
  }

  Future<bool> togglePublish(TeacherCourseItem course) async {
    if (_busyCourseId != null) return false;
    _busyCourseId = course.courseId;
    _actionError = null;
    _successMessage = null;
    _notifySafely();

    try {
      final updated = await repository.publishCourse(
        course.courseId,
        !course.isPublished,
      );
      if (_isDisposed) return false;
      _replaceCourse(updated);
      _successMessage = updated.isPublished
          ? 'Published ${updated.code} to the student catalog.'
          : 'Unpublished ${updated.code} (saved as draft).';
      onCoursesChanged?.call();
      return true;
    } catch (error) {
      if (_isDisposed) return false;
      _actionError = _messageForError(error);
      return false;
    } finally {
      _busyCourseId = null;
      _notifySafely();
    }
  }

  Future<void> loadSubjects(TeacherCourseItem course) async {
    final requestSeq = ++_subjectsRequestSequence;
    _selectedCourse = course;
    _subjects = const [];
    _subjectsError = null;
    _subjectSaveError = null;
    _isLoadingSubjects = true;
    _notifySafely();

    try {
      final list = await repository.getCourseSubjects(course.courseId);
      if (_isDisposed || requestSeq != _subjectsRequestSequence) return;
      _subjects = list;
      _subjectsError = null;
    } catch (error) {
      if (_isDisposed || requestSeq != _subjectsRequestSequence) return;
      _subjectsError = _messageForError(error);
    } finally {
      if (!_isDisposed && requestSeq == _subjectsRequestSequence) {
        _isLoadingSubjects = false;
        _notifySafely();
      }
    }
  }

  Future<({CourseSubjectItem? subject, String? error})> createSubject(
    String courseId,
    SubjectFormInput input,
  ) async {
    if (_isSavingSubject) {
      return (subject: null, error: 'A subject save is already in progress.');
    }
    _isSavingSubject = true;
    _subjectSaveError = null;
    _notifySafely();

    try {
      final created = await repository.createSubject(courseId, input);
      if (_isDisposed) return (subject: created, error: null);
      final updatedSubjects = [..._subjects, created]
        ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      _subjects = updatedSubjects;
      _updateCourseSubjectCount(courseId, updatedSubjects.length);
      _successMessage = 'Added subject ${created.code} · ${created.title}.';
      return (subject: created, error: null);
    } catch (error) {
      final message = _messageForError(error);
      if (!_isDisposed) {
        _subjectSaveError = message;
      }
      return (subject: null, error: message);
    } finally {
      _isSavingSubject = false;
      _notifySafely();
    }
  }

  Future<({CourseSubjectItem? subject, String? error})> updateSubject(
    String courseId,
    String subjectId,
    SubjectFormInput input,
  ) async {
    if (_isSavingSubject) {
      return (subject: null, error: 'A subject save is already in progress.');
    }
    _isSavingSubject = true;
    _subjectSaveError = null;
    _notifySafely();

    try {
      final updated = await repository.updateSubject(subjectId, input);
      if (_isDisposed) return (subject: updated, error: null);
      final nextList = [
        for (final s in _subjects) s.subjectId == subjectId ? updated : s,
      ]..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      _subjects = nextList;
      _successMessage = 'Updated subject ${updated.code} · ${updated.title}.';
      return (subject: updated, error: null);
    } catch (error) {
      final message = _messageForError(error);
      if (!_isDisposed) {
        _subjectSaveError = message;
      }
      return (subject: null, error: message);
    } finally {
      _isSavingSubject = false;
      _notifySafely();
    }
  }

  void clearFeedback() {
    if (_actionError == null &&
        _successMessage == null &&
        _subjectSaveError == null) {
      return;
    }
    _actionError = null;
    _successMessage = null;
    _subjectSaveError = null;
    _notifySafely();
  }

  void clearSubjects() {
    _subjectsRequestSequence += 1;
    _selectedCourse = null;
    _subjects = const [];
    _subjectsError = null;
    _subjectSaveError = null;
    _isLoadingSubjects = false;
    _isSavingSubject = false;
    _notifySafely();
  }

  void _replaceCourse(TeacherCourseItem updated) {
    final idx = _courses.indexWhere((c) => c.courseId == updated.courseId);
    if (idx >= 0) {
      final copy = List<TeacherCourseItem>.from(_courses);
      copy[idx] = updated;
      _courses = copy;
    } else {
      _courses = [updated, ..._courses];
    }
    if (_selectedCourse?.courseId == updated.courseId) {
      _selectedCourse = updated;
    }
  }

  void _updateCourseSubjectCount(String courseId, int count) {
    final idx = _courses.indexWhere((c) => c.courseId == courseId);
    if (idx < 0) return;
    final current = _courses[idx];
    _replaceCourse(
      TeacherCourseItem(
        courseId: current.courseId,
        code: current.code,
        title: current.title,
        description: current.description,
        instructorName: current.instructorName,
        isPublished: current.isPublished,
        subjectCount: count,
        activeEnrollmentCount: current.activeEnrollmentCount,
        createdAt: current.createdAt,
        updatedAt: current.updatedAt,
      ),
    );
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
