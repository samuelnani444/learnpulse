import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../data/services/pdf_download_launcher.dart';
import '../../data/services/pdf_file_picker.dart';
import '../../domain/models/extracted_content.dart';
import '../../domain/models/material_document.dart';
import '../../domain/models/materials_error.dart';
import '../../domain/models/picked_pdf_file.dart';
import '../../domain/repositories/materials_repository.dart';

/// Lifecycle states for the Teacher Materials screen.
enum TeacherMaterialsStatus {
  initial,
  loading,
  loaded,
  empty,
  error,
}

typedef PdfPickerCallback = Future<PickedPdfFile?> Function();
typedef SignedUrlOpener = Future<bool> Function(String url);

/// Manages Teacher Materials listing, filters, PDF selection/validation,
/// upload & ingestion tracking, AI concept extraction triggering, deletion,
/// signed downloads, and teacher concept review.
class TeacherMaterialsController extends ChangeNotifier {
  TeacherMaterialsController({
    required this.repository,
    PdfPickerCallback? pdfPicker,
    SignedUrlOpener? urlOpener,
  }) : _pdfPicker = pdfPicker ?? PdfFilePicker.pickPdf,
       _urlOpener = urlOpener ?? PdfDownloadLauncher.openSignedUrl;

  final MaterialsRepository repository;
  final PdfPickerCallback _pdfPicker;
  final SignedUrlOpener _urlOpener;

  TeacherMaterialsStatus _status = TeacherMaterialsStatus.initial;
  List<MaterialDocument> _documents = const [];
  List<MaterialCourseOption> _courses = const [];
  MaterialsOverviewMetrics _metrics = const MaterialsOverviewMetrics(
    totalDocuments: 0,
    processedDocuments: 0,
    processingDocuments: 0,
    reviewRequiredDocuments: 0,
  );
  bool _isDevelopmentFixture = true;
  String? _notice;
  String? _errorMessage;

  // Filters
  String? _courseFilterId;
  String? _subjectFilter;
  DocumentProcessingStage? _stageFilter;
  String _searchQuery = '';

  // Upload & processing state
  PickedPdfFile? _selectedFile;
  String? _uploadTargetCourseId;
  String? _uploadTargetSubjectId;
  String? _uploadValidationError;
  String? _uploadFeedback;
  MaterialDocument? _activeUploadDocument;
  bool _isUploading = false;
  bool _simulateUploadFailure = false;
  StreamSubscription<MaterialDocument>? _uploadSubscription;

  // Extraction, detail, download & review state
  MaterialDocument? _selectedDocument;
  DocumentReviewBundle? _reviewBundle;
  List<ConceptDraftItem> _editableDrafts = const [];
  bool _isLoadingReview = false;
  bool _isSavingReview = false;
  bool _isTriggeringExtraction = false;
  bool _isDownloadingDocument = false;
  String? _reviewError;
  String? _reviewFeedback;
  DocumentDownloadLink? _lastDownloadLink;

  int _reloadSequence = 0;
  int _reviewSequence = 0;
  bool _isDeleting = false;
  bool _isDisposed = false;

  TeacherMaterialsStatus get status => _status;
  List<MaterialDocument> get documents => _documents;
  List<MaterialCourseOption> get courses => _courses;
  MaterialsOverviewMetrics get metrics => _metrics;
  bool get isDevelopmentFixture => _isDevelopmentFixture;
  String? get notice => _notice;
  String? get errorMessage => _errorMessage;

  String? get courseFilterId => _courseFilterId;
  String? get subjectFilter => _subjectFilter;
  DocumentProcessingStage? get stageFilter => _stageFilter;
  String get searchQuery => _searchQuery;

  List<String> get availableSubjects {
    final subjects = <String>{};
    for (final course in _courses) {
      if (course.subjects.isNotEmpty) {
        subjects.addAll(course.subjects.map((s) => s.title));
      } else {
        subjects.add(course.subject);
      }
    }
    return subjects.toList()..sort();
  }

  PickedPdfFile? get selectedFile => _selectedFile;
  String? get uploadTargetCourseId =>
      _uploadTargetCourseId ?? _courses.firstOrNull?.courseId;

  MaterialCourseOption? get uploadTargetCourse =>
      _courses.where((c) => c.courseId == uploadTargetCourseId).firstOrNull;

