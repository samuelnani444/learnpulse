import 'package:learnpulse_client/learnpulse_client.dart';

import '../../domain/models/extracted_content.dart';
import '../../domain/models/material_document.dart';
import '../../domain/models/picked_pdf_file.dart';
import '../../domain/repositories/materials_repository.dart';

/// Production adapter skeleton for future Serverpod Document & Draft endpoints.
///
/// None of these endpoints exist in `learnpulse_client` yet. Once the backend
/// developer implements them in `learnpulse_server` (using private cloud
/// storage `FileUploader` and async `PdfIngestionFutureCall`), implement the
/// mappings here without changing Materials UI widgets.
class ServerpodMaterialsRepository implements MaterialsRepository {
  ServerpodMaterialsRepository(this.client);

  final Client client;

  Never _missingEndpoint(String endpointMethod) {
    throw UnimplementedError(
      'Serverpod endpoint "$endpointMethod" is not yet available in '
      'learnpulse_client. Coordinate backend schema and generation before '
      'enabling ServerpodMaterialsRepository.',
    );
  }

  @override
  Future<TeacherMaterialsOverview> getTeacherMaterials({
    String? courseId,
    String? subject,
    DocumentProcessingStage? stage,
    String? query,
  }) async {
    // Proposed: await client.document.listDocuments(...)
    _missingEndpoint('document.listDocuments(...)');
  }

  @override
  Future<MaterialDocument> getDocumentDetail(String documentId) async {
    // Proposed: await client.document.getDocumentDetails(documentId)
    _missingEndpoint('document.getDocumentDetails(documentId)');
  }

  @override
  Stream<MaterialDocument> uploadAndProcessPdf({
    required PickedPdfFile file,
    required MaterialCourseOption course,
    bool simulateUploadFailure = false,
  }) async* {
    // Proposed:
    // 1. final init = await client.document.requestDocumentUpload(...)
    // 2. await FileUploader(init.uploadDescription).upload(...)
    // 3. await client.document.finalizeDocumentUpload(init.documentId)
    // 4. Poll/stream document processing status
    _missingEndpoint(
      'document.requestDocumentUpload + FileUploader + document.finalizeDocumentUpload',
    );
  }

  @override
  Stream<MaterialDocument> retryProcessing(String documentId) async* {
    // Proposed: await client.document.retryProcessing(documentId)
    _missingEndpoint('document.retryProcessing(documentId)');
  }

  @override
  Future<void> deleteDocument(String documentId) async {
    // Proposed: await client.document.deleteDocument(documentId)
    _missingEndpoint('document.deleteDocument(documentId)');
  }

  @override
  Future<DocumentReviewBundle> getExtractedContentForReview(
    String documentId,
  ) async {
    // Proposed: await client.document.getExtractedContent(documentId)
    _missingEndpoint('document.getExtractedContent(documentId)');
  }

  @override
  Future<DocumentReviewBundle> saveConceptReview({
    required String documentId,
    required List<ConceptDraftItem> updatedDrafts,
  }) async {
    // Proposed: await client.conceptDraft.saveReview(documentId, updatedDrafts)
    _missingEndpoint('conceptDraft.saveReview(documentId, decisions)');
  }

  @override
  Future<StudentMaterialsOverview> getStudentMaterials({
    String? courseId,
    String? query,
  }) async {
    // Proposed: await client.studentMaterials.listCourseMaterials(...)
    _missingEndpoint('studentMaterials.listCourseMaterials(...)');
  }
}
