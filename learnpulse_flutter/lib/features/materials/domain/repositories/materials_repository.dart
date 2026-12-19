import '../models/extracted_content.dart';
import '../models/material_document.dart';
import '../models/picked_pdf_file.dart';
import '../models/student_material.dart';

/// Subject option under a course for upload classification when present.
class MaterialSubjectOption {
  const MaterialSubjectOption({
    required this.subjectId,
    required this.code,
    required this.title,
  });

  final String subjectId;
  final String code;
  final String title;
}

/// Course option available when uploading or filtering learning materials.
class MaterialCourseOption {
  const MaterialCourseOption({
    required this.courseId,
    required this.code,
    required this.title,
    required this.subject,
    this.subjectId,
    this.subjects = const [],
  });

  final String courseId;
  final String code;
  final String title;
  final String subject;
  final String? subjectId;
  final List<MaterialSubjectOption> subjects;
}

/// Short-lived signed PDF download metadata returned by `document.getDownloadUrl`.
class DocumentDownloadLink {
  const DocumentDownloadLink({
    required this.documentId,
    required this.url,
    required this.expiresInSeconds,
  });

  final String documentId;
  final String url;
  final int expiresInSeconds;
}

/// Snapshot returned for teacher materials management views.
class TeacherMaterialsOverview {
  const TeacherMaterialsOverview({
    required this.documents,
    required this.courses,
    required this.metrics,
    required this.isDevelopmentFixture,
    this.notice,
  });

  final List<MaterialDocument> documents;
  final List<MaterialCourseOption> courses;
  final MaterialsOverviewMetrics metrics;
  final bool isDevelopmentFixture;
  final String? notice;
}

/// Snapshot returned for student materials views.
class StudentMaterialsOverview {
  const StudentMaterialsOverview({
    required this.materials,
    required this.courses,
    required this.isDevelopmentFixture,
    this.notice,
  });

  final List<StudentMaterialItem> materials;
  final List<MaterialCourseOption> courses;
  final bool isDevelopmentFixture;
  final String? notice;
}

/// Repository abstraction separating Materials UI from data sources
/// (simulated local fixtures vs. Serverpod Document/Concept/Course RPCs).
abstract interface class MaterialsRepository {
  /// Maps to `course.getTeacherCourses()`, `document.getCourseDocuments(courseId)`,
  /// `course.getCourseSubjects(courseId)`, and `concept.getCourseConcepts(courseId, includeDrafts: true)`.
  Future<TeacherMaterialsOverview> getTeacherMaterials({
    String? courseId,
    String? subject,
    DocumentProcessingStage? stage,
    String? query,
  });

  /// Maps to `document.getDocumentStatus(documentId)` paired with cached/loaded metadata.
  Future<MaterialDocument> getDocumentDetail(String documentId);

  /// Executes SHA-256 checksum calculation -> `document.requestUpload` ->
  /// `FileUploader.uploadByteData` -> `document.finalizeUpload` ->
  /// bounded `document.getDocumentStatus` polling until terminal state.
  Stream<MaterialDocument> uploadAndProcessPdf({
    required PickedPdfFile file,
    required MaterialCourseOption course,
    String? subjectId,
    bool simulateUploadFailure = false,
  });

  /// Development-only retry stream; in production backend PDF ingestion failures
  /// cannot be retried via `finalizeUpload`.
  Stream<MaterialDocument> retryProcessing(String documentId);

  /// Triggers AI concept extraction (`concept.triggerExtraction(documentId)`)
  /// once per completed document (preventing duplicate concurrent/pending calls).
  Future<AiExtractionJobSummary> triggerConceptExtraction(String documentId);

  /// Maps to `document.deleteDocument(documentId)`.
  Future<void> deleteDocument(String documentId);

  /// Maps to `concept.getCourseConcepts(courseId, includeDrafts: true)` +
  /// `concept.getConceptGraph(courseId)`.
  Future<DocumentReviewBundle> getExtractedContentForReview(String documentId);

  /// Maps changed decisions/edits to `concept.reviewConcept(...)`.
  Future<DocumentReviewBundle> saveConceptReview({
    required String documentId,
    required List<ConceptDraftItem> updatedDrafts,
  });

  /// Maps to `course.getMyCourses()`, `document.getCourseDocuments(courseId)`,
  /// `concept.getCourseConcepts(courseId, includeDrafts: false)`, and
  /// `concept.getConceptGraph(courseId)`.
  Future<StudentMaterialsOverview> getStudentMaterials({
    String? courseId,
    String? query,
  });

  /// Maps to `document.getDownloadUrl(documentId)` returning a temporary signed URL.
  Future<DocumentDownloadLink> getDocumentDownloadUrl(String documentId);
}