  String? get uploadTargetSubjectId {
    final course = uploadTargetCourse;
    if (course == null || course.subjects.isEmpty) return null;
    if (_uploadTargetSubjectId != null &&
        course.subjects.any((s) => s.subjectId == _uploadTargetSubjectId)) {
      return _uploadTargetSubjectId;
    }
    return null;
  }

  String? get uploadValidationError => _uploadValidationError;
  String? get uploadFeedback => _uploadFeedback;
  MaterialDocument? get activeUploadDocument => _activeUploadDocument;
  bool get isUploading => _isUploading;
  bool get simulateUploadFailure => _simulateUploadFailure;

  MaterialDocument? get selectedDocument => _selectedDocument;
  DocumentReviewBundle? get reviewBundle => _reviewBundle;
  List<ConceptDraftItem> get editableDrafts => _editableDrafts;
  bool get isLoadingReview => _isLoadingReview;
  bool get isSavingReview => _isSavingReview;
  bool get isTriggeringExtraction => _isTriggeringExtraction;
  bool get isDownloadingDocument => _isDownloadingDocument;
  String? get reviewError => _reviewError;
  String? get reviewFeedback => _reviewFeedback;
  DocumentDownloadLink? get lastDownloadLink => _lastDownloadLink;
  bool get isDeleting => _isDeleting;
  bool get hasActiveListeners => hasListeners;
  bool get isDisposed => _isDisposed;

  Future<void> load() async {
    if (_status == TeacherMaterialsStatus.loading) return;
    _status = TeacherMaterialsStatus.loading;
    _errorMessage = null;
    _notifySafely();

    await _reloadDocuments(setStatus: true);
  }

  Future<void> _reloadDocuments({bool setStatus = false}) async {
    final seq = ++_reloadSequence;
    try {
      final result = await repository.getTeacherMaterials(
        courseId: _courseFilterId,
        subject: _subjectFilter,
        stage: _stageFilter,
        query: _searchQuery,
      );
      if (_isDisposed || seq != _reloadSequence) return;

      _documents = result.documents;
      _courses = result.courses;
      _metrics = result.metrics;
      _isDevelopmentFixture = result.isDevelopmentFixture;
      _notice = result.notice;
      if (_uploadTargetCourseId == null ||
          !_courses.any((c) => c.courseId == _uploadTargetCourseId)) {
        _uploadTargetCourseId = _courses.firstOrNull?.courseId;
        _uploadTargetSubjectId = null;
      }
      _errorMessage = null;

      if (_selectedDocument != null) {
        final refreshed = _documents
            .where((d) => d.documentId == _selectedDocument!.documentId)
            .firstOrNull;
        if (refreshed != null) {
          _selectedDocument = refreshed;
        }
      }

      if (setStatus || _status != TeacherMaterialsStatus.error) {
        final noFiltersActive =
            _courseFilterId == null &&
            _subjectFilter == null &&
            _stageFilter == null &&
            _searchQuery.trim().isEmpty;
        _status = (_documents.isEmpty && noFiltersActive)
            ? TeacherMaterialsStatus.empty
            : TeacherMaterialsStatus.loaded;
      }
    } catch (error) {
      if (_isDisposed || seq != _reloadSequence) return;
      _errorMessage = _toSafeMessage(error);
      _status = TeacherMaterialsStatus.error;
    } finally {
      if (!_isDisposed && seq == _reloadSequence) {
        _notifySafely();
      }
    }
  }

  Future<void> setSearchQuery(String query) async {
    _searchQuery = query;
    await _reloadDocuments();
  }

  Future<void> setCourseFilter(String? courseId) async {
    _courseFilterId = courseId;
    await _reloadDocuments();
  }

  Future<void> setSubjectFilter(String? subject) async {
    _subjectFilter = subject;
    await _reloadDocuments();
  }

  Future<void> setStageFilter(DocumentProcessingStage? stage) async {
    _stageFilter = stage;
    await _reloadDocuments();
  }

  Future<void> resetFilters() async {
    _courseFilterId = null;
    _subjectFilter = null;
    _stageFilter = null;
    _searchQuery = '';
    await _reloadDocuments();
  }

  void setUploadTargetCourse(String? courseId) {
    _uploadTargetCourseId = courseId;
    _uploadTargetSubjectId = null;
    if (_selectedFile != null) {
      _validateSelectedFile();
    } else {
      _notifySafely();
    }
  }

