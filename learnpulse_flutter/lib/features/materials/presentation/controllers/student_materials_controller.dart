import 'package:flutter/foundation.dart';

import '../../domain/models/student_material.dart';
import '../../domain/repositories/materials_repository.dart';

/// Lifecycle states for the Student Materials experience.
enum StudentMaterialsStatus {
  initial,
  loading,
  loaded,
  empty,
  error,
}

/// Manages student-facing course material browsing, search, and filtering.
class StudentMaterialsController extends ChangeNotifier {
  StudentMaterialsController({required this.repository});

  final MaterialsRepository repository;

  StudentMaterialsStatus _status = StudentMaterialsStatus.initial;
  List<StudentMaterialItem> _materials = const [];
  List<MaterialCourseOption> _courses = const [];
  bool _isDevelopmentFixture = true;
  String? _notice;
  String? _errorMessage;

  String? _selectedCourseId;
  String _searchQuery = '';
  bool _isDisposed = false;

  StudentMaterialsStatus get status => _status;
  List<StudentMaterialItem> get materials => _materials;
  List<MaterialCourseOption> get courses => _courses;
  bool get isDevelopmentFixture => _isDevelopmentFixture;
  String? get notice => _notice;
  String? get errorMessage => _errorMessage;
  String? get selectedCourseId => _selectedCourseId;
  String get searchQuery => _searchQuery;

  Future<void> load() async {
    if (_status == StudentMaterialsStatus.loading) return;
    _status = StudentMaterialsStatus.loading;
    _errorMessage = null;
    _notifySafely();

    await _fetchMaterials(setInitialEmpty: true);
  }

  Future<void> _fetchMaterials({bool setInitialEmpty = false}) async {
    try {
      final result = await repository.getStudentMaterials(
        courseId: _selectedCourseId,
        query: _searchQuery,
      );
      if (_isDisposed) return;

      _materials = result.materials;
      _courses = result.courses;
      _isDevelopmentFixture = result.isDevelopmentFixture;
      _notice = result.notice;
      _errorMessage = null;

      final noFilters =
          _selectedCourseId == null && _searchQuery.trim().isEmpty;
      if (setInitialEmpty && _materials.isEmpty && noFilters) {
        _status = StudentMaterialsStatus.empty;
      } else {
        _status = StudentMaterialsStatus.loaded;
      }
    } catch (error) {
      if (_isDisposed) return;
      _errorMessage = error is UnimplementedError
          ? (error.message ??
                'Required student materials endpoint is not yet connected.')
          : 'Unable to load course materials right now. Please try again.';
      _status = StudentMaterialsStatus.error;
    } finally {
      _notifySafely();
    }
  }

  Future<void> setCourseFilter(String? courseId) async {
    _selectedCourseId = courseId;
    await _fetchMaterials();
  }

  Future<void> setSearchQuery(String query) async {
    _searchQuery = query;
    await _fetchMaterials();
  }

  Future<void> resetFilters() async {
    _selectedCourseId = null;
    _searchQuery = '';
    await _fetchMaterials();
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
