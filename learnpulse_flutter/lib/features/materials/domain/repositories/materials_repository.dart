import '../models/extracted_content.dart';
import '../models/material_document.dart';
import '../models/picked_pdf_file.dart';
import '../models/student_material.dart';

/// Course option available when uploading or filtering learning materials.
class MaterialCourseOption {
  const MaterialCourseOption({
    required this.courseId,
    required this.code,
    required this.title,
    required this.subject,
  });

  final String courseId;
  final String code;
  final String title;
  final String subject;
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
/// (simulated local fixtures vs. future Serverpod Document/Draft endpoints).
abstract interface class MaterialsRepository {
  /// Maps to proposed `document.listDocuments({courseId, query, status})`.
  Future<TeacherMaterialsOverview> getTeacherMaterials({
    String? courseId,
    String? subject,
    DocumentProcessingStage? stage,
    String? query,
  });

  /// Maps to proposed `document.getDocumentDetails(documentId)`.
  Future<MaterialDocument> getDocumentDetail(String documentId);

  /// Maps to proposed direct upload (`requestDocumentUpload` + `FileUploader`
  /// + `finalizeDocumentUpload`). In development, emits simulated upload and
  /// 8-stage pipeline progress snapshots without claiming server persistence.
  Stream<MaterialDocument> uploadAndProcessPdf({
    required PickedPdfFile file,
    required MaterialCourseOption course,
    bool simulateUploadFailure = false,
  });

  /// Maps to proposed `document.retryProcessing(documentId)`.
  Stream<MaterialDocument> retryProcessing(String documentId);

  /// Maps to proposed `document.deleteDocument(documentId)`.
  Future<void> deleteDocument(String documentId);

  /// Maps to proposed `document.getExtractedContent(documentId)` +
  /// `conceptDraft.listForDocument(documentId)`.
  Future<DocumentReviewBundle> getExtractedContentForReview(String documentId);

  /// Maps to proposed `conceptDraft.saveReview(documentId, decisions)`.
  Future<DocumentReviewBundle> saveConceptReview({
    required String documentId,
    required List<ConceptDraftItem> updatedDrafts,
  });

  /// Maps to proposed `studentMaterials.listCourseMaterials({courseId, query})`.
  Future<StudentMaterialsOverview> getStudentMaterials({
    String? courseId,
    String? query,
  });
}