  void setUploadTargetSubject(String? subjectId) {
    _uploadTargetSubjectId = subjectId;
    _notifySafely();
  }

  void setSimulateUploadFailure(bool value) {
    _simulateUploadFailure = value;
    _notifySafely();
  }

  /// Opens the platform PDF file picker and validates the selected file.
  Future<void> pickPdfFromDevice() async {
    if (_isUploading) return;
    _uploadValidationError = null;
    _uploadFeedback = null;
    _notifySafely();

    try {
      final picked = await _pdfPicker();
      if (_isDisposed || picked == null) return;
      selectFileForUpload(picked);
    } catch (_) {
      if (_isDisposed) return;
      _uploadValidationError = 'Could not read the selected file from browser.';
      _notifySafely();
    }
  }

  /// Loads a valid local sample PDF byte buffer for offline demo workflows.
  void loadSamplePdfFixture() {
    if (_isUploading) return;
    final sampleContent =
        '%PDF-1.4\n% LearnPulse simulated development fixture\n';
    final bytes = Uint8List.fromList(utf8.encode(sampleContent));
    final timestamp = DateTime.now().millisecondsSinceEpoch % 10000;
    selectFileForUpload(
      PickedPdfFile(
        fileName: 'Lecture_Notes_Sample_$timestamp.pdf',
        bytes: bytes,
        mimeType: 'application/pdf',
      ),
    );
  }

  /// Validates [file] against PDF signature, `.pdf` extension, 10 MB limit,
  /// and duplicate detection for the selected target course.
  void selectFileForUpload(PickedPdfFile file) {
    _selectedFile = file;
    _uploadFeedback = null;
    _validateSelectedFile();
  }

  void clearSelectedFile() {
    _selectedFile = null;
    _uploadValidationError = null;
    _uploadFeedback = null;
    _notifySafely();
  }

  bool _validateSelectedFile() {
    final file = _selectedFile;
    final targetCourse = uploadTargetCourse;
    if (file == null || targetCourse == null) {
      _uploadValidationError = 'Select a target course and PDF file.';
      _notifySafely();
      return false;
    }

    final result = PdfValidator.validate(
      file,
      targetCourseId: targetCourse.courseId,
      existingDocuments: _documents,
    );
    _uploadValidationError = result.isValid ? null : result.errorMessage;
    _notifySafely();
    return result.isValid;
  }

  /// Starts upload and processing tracking for the selected PDF.
  Future<void> startUploadAndProcessing() async {
    if (_isUploading) return;
    if (!_validateSelectedFile()) return;

    final file = _selectedFile!;
    final course = uploadTargetCourse;
    if (course == null) return;

    _isUploading = true;
    _uploadValidationError = null;
    _uploadFeedback = null;
    _notifySafely();

    await _uploadSubscription?.cancel();
    final completer = Completer<void>();

    _uploadSubscription = repository
        .uploadAndProcessPdf(
          file: file,
          course: course,
          subjectId: uploadTargetSubjectId,
          simulateUploadFailure:
              _isDevelopmentFixture && _simulateUploadFailure,
        )
        .listen(
          (docSnapshot) async {
            if (_isDisposed) return;
            _activeUploadDocument = docSnapshot;
            _selectedDocument = docSnapshot;
            if (_isDevelopmentFixture) {
              await _reloadDocuments();
            } else {
              _notifySafely();
            }
          },
          onError: (Object error) {
            if (_isDisposed) return;
            _uploadValidationError = _toSafeMessage(error);
            _isUploading = false;
            _notifySafely();
            if (!completer.isCompleted) completer.complete();
          },
          onDone: () async {
            if (_isDisposed) return;
            _isUploading = false;
            final finalDoc = _activeUploadDocument;
            if (finalDoc != null &&
                finalDoc.processingStage == DocumentProcessingStage.failed) {
              _uploadValidationError =
                  finalDoc.failureReason ?? 'PDF processing failed.';
            } else if (finalDoc != null) {
              _uploadFeedback = finalDoc.isSimulatedLocal
                  ? 'Simulated upload & extraction finished for "${finalDoc.fileName}". Ready for review.'
                  : 'Uploaded and processed "${finalDoc.fileName}". Trigger AI concept extraction or inspect details below.';
              _selectedFile = null;
              if (!finalDoc.isSimulatedLocal) {
                await _reloadDocuments(setStatus: true);
                final refreshed = _documents
                    .where((d) => d.documentId == finalDoc.documentId)
                    .firstOrNull;
                await openDocumentForReview(refreshed ?? finalDoc);
              } else {
                await openDocumentForReview(finalDoc);
              }
            }
            _notifySafely();
            if (!completer.isCompleted) completer.complete();
          },
        );

    return completer.future;
  }

