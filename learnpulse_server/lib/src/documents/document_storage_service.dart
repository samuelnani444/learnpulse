import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import 'pdf_validation_service.dart';

/// Backend abstraction over private object storage so document workflows can
/// be tested deterministically without external cloud credentials.
abstract interface class DocumentStorageBackend {
  Future<String> createUploadDescription(
    Session session, {
    required String path,
    required int byteSize,
    required Duration expiration,
  });

  Future<bool> verifyUpload(Session session, {required String path});

  Future<Uint8List> retrieveBytes(Session session, {required String path});

  Future<Uri> createTemporaryDownloadUrl(
    Session session, {
    required String path,
    required String downloadFileName,
    required Duration expiration,
  });

  Future<void> deleteFile(Session session, {required String path});
}

/// Default Serverpod 4.2.0 `private` cloud storage implementation.
class ServerpodDocumentStorageBackend implements DocumentStorageBackend {
  static const String privateStorageId = 'private';

  const ServerpodDocumentStorageBackend();

  @override
  Future<String> createUploadDescription(
    Session session, {
    required String path,
    required int byteSize,
    required Duration expiration,
  }) {
    return session.storage.createUploadDescription(
      storageId: privateStorageId,
      path: path,
      options: UploadOptions(
        expirationDuration: expiration,
        maxFileSize: PdfValidationService.maxFileSizeBytes,
        contentLength: byteSize,
        preventOverwrite: true,
        metadata: const FileMetadata(
          contentType: PdfValidationService.pdfMimeType,
        ),
      ),
    );
  }

  @override
  Future<bool> verifyUpload(Session session, {required String path}) {
    return session.storage.verifyUpload(
      storageId: privateStorageId,
      path: path,
    );
  }

  @override
  Future<Uint8List> retrieveBytes(
    Session session, {
    required String path,
  }) async {
    final byteData = await session.storage.retrieveFile(
      storageId: privateStorageId,
      path: path,
    );
    return byteData.buffer.asUint8List(
      byteData.offsetInBytes,
      byteData.lengthInBytes,
    );
  }

  @override
  Future<Uri> createTemporaryDownloadUrl(
    Session session, {
    required String path,
    required String downloadFileName,
    required Duration expiration,
  }) {
    return session.storage.temporaryDownloadUrl(
      storageId: privateStorageId,
      path: path,
      options: TemporaryDownloadUrlOptions(
        expirationDuration: expiration,
        downloadFileName: downloadFileName,
        contentType: PdfValidationService.pdfMimeType,
      ),
    );
  }

  @override
  Future<void> deleteFile(Session session, {required String path}) async {
    await session.storage.deleteFile(
      storageId: privateStorageId,
      path: path,
    );
  }
}

/// Service encapsulating private Serverpod storage operations for course PDFs.
class DocumentStorageService {
  static const Duration defaultUploadExpiration = Duration(minutes: 10);
  static const Duration defaultDownloadExpiration = Duration(minutes: 5);

  final DocumentStorageBackend backend;

  const DocumentStorageService({
    this.backend = const ServerpodDocumentStorageBackend(),
  });

  Future<String> createUploadDescription(
    Session session, {
    required String storagePath,
    required int byteSize,
    Duration expiration = defaultUploadExpiration,
  }) {
    return backend.createUploadDescription(
      session,
      path: storagePath,
      byteSize: byteSize,
      expiration: expiration,
    );
  }

  Future<bool> verifyUpload(Session session, {required String storagePath}) {
    return backend.verifyUpload(session, path: storagePath);
  }

  Future<Uint8List> retrieveBytes(
    Session session, {
    required String storagePath,
  }) {
    return backend.retrieveBytes(session, path: storagePath);
  }

  Future<Uri> createTemporaryDownloadUrl(
    Session session, {
    required String storagePath,
    required String downloadFileName,
    Duration expiration = defaultDownloadExpiration,
  }) {
    return backend.createTemporaryDownloadUrl(
      session,
      path: storagePath,
      downloadFileName: downloadFileName,
      expiration: expiration,
    );
  }

  /// Idempotently removes an object from private storage, suppressing
  /// not-found failures so cleanup remains safe on retries.
  Future<void> deleteFileSafely(
    Session session, {
    required String storagePath,
  }) async {
    try {
      await backend.deleteFile(session, path: storagePath);
    } on CloudStorageFileNotFoundException {
      return;
    }
  }
}
