import 'package:flutter/foundation.dart';

import 'material_document.dart';

/// Represents a locally selected PDF file prior to upload.
@immutable
class PickedPdfFile {
  const PickedPdfFile({
    required this.fileName,
    required this.bytes,
    this.mimeType,
  });

  final String fileName;
  final Uint8List bytes;
  final String? mimeType;

  int get byteSize => bytes.length;
}

/// Validation result for client-side PDF selection before upload.
@immutable
class PdfValidationResult {
  const PdfValidationResult.valid() : isValid = true, errorMessage = null;

  const PdfValidationResult.invalid(this.errorMessage) : isValid = false;

  final bool isValid;
  final String? errorMessage;
}

/// Pure Dart PDF validator enforcing extension, size limits, magic bytes,
/// and duplicate detection before simulated or Serverpod direct upload.
abstract final class PdfValidator {
  /// 10 MB cap aligned with `serverpod_cloud_storage_direct_upload` defaults.
  static const int maxBytes = 10 * 1024 * 1024;

  static const List<int> _pdfMagicHeader = [
    0x25,
    0x50,
    0x44,
    0x46,
    0x2D,
  ]; // %PDF-

  static PdfValidationResult validate(
    PickedPdfFile file, {
    required String targetCourseId,
    List<MaterialDocument> existingDocuments = const [],
  }) {
    final trimmedName = file.fileName.trim();
    if (trimmedName.isEmpty) {
      return const PdfValidationResult.invalid('Selected file has no name.');
    }

    if (!trimmedName.toLowerCase().endsWith('.pdf')) {
      return const PdfValidationResult.invalid(
        'Only PDF files (.pdf) are supported.',
      );
    }

    if (file.byteSize <= 0) {
      return const PdfValidationResult.invalid(
        'The selected PDF file is empty (0 bytes).',
      );
    }

    if (file.byteSize > maxBytes) {
      return const PdfValidationResult.invalid(
        'PDF exceeds the 10 MB maximum file size limit.',
      );
    }

    if (!hasPdfMagicHeader(file.bytes)) {
      return const PdfValidationResult.invalid(
        'Invalid PDF signature: file header does not start with %PDF-.',
      );
    }

    final normalizedName = trimmedName.toLowerCase();
    final isDuplicate = existingDocuments.any(
      (doc) =>
          doc.courseId == targetCourseId &&
          doc.fileName.trim().toLowerCase() == normalizedName &&
          doc.byteSize == file.byteSize,
    );
    if (isDuplicate) {
      return PdfValidationResult.invalid(
        '"$trimmedName" with the same file size already exists in this course.',
      );
    }

    return const PdfValidationResult.valid();
  }

  static bool hasPdfMagicHeader(Uint8List bytes) {
    if (bytes.length < _pdfMagicHeader.length) return false;
    for (var i = 0; i < _pdfMagicHeader.length; i++) {
      if (bytes[i] != _pdfMagicHeader[i]) return false;
    }
    return true;
  }
}