  /// Retries processing for a failed simulated document (unavailable in prod).
  Future<void> retryDocument(MaterialDocument doc) async {
    if (_isUploading) return;
    if (!doc.supportsProcessingRetry) {
      _reviewError =
          'Failed PDF ingestion cannot be retried on the backend. Delete the failed document and upload a valid PDF.';
      _notifySafely();
      return;
    }

    _isUploading = true;
    _uploadValidationError = null;
    _uploadFeedback = null;
    _selectedDocument = doc;
    _notifySafely();

    await _uploadSubscription?.cancel();
    final completer = Completer<void>();

    _uploadSubscription = repository
        .retryProcessing(doc.documentId)
        .listen(
          (snapshot) async {
            if (_isDisposed) return;
            _activeUploadDocument = snapshot;
            _selectedDocument = snapshot;
            await _reloadDocuments();
          },
          onError: (Object error) {
            if (_isDisposed) return;
            _uploadValidationError = _toSafeMessage(error);
            _isUploading = false;
            _notifySafely();
            if (!completer.isCompleted) completer.complete();
          },
          onDone: () async {
            if (_isDisposed) return;
            _isUploading = false;
            final finalDoc = _activeUploadDocument;
            if (finalDoc != null &&
                finalDoc.processingStage != DocumentProcessingStage.failed) {
              _uploadFeedback =
                  'Simulated retry succeeded for "${finalDoc.fileName}".';
              await openDocumentForReview(finalDoc);
            }
            _notifySafely();
            if (!completer.isCompleted) completer.complete();
          },
        );

    return completer.future;
  }

  /// Explicitly triggers backend AI concept extraction once for a completed PDF.
  Future<void> triggerConceptExtraction(MaterialDocument doc) async {
    if (_isTriggeringExtraction) return;
    final currentJob = doc.aiExtractionJob;
    if (currentJob != null && currentJob.status != AiExtractionStatus.failed) {
      return;
    }

    _isTriggeringExtraction = true;
    _reviewError = null;
    _reviewFeedback = null;
    _notifySafely();

    try {
      final job = await repository.triggerConceptExtraction(doc.documentId);
      if (_isDisposed) return;

      final nextStage = job.isInFlight
          ? DocumentProcessingStage.conceptIdentification
          : DocumentProcessingStage.extractionCompleted;
      final nextExtraction = job.isInFlight
          ? DocumentExtractionStatus.extracting
          : (job.status == AiExtractionStatus.failed
                ? DocumentExtractionStatus.failed
                : doc.extractionStatus);

      final updated = doc.copyWith(
        processingStage: nextStage,
        extractionStatus: nextExtraction,
        aiExtractionJob: job,
        failureReason: job.errorMessage,
        clearFailureReason: job.errorMessage == null,
      );
      if (_selectedDocument?.documentId == doc.documentId) {
        _selectedDocument = updated;
      }
      _documents = [
        for (final item in _documents)
          if (item.documentId == doc.documentId) updated else item,
      ];

      _reviewFeedback = switch (job.status) {
        AiExtractionStatus.pending =>
          'AI concept extraction queued (Job ${job.jobId}). Use Refresh later to load extracted concept drafts.',
        AiExtractionStatus.running =>
          'AI concept extraction is running. Use Refresh later to check draft concepts.',
        AiExtractionStatus.completed => 'AI concept extraction completed.',
        AiExtractionStatus.failed => null,
        AiExtractionStatus.notRequested => null,
      };
      if (job.status == AiExtractionStatus.failed) {
        _reviewError =
            job.errorMessage ?? 'AI concept extraction failed on the server.';
      } else if (job.status == AiExtractionStatus.completed) {
        await openDocumentForReview(updated);
      }
    } catch (error) {
      if (_isDisposed) return;
      _reviewError = _toSafeMessage(error);
    } finally {
      _isTriggeringExtraction = false;
      _notifySafely();
    }
  }

