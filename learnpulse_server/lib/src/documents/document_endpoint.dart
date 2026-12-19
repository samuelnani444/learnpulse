import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../courses/course_validator.dart';
import '../generated/protocol.dart';
import 'document_service.dart';

/// Authenticated endpoint for secure course PDF uploads, status tracking,
/// private temporary downloads, and deletion.
class DocumentEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<DocumentUploadTicketDto> requestUpload(
    Session session, {
    required String courseId,
    String? subjectId,
    required String fileName,
    required int byteSize,
    required String sha256Hex,
  }) async {
    final teacherId = _requireAuthUserId(session);
    final parsedCourseId = _parseUuid(courseId, fieldName: 'Course ID');
    final parsedSubjectId = subjectId == null
        ? null
        : _parseUuid(subjectId, fieldName: 'Subject ID');

    return DocumentService.instance.requestUpload(
      session,
      teacherAuthUserId: teacherId,
      courseId: parsedCourseId,
      subjectId: parsedSubjectId,
      fileName: fileName,
      byteSize: byteSize,
      sha256Hex: sha256Hex,
    );
  }

  Future<DocumentStatusDto> finalizeUpload(
    Session session,
    String documentId,
  ) async {
    return DocumentService.instance.finalizeUpload(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      documentId: _parseUuid(documentId, fieldName: 'Document ID'),
    );
  }

  Future<List<CourseDocumentDto>> getCourseDocuments(
    Session session,
    String courseId,
  ) async {
    return DocumentService.instance.getCourseDocuments(
      session,
      authUserId: _requireAuthUserId(session),
      courseId: _parseUuid(courseId, fieldName: 'Course ID'),
    );
  }

  Future<DocumentStatusDto> getDocumentStatus(
    Session session,
    String documentId,
  ) async {
    return DocumentService.instance.getDocumentStatus(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      documentId: _parseUuid(documentId, fieldName: 'Document ID'),
    );
  }

  Future<DocumentDownloadUrlDto> getDownloadUrl(
    Session session,
    String documentId,
  ) async {
    return DocumentService.instance.getDownloadUrl(
      session,
      authUserId: _requireAuthUserId(session),
      documentId: _parseUuid(documentId, fieldName: 'Document ID'),
    );
  }

  Future<void> deleteDocument(
    Session session,
    String documentId,
  ) async {
    return DocumentService.instance.deleteDocument(
      session,
      teacherAuthUserId: _requireAuthUserId(session),
      documentId: _parseUuid(documentId, fieldName: 'Document ID'),
    );
  }

  UuidValue _requireAuthUserId(Session session) {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw DocumentException(
        reason: DocumentErrorReason.forbidden,
        message: 'Authentication is required.',
      );
    }
    return authUserId;
  }

  UuidValue _parseUuid(String raw, {required String fieldName}) {
    try {
      return UuidValue.fromString(
        CourseValidator.validateUuid(raw, fieldName: fieldName),
      );
    } on FormatException catch (e) {
      throw DocumentException(
        reason: DocumentErrorReason.invalidInput,
        message: e.message,
      );
    }
  }
}
