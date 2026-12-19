import 'dart:async';

import '../../domain/models/extracted_content.dart';
import '../../domain/models/material_document.dart';
import '../../domain/models/picked_pdf_file.dart';
import '../../domain/repositories/materials_repository.dart';
import '../fixtures/mock_materials_fixtures.dart';

/// Stateful in-memory development [MaterialsRepository] backed by
/// [MockMaterialsFixtures].
///
/// Simulates direct upload progress, 8-stage processing transitions, retry,
/// deletion, and teacher concept review saving without contacting a backend.
class MockMaterialsRepository implements MaterialsRepository {
  MockMaterialsRepository({
    this.stageDelay = const Duration(milliseconds: 120),
  }) : _courses = MockMaterialsFixtures.buildCourseOptions(),
       _documents = MockMaterialsFixtures.buildInitialDocuments(),
       _reviews = MockMaterialsFixtures.buildInitialReviews();

  final Duration stageDelay;
  final List<MaterialCourseOption> _courses;
  final List<MaterialDocument> _documents;
  final Map<String, DocumentReviewBundle> _reviews;
  int _uploadCounter = 0;

  @override
  Future<TeacherMaterialsOverview> getTeacherMaterials({
    String? courseId,
    String? subject,
    DocumentProcessingStage? stage,
    String? query,
  }) async {
    final allDocs = List<MaterialDocument>.unmodifiable(_documents);
    var filtered = List<MaterialDocument>.from(_documents);

    if (courseId != null) {
      filtered = filtered.where((d) => d.courseId == courseId).toList();
    }
    if (subject != null) {
      filtered = filtered.where((d) => d.subject == subject).toList();
    }
    if (stage != null) {
      filtered = filtered.where((d) => d.processingStage == stage).toList();
    }
    final normalizedQuery = query?.trim().toLowerCase() ?? '';
    if (normalizedQuery.isNotEmpty) {
      filtered = filtered.where((d) {
        return d.fileName.toLowerCase().contains(normalizedQuery) ||
            d.courseCode.toLowerCase().contains(normalizedQuery) ||
            d.courseTitle.toLowerCase().contains(normalizedQuery) ||
            d.subject.toLowerCase().contains(normalizedQuery);
      }).toList();
    }

    return TeacherMaterialsOverview(
      documents: filtered,
      courses: _courses,
      metrics: MaterialsOverviewMetrics.fromDocuments(allDocs),
      isDevelopmentFixture: true,
      notice:
          'Simulated Local Materials Workflow — Uploads, text extraction, and '
          'concept draft reviews operate on in-memory development fixtures until '
          'Serverpod Document endpoints are connected.',
    );
  }

  @override
  Future<MaterialDocument> getDocumentDetail(String documentId) async {
    return _documents.firstWhere(
      (d) => d.documentId == documentId,
      orElse: () => throw StateError('Document not found: $documentId'),
    );
  }