  Future<void> openSignedDownload(MaterialDocument doc) async {
    if (_isDownloadingDocument) return;
    _isDownloadingDocument = true;
    _reviewError = null;
    _notifySafely();

    try {
      final link = await repository.getDocumentDownloadUrl(doc.documentId);
      if (_isDisposed) return;
      _lastDownloadLink = link;
      final opened = await _urlOpener(link.url);
      if (_isDisposed) return;
      if (!opened) {
        _reviewFeedback =
            'Temporary download link ready (expires in ${link.expiresInSeconds}s): ${link.url}';
      }
    } catch (error) {
      if (_isDisposed) return;
      _reviewError = _toSafeMessage(error);
    } finally {
      _isDownloadingDocument = false;
      _notifySafely();
    }
  }

  Future<void> deleteDocument(MaterialDocument doc) async {
    if (_isDeleting) return;
    _isDeleting = true;
    _notifySafely();

    try {
      await repository.deleteDocument(doc.documentId);
      if (_isDisposed) return;

      if (_selectedDocument?.documentId == doc.documentId) {
        _selectedDocument = null;
        _reviewBundle = null;
        _editableDrafts = const [];
      }
      if (_activeUploadDocument?.documentId == doc.documentId) {
        _activeUploadDocument = null;
      }
      await _reloadDocuments(setStatus: true);
    } catch (error) {
      if (_isDisposed) return;
      _errorMessage = _toSafeMessage(error);
    } finally {
      _isDeleting = false;
      _notifySafely();
    }
  }

  Future<void> openDocumentForReview(MaterialDocument doc) async {
    final seq = ++_reviewSequence;
    _selectedDocument = doc;
    _reviewError = null;
    _reviewFeedback = null;
    _reviewBundle = null;
    _editableDrafts = const [];

    if (doc.processingStage == DocumentProcessingStage.failed ||
        doc.processingStage.stepNumber <
            DocumentProcessingStage.extractionCompleted.stepNumber) {
      _notifySafely();
      return;
    }

    _isLoadingReview = true;
    _notifySafely();

    try {
      final bundle = await repository.getExtractedContentForReview(
        doc.documentId,
      );
      if (_isDisposed || seq != _reviewSequence) return;
      _reviewBundle = bundle;
      _editableDrafts = List<ConceptDraftItem>.from(bundle.conceptDrafts);
    } catch (error) {
      if (_isDisposed || seq != _reviewSequence) return;
      _reviewError = _toSafeMessage(error);
    } finally {
      if (!_isDisposed && seq == _reviewSequence) {
        _isLoadingReview = false;
        _notifySafely();
      }
    }
  }

  void updateDraftConcept(
    String draftId, {
    String? label,
    String? learningObjective,
    ConceptDraftDecision? decision,
    ConceptDifficulty? difficulty,
  }) {
    _editableDrafts = [
      for (final item in _editableDrafts)
        if (item.draftId == draftId)
          item.copyWith(
            label: label,
            learningObjective: learningObjective,
            decision: decision,
            difficulty: difficulty,
          )
        else
          item,
    ];
    _reviewFeedback = null;
    _notifySafely();
  }

  Future<void> saveReview() async {
    final doc = _selectedDocument;
    if (doc == null || _isSavingReview) return;

    _isSavingReview = true;
    _reviewError = null;
    _reviewFeedback = null;
    _notifySafely();

    try {
      final saved = await repository.saveConceptReview(
        documentId: doc.documentId,
        updatedDrafts: _editableDrafts,
      );
      if (_isDisposed) return;
      _reviewBundle = saved;
      _editableDrafts = List<ConceptDraftItem>.from(saved.conceptDrafts);
      _reviewFeedback = doc.isSimulatedLocal
          ? 'Saved concept review decisions in local development state.'
          : 'Saved concept review decisions to LearnPulse backend.';
      await _reloadDocuments();
    } catch (error) {
      if (_isDisposed) return;
      _reviewError = _toSafeMessage(error);
    } finally {
      _isSavingReview = false;
      _notifySafely();
    }
  }

  String _toSafeMessage(Object error) {
    if (error is MaterialsRepositoryException) {
      return error.userMessage;
    }
    if (error is UnimplementedError) {
      return error.message ??
          'Required materials backend endpoint is not yet connected.';
    }
    if (error is StateError) {
      return error.message;
    }
    return 'Unable to complete materials operation right now. Please try again.';
  }

  void _notifySafely() {
    if (!_isDisposed) notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _uploadSubscription?.cancel();
    super.dispose();
  }
}
