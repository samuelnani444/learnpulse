import 'package:serverpod/serverpod.dart';

import '../auth/role_service.dart';
import '../courses/course_service.dart';
import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import 'document_storage_service.dart';
import 'pdf_extraction_service.dart';
import 'pdf_validation_service.dart';

/// Coordinates secure course PDF uploads, validation, extraction, chunking,
/// status tracking, authorization, and private-storage cleanup.
class DocumentService {
  static const int maxProcessingAttempts = 3;

  final DocumentStorageService storageService;
  final PdfExtractionService extractionService;

  const DocumentService({
    this.storageService = const DocumentStorageService(),
    this.extractionService = const PdfExtractionService(),
  });

  static const DocumentService instance = DocumentService();

  /// Issues a short-lived private upload description for the owning teacher.
  Future<DocumentUploadTicketDto> requestUpload(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue courseId,
    UuidValue? subjectId,
    required String fileName,
    required int byteSize,
    required String sha256Hex,
  }) async {
    await _requireOwnedCourse(session, teacherAuthUserId, courseId);

    final ValidatedUploadMetadata meta;
    try {
      meta = PdfValidationService.validateUploadMetadata(
        fileName: fileName,
        byteSize: byteSize,
        sha256Hex: sha256Hex,
      );
    } on FormatException catch (e) {
      throw DocumentException(
        reason: DocumentErrorReason.invalidFile,
        message: e.message,
      );
    }

    if (subjectId != null) {
      final subject = await Subject.db.findById(session, subjectId);
      if (subject == null || subject.courseId != courseId) {
        throw DocumentException(
          reason: DocumentErrorReason.invalidInput,
          message: 'Subject does not belong to the specified course.',
        );
      }
    }

    // Reject duplicate active/completed PDFs in the same course by checksum.
    final duplicate = await CourseDocument.db.findFirstRow(
      session,
      where: (t) =>
          t.courseId.equals(courseId) &
          t.sha256Hex.equals(meta.sha256Hex) &
          t.status.notEquals(DocumentStatus.deleted) &
          t.status.notEquals(DocumentStatus.failed),
    );
    if (duplicate != null) {
      throw DocumentException(
        reason: DocumentErrorReason.alreadyExists,
        message: 'This PDF has already been uploaded to the course.',
      );
    }

    final documentId = const Uuid().v7obj();
    final storagePath = PdfValidationService.deriveStoragePath(
      courseId: courseId.toString(),
      documentId: documentId.toString(),
    );

    final String uploadDescription;
    try {
      uploadDescription = await storageService.createUploadDescription(
        session,
        storagePath: storagePath,
        byteSize: meta.fileSizeBytes,
      );
    } on CloudStorageException catch (e) {
      session.log(
        'Failed to create private upload description: ${e.message}',
        level: LogLevel.error,
      );
      throw DocumentException(
        reason: DocumentErrorReason.storageError,
        message: 'Could not initialize document upload.',
      );
    }

    final now = DateTime.now().toUtc();
    await CourseDocument.db.insertRow(
      session,
      CourseDocument(
        id: documentId,
        courseId: courseId,
        subjectId: subjectId,
        uploadedByAuthUserId: teacherAuthUserId,
        originalFileName: meta.fileName,
        storagePath: storagePath,
        mimeType: meta.mimeType,
        fileSizeBytes: meta.fileSizeBytes,
        sha256Hex: meta.sha256Hex,
        status: DocumentStatus.pendingUpload,
        processingAttempts: 0,
        createdAt: now,
        updatedAt: now,
      ),
    );

    return DocumentUploadTicketDto(
      documentId: documentId.toString(),
      uploadDescription: uploadDescription,
      expiresInSeconds:
          DocumentStorageService.defaultUploadExpiration.inSeconds,
      maxFileSizeBytes: PdfValidationService.maxFileSizeBytes,
    );
  }

  /// Verifies the uploaded object and schedules background PDF extraction.
  ///
  /// Idempotent if already `uploaded`, `processing`, or `completed`.
  Future<DocumentStatusDto> finalizeUpload(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue documentId,
  }) async {
    final doc = await _requireOwnedDocument(
      session,
      teacherAuthUserId,
      documentId,
    );

    if (doc.status == DocumentStatus.deleted) {
      throw DocumentException(
        reason: DocumentErrorReason.invalidState,
        message: 'Document has been deleted.',
      );
    }
    if (doc.status == DocumentStatus.uploaded ||
        doc.status == DocumentStatus.processing ||
        doc.status == DocumentStatus.completed) {
      return await _toStatusDto(session, doc);
    }
    if (doc.status != DocumentStatus.pendingUpload) {
      throw DocumentException(
        reason: DocumentErrorReason.invalidState,
        message: 'Document cannot be finalized in its current state.',
      );
    }

    final bool verified;
    try {
      verified = await storageService.verifyUpload(
        session,
        storagePath: doc.storagePath,
      );
    } on CloudStorageException {
      throw DocumentException(
        reason: DocumentErrorReason.storageError,
        message: 'Failed to verify uploaded file.',
      );
    }
    if (!verified) {
      throw DocumentException(
        reason: DocumentErrorReason.invalidFile,
        message: 'Uploaded file was not found in private storage.',
      );
    }

    final updated = await CourseDocument.db.updateRow(
      session,
      doc.copyWith(
        status: DocumentStatus.uploaded,
        errorCode: null,
        errorMessage: null,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    await session.serverpod.futureCalls
        .callWithDelay(
          Duration.zero,
          identifier: 'pdf-ingest-${documentId.toString()}',
        )
        .pdfIngestion
        .processDocument(documentId);

    return await _toStatusDto(session, updated);
  }

  /// Processes an uploaded document idempotently inside the background worker.
  Future<void> processDocument(Session session, UuidValue documentId) async {
    final claimed = await session.db.transaction((tx) async {
      final doc = await CourseDocument.db.findById(
        session,
        documentId,
        transaction: tx,
      );
      if (doc == null) return null;
      if (doc.status == DocumentStatus.completed ||
          doc.status == DocumentStatus.deleted ||
          doc.status == DocumentStatus.pendingUpload) {
        return null;
      }
      if (doc.processingAttempts >= maxProcessingAttempts &&
          doc.status == DocumentStatus.processing) {
        await CourseDocument.db.updateRow(
          session,
          doc.copyWith(
            status: DocumentStatus.failed,
            errorCode: 'max_attempts_exceeded',
            errorMessage:
                'Document processing exceeded maximum retry attempts.',
            updatedAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
        return null;
      }

      return await CourseDocument.db.updateRow(
        session,
        doc.copyWith(
          status: DocumentStatus.processing,
          processingAttempts: doc.processingAttempts + 1,
          errorCode: null,
          errorMessage: null,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
    });

    if (claimed == null) return;

    try {
      final bytes = await storageService.retrieveBytes(
        session,
        storagePath: claimed.storagePath,
      );

      PdfValidationService.validateBytes(
        bytes,
        expectedSha256Hex: claimed.sha256Hex,
        declaredByteSize: claimed.fileSizeBytes,
      );

      final extracted = await extractionService.extract(bytes);
      final chunks = extractionService.chunkPages(extracted.pages);
      if (chunks.isEmpty) {
        throw const PdfExtractionException(
          code: 'empty_extracted_text',
          message: 'No text chunks could be created from the PDF.',
        );
      }

      final now = DateTime.now().toUtc();
      await session.db.transaction((tx) async {
        // Re-check document wasn't deleted concurrently.
        final current = await CourseDocument.db.findById(
          session,
          documentId,
          transaction: tx,
        );
        if (current == null || current.status == DocumentStatus.deleted) {
          return;
        }

        // Remove any partial chunks from a prior interrupted attempt so retries
        // are strictly idempotent.
        await DocumentChunk.db.deleteWhere(
          session,
          where: (t) => t.documentId.equals(documentId),
          transaction: tx,
        );

        await DocumentChunk.db.insert(
          session,
          chunks
              .map(
                (chunk) => DocumentChunk(
                  documentId: documentId,
                  courseId: current.courseId,
                  chunkIndex: chunk.chunkIndex,
                  startPage: chunk.startPage,
                  endPage: chunk.endPage,
                  extractedText: chunk.text,
                  createdAt: now,
                ),
              )
              .toList(),
          transaction: tx,
        );

        await CourseDocument.db.updateRow(
          session,
          current.copyWith(
            pageCount: extracted.pageCount,
            status: DocumentStatus.completed,
            errorCode: null,
            errorMessage: null,
            updatedAt: now,
          ),
          transaction: tx,
        );
      });
    } on PdfValidationException catch (e) {
      await _markFailed(
        session,
        documentId,
        code: e.code,
        message: e.message,
        deleteStoredBlob: true,
        storagePath: claimed.storagePath,
      );
    } on PdfExtractionException catch (e) {
      await _markFailed(
        session,
        documentId,
        code: e.code,
        message: e.message,
        deleteStoredBlob: false,
        storagePath: claimed.storagePath,
      );
    } on CloudStorageFileNotFoundException {
      await _markFailed(
        session,
        documentId,
        code: 'stored_file_missing',
        message: 'Uploaded PDF is no longer available in private storage.',
        deleteStoredBlob: false,
        storagePath: claimed.storagePath,
      );
    } on CloudStorageException {
      await _handleTransientFailure(
        session,
        claimed,
        code: 'storage_transient_error',
        message: 'Temporary storage error while processing PDF.',
      );
    } catch (e, st) {
      session.log(
        'Unexpected PDF processing error for document $documentId',
        level: LogLevel.error,
        exception: e,
        stackTrace: st,
      );
      await _markFailed(
        session,
        documentId,
        code: 'processing_error',
        message: 'Document could not be processed safely.',
        deleteStoredBlob: false,
        storagePath: claimed.storagePath,
      );
    }
  }

  /// Lists course documents respecting role visibility.
  ///
  /// Owning teachers see all non-deleted documents; actively enrolled students
  /// see metadata only for `completed` documents.
  Future<List<CourseDocumentDto>> getCourseDocuments(
    Session session, {
    required UuidValue authUserId,
    required UuidValue courseId,
  }) async {
    final course = await _requireCourseAccess(session, authUserId, courseId);
    final role = await RoleService.getVerifiedRole(session, authUserId);
    final isOwningTeacher =
        role == AppRole.teacher && course.instructorAuthUserId == authUserId;

    final docs = await CourseDocument.db.find(
      session,
      where: (t) => isOwningTeacher
          ? t.courseId.equals(courseId) &
                t.status.notEquals(DocumentStatus.deleted)
          : t.courseId.equals(courseId) &
                t.status.equals(DocumentStatus.completed),
      orderBy: (t) => t.createdAt.desc(),
    );
    if (docs.isEmpty) return const [];

    final docIds = docs.map((d) => d.id!).toSet();
    final chunks = await DocumentChunk.db.find(
      session,
      where: (t) => t.documentId.inSet(docIds),
    );
    final chunkCounts = <UuidValue, int>{};
    for (final chunk in chunks) {
      chunkCounts[chunk.documentId] = (chunkCounts[chunk.documentId] ?? 0) + 1;
    }

    return docs
        .map(
          (doc) => CourseDocumentDto(
            documentId: doc.id!.toString(),
            courseId: doc.courseId.toString(),
            subjectId: doc.subjectId?.toString(),
            fileName: doc.originalFileName,
            fileSizeBytes: doc.fileSizeBytes,
            pageCount: doc.pageCount,
            status: doc.status,
            errorCode: isOwningTeacher ? doc.errorCode : null,
            errorMessage: isOwningTeacher ? doc.errorMessage : null,
            chunkCount: chunkCounts[doc.id!] ?? 0,
            createdAt: doc.createdAt,
            updatedAt: doc.updatedAt,
          ),
        )
        .toList();
  }

  /// Returns processing status for the owning teacher only.
  Future<DocumentStatusDto> getDocumentStatus(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue documentId,
  }) async {
    final doc = await _requireOwnedDocument(
      session,
      teacherAuthUserId,
      documentId,
    );
    return _toStatusDto(session, doc);
  }

  /// Issues a short-lived private download URL for authorized callers.
  Future<DocumentDownloadUrlDto> getDownloadUrl(
    Session session, {
    required UuidValue authUserId,
    required UuidValue documentId,
  }) async {
    final doc = await CourseDocument.db.findById(session, documentId);
    if (doc == null || doc.status == DocumentStatus.deleted) {
      throw DocumentException(
        reason: DocumentErrorReason.notFound,
        message: 'Document not found.',
      );
    }

    final course = await _requireCourseAccess(
      session,
      authUserId,
      doc.courseId,
    );
    final role = await RoleService.getVerifiedRole(session, authUserId);
    final isOwningTeacher =
        role == AppRole.teacher && course.instructorAuthUserId == authUserId;

    if (!isOwningTeacher && doc.status != DocumentStatus.completed) {
      throw DocumentException(
        reason: DocumentErrorReason.forbidden,
        message: 'This document is not available for download.',
      );
    }
    if (doc.status == DocumentStatus.pendingUpload) {
      throw DocumentException(
        reason: DocumentErrorReason.invalidState,
        message: 'Document upload has not been finalized yet.',
      );
    }

    try {
      final url = await storageService.createTemporaryDownloadUrl(
        session,
        storagePath: doc.storagePath,
        downloadFileName: doc.originalFileName,
      );
      return DocumentDownloadUrlDto(
        documentId: doc.id!.toString(),
        url: url.toString(),
        expiresInSeconds:
            DocumentStorageService.defaultDownloadExpiration.inSeconds,
      );
    } on CloudStorageFileNotFoundException {
      throw DocumentException(
        reason: DocumentErrorReason.notFound,
        message: 'Stored document file was not found.',
      );
    } on CloudStorageException {
      throw DocumentException(
        reason: DocumentErrorReason.storageError,
        message: 'Could not generate temporary download URL.',
      );
    }
  }

  /// Marks a document deleted, removes its extracted chunks, and cleans up the
  /// private storage object (owning teacher only).
  Future<void> deleteDocument(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue documentId,
  }) async {
    final doc = await _requireOwnedDocument(
      session,
      teacherAuthUserId,
      documentId,
    );
    if (doc.status == DocumentStatus.deleted) return;

    await session.db.transaction((tx) async {
      await DocumentChunk.db.deleteWhere(
        session,
        where: (t) => t.documentId.equals(documentId),
        transaction: tx,
      );
      await CourseDocument.db.updateRow(
        session,
        doc.copyWith(
          status: DocumentStatus.deleted,
          errorCode: null,
          errorMessage: null,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
    });

    await storageService.deleteFileSafely(
      session,
      storagePath: doc.storagePath,
    );
  }

  Future<void> _markFailed(
    Session session,
    UuidValue documentId, {
    required String code,
    required String message,
    required bool deleteStoredBlob,
    required String storagePath,
  }) async {
    final current = await CourseDocument.db.findById(session, documentId);
    if (current != null && current.status != DocumentStatus.deleted) {
      await CourseDocument.db.updateRow(
        session,
        current.copyWith(
          status: DocumentStatus.failed,
          errorCode: code,
          errorMessage: message,
          updatedAt: DateTime.now().toUtc(),
        ),
      );
    }
    if (deleteStoredBlob) {
      await storageService.deleteFileSafely(session, storagePath: storagePath);
    }
  }

  Future<void> _handleTransientFailure(
    Session session,
    CourseDocument doc, {
    required String code,
    required String message,
  }) async {
    if (doc.processingAttempts >= maxProcessingAttempts) {
      await _markFailed(
        session,
        doc.id!,
        code: code,
        message: message,
        deleteStoredBlob: false,
        storagePath: doc.storagePath,
      );
      return;
    }

    final delaySeconds = 10 * doc.processingAttempts;
    await CourseDocument.db.updateRow(
      session,
      doc.copyWith(
        status: DocumentStatus.uploaded,
        errorCode: code,
        errorMessage: message,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    await session.serverpod.futureCalls
        .callWithDelay(
          Duration(seconds: delaySeconds),
          identifier: 'pdf-ingest-${doc.id}',
        )
        .pdfIngestion
        .processDocument(doc.id!);
  }

  Future<Course> _requireOwnedCourse(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId,
  ) async {
    try {
      return await CourseService.requireOwnedCourse(
        session,
        teacherAuthUserId,
        courseId,
      );
    } on CourseException catch (e) {
      throw _mapCourseException(e);
    }
  }

  Future<Course> _requireCourseAccess(
    Session session,
    UuidValue authUserId,
    UuidValue courseId,
  ) async {
    try {
      return await CourseService.requireCourseAccess(
        session,
        authUserId,
        courseId,
      );
    } on CourseException catch (e) {
      throw _mapCourseException(e);
    }
  }

  Future<CourseDocument> _requireOwnedDocument(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue documentId,
  ) async {
    final doc = await CourseDocument.db.findById(session, documentId);
    if (doc == null) {
      throw DocumentException(
        reason: DocumentErrorReason.notFound,
        message: 'Document not found.',
      );
    }
    await _requireOwnedCourse(session, teacherAuthUserId, doc.courseId);
    return doc;
  }

  Future<DocumentStatusDto> _toStatusDto(
    Session session,
    CourseDocument doc,
  ) async {
    final chunkCount = await DocumentChunk.db.count(
      session,
      where: (t) => t.documentId.equals(doc.id!),
    );
    return DocumentStatusDto(
      documentId: doc.id!.toString(),
      status: doc.status,
      pageCount: doc.pageCount,
      chunkCount: chunkCount,
      errorCode: doc.errorCode,
      errorMessage: doc.errorMessage,
      updatedAt: doc.updatedAt,
    );
  }

  DocumentException _mapCourseException(CourseException e) {
    final reason = switch (e.reason) {
      CourseErrorReason.notFound => DocumentErrorReason.notFound,
      CourseErrorReason.forbidden => DocumentErrorReason.forbidden,
      CourseErrorReason.invalidInput => DocumentErrorReason.invalidInput,
      _ => DocumentErrorReason.invalidState,
    };
    return DocumentException(reason: reason, message: e.message);
  }
}