  @override
  Stream<MaterialDocument> uploadAndProcessPdf({
    required PickedPdfFile file,
    required MaterialCourseOption course,
    String? subjectId,
    bool simulateUploadFailure = false,
  }) async* {
    final validation = PdfValidator.validate(
      file,
      targetCourseId: course.courseId,
      existingDocuments: _documents,
    );
    if (!validation.isValid) {
      throw StateError(validation.errorMessage ?? 'Invalid PDF file.');
    }

    _uploadCounter += 1;
    final docId = 'doc-sim-$_uploadCounter';
    var doc = MaterialDocument(
      documentId: docId,
      fileName: file.fileName.trim(),
      fileType: 'PDF',
      byteSize: file.byteSize,
      courseId: course.courseId,
      courseCode: course.code,
      courseTitle: course.title,
      subject: course.subject,
      uploadedAt: DateTime.now(),
      processingStage: DocumentProcessingStage.documentSelected,
      extractionStatus: DocumentExtractionStatus.notStarted,
      isSimulatedLocal: true,
      uploadProgress: 0.0,
    );
    _documents.insert(0, doc);
    yield doc;

    await _pause();
    doc = doc.copyWith(processingStage: DocumentProcessingStage.uploadPending);
    _replaceDocument(doc);
    yield doc;

    for (final progress in [0.25, 0.6, 1.0]) {
      await _pause();
      doc = doc.copyWith(
        processingStage: DocumentProcessingStage.uploading,
        uploadProgress: progress,
      );
      _replaceDocument(doc);
      yield doc;
    }

    if (simulateUploadFailure) {
      await _pause();
      doc = doc.copyWith(
        processingStage: DocumentProcessingStage.failed,
        extractionStatus: DocumentExtractionStatus.failed,
        failureReason:
            'Simulated upload failure triggered in development workflow. Retry to resume processing.',
      );
      _replaceDocument(doc);
      yield doc;
      return;
    }

    yield* _runExtractionPipeline(doc);
  }

  @override
  Stream<MaterialDocument> retryProcessing(String documentId) async* {
    final existing = await getDocumentDetail(documentId);
    final reset = existing.copyWith(
      processingStage: DocumentProcessingStage.documentReceived,
      extractionStatus: DocumentExtractionStatus.extracting,
      uploadProgress: 1.0,
      clearFailureReason: true,
    );
    _replaceDocument(reset);
    yield reset;

    yield* _runExtractionPipeline(reset, skipReceived: true);
  }

  Stream<MaterialDocument> _runExtractionPipeline(
    MaterialDocument startDoc, {
    bool skipReceived = false,
  }) async* {
    var doc = startDoc;

    if (!skipReceived) {
      await _pause();
      doc = doc.copyWith(
        processingStage: DocumentProcessingStage.documentReceived,
        extractionStatus: DocumentExtractionStatus.extracting,
      );
      _replaceDocument(doc);
      yield doc;
    }

    await _pause();
    doc = doc.copyWith(
      processingStage: DocumentProcessingStage.textExtraction,
      extractionStatus: DocumentExtractionStatus.extracting,
      pageCount: doc.pageCount ?? 10,
    );
    _replaceDocument(doc);
    yield doc;

    await _pause();
    doc = doc.copyWith(
      processingStage: DocumentProcessingStage.conceptIdentification,
      extractionStatus: DocumentExtractionStatus.extracting,
    );
    _replaceDocument(doc);
    yield doc;

    final review =
        _reviews[doc.documentId] ??
        MockMaterialsFixtures.buildSimulatedUploadReview(doc);
    _reviews[doc.documentId] = review;

    await _pause();
    doc = doc.copyWith(
      processingStage: DocumentProcessingStage.extractionCompleted,
      extractionStatus: DocumentExtractionStatus.awaitingReview,
      identifiedConceptCount: review.conceptDrafts.length,
    );
    _replaceDocument(doc);
    yield doc;

    await _pause();
    doc = doc.copyWith(
      processingStage: DocumentProcessingStage.reviewRequired,
      extractionStatus: DocumentExtractionStatus.awaitingReview,
    );
    _replaceDocument(doc);
    yield doc;
  }

  @override
  Future<void> deleteDocument(String documentId) async {
    await _pause();
    _documents.removeWhere((d) => d.documentId == documentId);
    _reviews.remove(documentId);
  }

  @override
  Future<DocumentReviewBundle> getExtractedContentForReview(
    String documentId,
  ) async {
    await _pause();
    final existing = _reviews[documentId];
    if (existing != null) return existing;

    final doc = await getDocumentDetail(documentId);
    if (doc.processingStage == DocumentProcessingStage.failed) {
      throw StateError(
        doc.failureReason ??
            'Document extraction failed. Retry processing before reviewing.',
      );
    }

    final generated = MockMaterialsFixtures.buildSimulatedUploadReview(doc);
    _reviews[documentId] = generated;
    return generated;
  }

