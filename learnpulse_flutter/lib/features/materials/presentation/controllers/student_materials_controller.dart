import 'package:flutter/foundation.dart';

import '../../data/services/pdf_download_launcher.dart';
import '../../domain/models/materials_error.dart';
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

typedef StudentUrlOpener = Future<bool> Function(String url);

/// Manages student-facing course material browsing, search, filtering, and
/// authorized signed PDF downloads.
class StudentMaterialsController extends ChangeNotifier {
  StudentMaterialsController({
    required this.repository,
    StudentUrlOpener? urlOpener,
  }) : _urlOpener = urlOpener ?? PdfDownloadLauncher.openSignedUrl;

  final MaterialsRepository repository;
  final StudentUrlOpener _urlOpener;

  StudentMaterialsStatus _status = StudentMaterialsStatus.initial;
  List<StudentMaterialItem> _materials = const [];
  List<MaterialCourseOption> _courses = const [];
  bool _isDevelopmentFixture = true;
  String? _notice;
  String? _errorMessage;

  String? _selectedCourseId;
  String _searchQuery = '';
  String? _downloadingDocumentId;
  String? _downloadError;
  DocumentDownloadLink? _lastDownloadLink;
  String? _downloadFeedback;

  int _fetchSequence = 0;
  bool _isDisposed = false;

  StudentMaterialsStatus get status => _status;
  List<StudentMaterialItem> get materials => _materials;
  List<MaterialCourseOption> get courses => _courses;
  bool get isDevelopmentFixture => _isDevelopmentFixture;
  String? get notice => _notice;
  String? get errorMessage => _errorMessage;
  String? get selectedCourseId => _selectedCourseId;
  String get searchQuery => _searchQuery;
  String? get downloadingDocumentId => _downloadingDocumentId;
  String? get downloadError => _downloadError;
  DocumentDownloadLink? get lastDownloadLink => _lastDownloadLink;
  String? get downloadFeedback => _downloadFeedback;
  bool get hasActiveListeners => hasListeners;
  bool get isDisposed => _isDisposed;

  Future<void> load() async {
    if (_status == StudentMaterialsStatus.loading) return;
    _status = StudentMaterialsStatus.loading;
    _errorMessage = null;
    _downloadError = null;
    _downloadFeedback = null;
    _notifySafely();

    await _fetchMaterials(setInitialEmpty: true);
  }

  Future<void> _fetchMaterials({bool setInitialEmpty = false}) async {
    final seq = ++_fetchSequence;
    try {
      final result = await repository.getStudentMaterials(
        courseId: _selectedCourseId,
        query: _searchQuery,
      );
      if (_isDisposed || seq != _fetchSequence) return;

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
      if (_isDisposed || seq != _fetchSequence) return;
      _errorMessage = _toSafeMessage(error);
      _status = StudentMaterialsStatus.error;
    } finally {
      if (!_isDisposed && seq == _fetchSequence) {
        _notifySafely();
      }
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

  /// Requests a short-lived signed download URL for an authorized completed PDF.
  Future<DocumentDownloadLink?> downloadMaterial(
    StudentMaterialItem item,
  ) async {
    if (_downloadingDocumentId != null) return null;
    _downloadingDocumentId = item.documentId;
    _downloadError = null;
    _downloadFeedback = null;
    _notifySafely();

    try {
      final link = await repository.getDocumentDownloadUrl(item.documentId);
      if (_isDisposed) return null;
      _lastDownloadLink = link;
      final opened = await _urlOpener(link.url);
      if (_isDisposed) return link;
      if (!opened) {
        _downloadFeedback =
            'Signed PDF download link ready (expires in ${link.expiresInSeconds}s).';
      }
      return link;
    } catch (error) {
      if (_isDisposed) return null;
      _downloadError = _toSafeMessage(error);
      return null;
    } finally {
      _downloadingDocumentId = null;
      _notifySafely();
    }
  }

  String _toSafeMessage(Object error) {
    if (error is MaterialsRepositoryException) {
      return error.userMessage;
    }
    if (error is UnimplementedError) {
      return error.message ??
          'Required student materials endpoint is not yet connected.';
    }
    return 'Unable to load course materials right now. Please try again.';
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
