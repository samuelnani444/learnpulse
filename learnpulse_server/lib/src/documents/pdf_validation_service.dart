import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// Validated metadata supplied when requesting a course PDF upload ticket.
class ValidatedUploadMetadata {
  final String fileName;
  final String mimeType;
  final int fileSizeBytes;
  final String sha256Hex;

  const ValidatedUploadMetadata({
    required this.fileName,
    required this.mimeType,
    required this.fileSizeBytes,
    required this.sha256Hex,
  });
}

/// Pure Dart validator for PDF upload metadata, signatures, checksums, and
/// server-derived private storage paths.
abstract final class PdfValidationService {
  static const int maxFileSizeBytes = 10 * 1024 * 1024; // 10 MB
  static const int maxPageCount = 100;
  static const int maxFileNameLength = 160;
  static const String pdfMimeType = 'application/pdf';

  static final List<int> _pdfMagicBytes = utf8.encode('%PDF-');
  static final RegExp _sha256Pattern = RegExp(r'^[0-9a-fA-F]{64}$');
  static final RegExp _uuidPattern = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
  );
  static final RegExp _controlChars = RegExp(r'[\x00-\x1F\x7F]');
  static final RegExp _encryptToken = RegExp(r'/Encrypt\b');
  static final RegExp _pageToken = RegExp(r'/Type\s*/Page(?![A-Za-z])');

  /// Validates and normalizes metadata supplied to `requestUpload`.
  static ValidatedUploadMetadata validateUploadMetadata({
    required String fileName,
    required int byteSize,
    required String sha256Hex,
    String mimeType = pdfMimeType,
  }) {
    final sanitizedName = sanitizeFileName(fileName);
    final normalizedMime = mimeType.trim().toLowerCase();
    if (normalizedMime != pdfMimeType) {
      throw const FormatException('Only application/pdf uploads are allowed.');
    }
    if (byteSize <= 0) {
      throw const FormatException('PDF file cannot be empty.');
    }
    if (byteSize > maxFileSizeBytes) {
      throw const FormatException('PDF file exceeds the 10 MB size limit.');
    }
    final normalizedHash = sha256Hex.trim().toLowerCase();
    if (!_sha256Pattern.hasMatch(normalizedHash)) {
      throw const FormatException(
        'sha256Hex must be a 64-character hex string.',
      );
    }

    return ValidatedUploadMetadata(
      fileName: sanitizedName,
      mimeType: pdfMimeType,
      fileSizeBytes: byteSize,
      sha256Hex: normalizedHash,
    );
  }

  /// Sanitizes a client-provided PDF filename and rejects path traversal.
  static String sanitizeFileName(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      throw const FormatException('File name cannot be empty.');
    }
    if (trimmed.contains('..') ||
        trimmed.contains('/') ||
        trimmed.contains(r'\')) {
      throw const FormatException(
        'File name contains disallowed path characters.',
      );
    }
    if (_controlChars.hasMatch(trimmed)) {
      throw const FormatException(
        'File name contains unsupported control characters.',
      );
    }
    if (!trimmed.toLowerCase().endsWith('.pdf')) {
      throw const FormatException('Only .pdf files are allowed.');
    }
    if (trimmed.length < 5 || trimmed.length > maxFileNameLength) {
      throw const FormatException(
        'File name must be between 5 and 160 characters.',
      );
    }
    return trimmed;
  }

  /// Derives a safe private storage path from server-validated UUIDs.
  static String deriveStoragePath({
    required String courseId,
    required String documentId,
  }) {
    final c = courseId.trim().toLowerCase();
    final d = documentId.trim().toLowerCase();
    if (!_uuidPattern.hasMatch(c) || !_uuidPattern.hasMatch(d)) {
      throw const FormatException('Invalid UUID for storage path derivation.');
    }
    return 'courses/$c/docs/$d.pdf';
  }

  /// Computes lowercase SHA-256 hex digest of [bytes].
  static String computeSha256Hex(Uint8List bytes) {
    return sha256.convert(bytes).toString().toLowerCase();
  }

  /// Validates actual PDF bytes against size, magic bytes, EOF marker,
  /// encryption flag, rough page cap, and expected SHA-256 checksum.
  static PdfByteValidationResult validateBytes(
    Uint8List bytes, {
    required String expectedSha256Hex,
    int? declaredByteSize,
  }) {
    if (bytes.isEmpty) {
      throw const PdfValidationException(
        code: 'empty_file',
        message: 'Uploaded PDF file is empty.',
      );
    }
    if (bytes.length > maxFileSizeBytes) {
      throw const PdfValidationException(
        code: 'file_too_large',
        message: 'Uploaded PDF exceeds the 10 MB size limit.',
      );
    }
    if (declaredByteSize != null && bytes.length != declaredByteSize) {
      throw const PdfValidationException(
        code: 'size_mismatch',
        message: 'Uploaded file size does not match declared byte size.',
      );
    }
    if (!_startsWithPdfHeader(bytes)) {
      throw const PdfValidationException(
        code: 'invalid_signature',
        message: 'File does not start with a valid %PDF- signature.',
      );
    }

    final actualHash = computeSha256Hex(bytes);
    if (actualHash != expectedSha256Hex.trim().toLowerCase()) {
      throw const PdfValidationException(
        code: 'checksum_mismatch',
        message: 'Uploaded file checksum does not match expected SHA-256.',
      );
    }

    // Inspect structural markers using latin1 so arbitrary binary streams map
    // 1:1 without UTF-8 decode failures.
    final tailStart = bytes.length > 2048 ? bytes.length - 2048 : 0;
    final tail = latin1.decode(bytes.sublist(tailStart));
    if (!tail.contains('%%EOF')) {
      throw const PdfValidationException(
        code: 'corrupt_pdf',
        message: 'Uploaded PDF is missing a valid %%EOF trailer.',
      );
    }

    final rawLatin1 = latin1.decode(bytes);
    if (_encryptToken.hasMatch(rawLatin1)) {
      throw const PdfValidationException(
        code: 'encrypted_pdf',
        message: 'Encrypted or password-protected PDFs are not supported.',
      );
    }

    final pageMatches = _pageToken.allMatches(rawLatin1).length;
    if (pageMatches > maxPageCount) {
      throw const PdfValidationException(
        code: 'too_many_pages',
        message:
            'PDF exceeds the maximum supported page count ($maxPageCount).',
      );
    }

    return PdfByteValidationResult(
      actualSizeBytes: bytes.length,
      sha256Hex: actualHash,
      estimatedPageCount: pageMatches,
    );
  }

  static bool _startsWithPdfHeader(Uint8List bytes) {
    if (bytes.length < _pdfMagicBytes.length) return false;
    for (var i = 0; i < _pdfMagicBytes.length; i++) {
      if (bytes[i] != _pdfMagicBytes[i]) return false;
    }
    return true;
  }
}

/// Result returned when uploaded PDF bytes pass all structural checks.
class PdfByteValidationResult {
  final int actualSizeBytes;
  final String sha256Hex;
  final int estimatedPageCount;

  const PdfByteValidationResult({
    required this.actualSizeBytes,
    required this.sha256Hex,
    required this.estimatedPageCount,
  });
}

/// Structured failure thrown by [PdfValidationService.validateBytes].
class PdfValidationException implements Exception {
  final String code;
  final String message;

  const PdfValidationException({
    required this.code,
    required this.message,
  });

  @override
  String toString() => 'PdfValidationException($code): $message';
}