  @override
  Future<DocumentReviewBundle> saveConceptReview({
    required String documentId,
    required List<ConceptDraftItem> updatedDrafts,
  }) async {
    await _pause();
    final existing = await getExtractedContentForReview(documentId);
    final updatedBundle = DocumentReviewBundle(
      documentId: documentId,
      excerpts: existing.excerpts,
      conceptDrafts: List<ConceptDraftItem>.unmodifiable(updatedDrafts),
      isSimulatedFixture: true,
      lastReviewedAt: DateTime.now(),
    );
    _reviews[documentId] = updatedBundle;

    final approvedCount = updatedDrafts
        .where((c) => c.decision == ConceptDraftDecision.approved)
        .length;
    final hasPending = updatedDrafts.any(
      (c) => c.decision == ConceptDraftDecision.pending,
    );

    final doc = await getDocumentDetail(documentId);
    final updatedDoc = doc.copyWith(
      processingStage: hasPending
          ? DocumentProcessingStage.reviewRequired
          : DocumentProcessingStage.extractionCompleted,
      extractionStatus: hasPending
          ? DocumentExtractionStatus.awaitingReview
          : DocumentExtractionStatus.reviewedApproved,
      identifiedConceptCount: updatedDrafts.length,
      approvedConceptCount: approvedCount,
    );
    _replaceDocument(updatedDoc);

    return updatedBundle;
  }

  @override
  Future<StudentMaterialsOverview> getStudentMaterials({
    String? courseId,
    String? query,
  }) async {
    await _pause();
    final studentItems = _documents
        .where((d) => d.processingStage != DocumentProcessingStage.failed)
        .map(
          (doc) => MockMaterialsFixtures.toStudentMaterial(
            doc,
            _reviews[doc.documentId],
          ),
        )
        .where((item) {
          if (courseId != null && item.courseId != courseId) return false;
          final q = query?.trim().toLowerCase() ?? '';
          if (q.isEmpty) return true;
          return item.title.toLowerCase().contains(q) ||
              item.courseCode.toLowerCase().contains(q) ||
              item.courseTitle.toLowerCase().contains(q) ||
              item.approvedConceptLabels.any(
                (label) => label.toLowerCase().contains(q),
              );
        })
        .toList(growable: false);

    return StudentMaterialsOverview(
      materials: studentItems,
      courses: _courses,
      isDevelopmentFixture: true,
      notice:
          'Development Preview Materials — Displaying simulated course '
          'documents and excerpts until backend Document endpoints are connected.',
    );
  }

  @override
  Future<AiExtractionJobSummary> triggerConceptExtraction(
    String documentId,
  ) async {
    await _pause();
    final doc = await getDocumentDetail(documentId);
    final review = await getExtractedContentForReview(documentId);
    _reviews[documentId] = review;
    return AiExtractionJobSummary(
      jobId: 'mock-ai-job-$documentId',
      documentId: doc.documentId,
      status: AiExtractionStatus.completed,
      attemptCount: 1,
      completedAt: DateTime.now(),
    );
  }

  @override
  Future<DocumentDownloadLink> getDocumentDownloadUrl(String documentId) async {
    await _pause();
    final doc = await getDocumentDetail(documentId);
    return DocumentDownloadLink(
      documentId: doc.documentId,
      url:
          'https://demo-preview.learnpulse.invalid/documents/${doc.documentId}.pdf',
      expiresInSeconds: 300,
    );
  }

  void _replaceDocument(MaterialDocument updated) {
    final idx = _documents.indexWhere(
      (d) => d.documentId == updated.documentId,
    );
    if (idx >= 0) {
      _documents[idx] = updated;
    }
  }

  Future<void> _pause() async {
    if (stageDelay > Duration.zero) {
      await Future<void>.delayed(stageDelay);
    }
  }
}
