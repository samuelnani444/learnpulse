import 'package:flutter/foundation.dart';

/// Eight-stage asynchronous PDF ingestion & AI extraction workflow, plus failure.
enum DocumentProcessingStage {
  documentSelected(stepNumber: 1, label: 'Document selected'),
  uploadPending(stepNumber: 2, label: 'Upload pending'),
  uploading(stepNumber: 3, label: 'Uploading'),
  documentReceived(stepNumber: 4, label: 'Document received'),
  textExtraction(stepNumber: 5, label: 'Text extraction'),
  conceptIdentification(stepNumber: 6, label: 'Concept identification'),
  extractionCompleted(stepNumber: 7, label: 'Extraction completed'),
  reviewRequired(stepNumber: 8, label: 'Review required'),
  failed(stepNumber: 0, label: 'Failed');

  const DocumentProcessingStage({
    required this.stepNumber,
    required this.label,
  });

  final int stepNumber;
  final String label;

  static const List<DocumentProcessingStage> pipelineOrder = [
    documentSelected,
    uploadPending,
    uploading,
    documentReceived,
    textExtraction,
    conceptIdentification,
    extractionCompleted,
    reviewRequired,
  ];
}

/// High-level extraction and teacher-review status of a document.
enum DocumentExtractionStatus {
  notStarted('Not started'),
  extracting('Extracting'),
  awaitingReview('Awaiting teacher review'),
  reviewedApproved('Reviewed & approved'),
  failed('Extraction failed');

  const DocumentExtractionStatus(this.label);

  final String label;
}

/// Represents a course learning material document managed by a teacher.
@immutable
class MaterialDocument {
  const MaterialDocument({
    required this.documentId,
    required this.fileName,
    required this.fileType,
    required this.byteSize,
    required this.courseId,
    required this.courseCode,
    required this.courseTitle,
    required this.subject,
    required this.uploadedAt,
    required this.processingStage,
    required this.extractionStatus,
    required this.isSimulatedLocal,
    this.pageCount,
    this.uploadProgress = 1.0,
    this.identifiedConceptCount = 0,
    this.approvedConceptCount = 0,
    this.failureReason,
  });

  final String documentId;
  final String fileName;
  final String fileType;
  final int byteSize;
  final String courseId;
  final String courseCode;
  final String courseTitle;
  final String subject;
  final DateTime uploadedAt;
  final DocumentProcessingStage processingStage;
  final DocumentExtractionStatus extractionStatus;
  final bool isSimulatedLocal;
  final int? pageCount;
  final double uploadProgress;
  final int identifiedConceptCount;
  final int approvedConceptCount;
  final String? failureReason;

  String get formattedSize {
    if (byteSize < 1024) return '$byteSize B';
    final kb = byteSize / 1024;
    if (kb < 1024) return '${kb.toStringAsFixed(1)} KB';
    final mb = kb / 1024;
    return '${mb.toStringAsFixed(2)} MB';
  }

  MaterialDocument copyWith({
    DocumentProcessingStage? processingStage,
    DocumentExtractionStatus? extractionStatus,
    int? pageCount,
    double? uploadProgress,
    int? identifiedConceptCount,
    int? approvedConceptCount,
    String? failureReason,
    bool clearFailureReason = false,
  }) {
    return MaterialDocument(
      documentId: documentId,
      fileName: fileName,
      fileType: fileType,
      byteSize: byteSize,
      courseId: courseId,
      courseCode: courseCode,
      courseTitle: courseTitle,
      subject: subject,
      uploadedAt: uploadedAt,
      processingStage: processingStage ?? this.processingStage,
      extractionStatus: extractionStatus ?? this.extractionStatus,
      isSimulatedLocal: isSimulatedLocal,
      pageCount: pageCount ?? this.pageCount,
      uploadProgress: uploadProgress ?? this.uploadProgress,
      identifiedConceptCount:
          identifiedConceptCount ?? this.identifiedConceptCount,
      approvedConceptCount: approvedConceptCount ?? this.approvedConceptCount,
      failureReason: clearFailureReason
          ? null
          : (failureReason ?? this.failureReason),
    );
  }
}

/// Overview counts for Teacher Materials KPIs.
@immutable
class MaterialsOverviewMetrics {
  const MaterialsOverviewMetrics({
    required this.totalDocuments,
    required this.processedDocuments,
    required this.processingDocuments,
    required this.reviewRequiredDocuments,
  });

  final int totalDocuments;
  final int processedDocuments;
  final int processingDocuments;
  final int reviewRequiredDocuments;

  factory MaterialsOverviewMetrics.fromDocuments(
    List<MaterialDocument> documents,
  ) {
    var processed = 0;
    var processing = 0;
    var reviewRequired = 0;

    for (final doc in documents) {
      if (doc.extractionStatus == DocumentExtractionStatus.reviewedApproved ||
          doc.processingStage == DocumentProcessingStage.extractionCompleted) {
        processed += 1;
      }
      if (doc.processingStage == DocumentProcessingStage.reviewRequired ||
          doc.extractionStatus == DocumentExtractionStatus.awaitingReview) {
        reviewRequired += 1;
      }
      if (doc.processingStage == DocumentProcessingStage.documentSelected ||
          doc.processingStage == DocumentProcessingStage.uploadPending ||
          doc.processingStage == DocumentProcessingStage.uploading ||
          doc.processingStage == DocumentProcessingStage.documentReceived ||
          doc.processingStage == DocumentProcessingStage.textExtraction ||
          doc.processingStage ==
              DocumentProcessingStage.conceptIdentification) {
        processing += 1;
      }
    }

    return MaterialsOverviewMetrics(
      totalDocuments: documents.length,
      processedDocuments: processed,
      processingDocuments: processing,
      reviewRequiredDocuments: reviewRequired,
    );
  }
}
