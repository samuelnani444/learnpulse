import 'package:flutter/foundation.dart';

import 'extracted_content.dart';

/// Availability state of a course material for enrolled students.
enum StudentMaterialAvailability {
  available('Available'),
  processing('Processing');

  const StudentMaterialAvailability(this.label);

  final String label;
}

/// Student-facing course material view model (separate from teacher drafts).
@immutable
class StudentMaterialItem {
  const StudentMaterialItem({
    required this.documentId,
    required this.title,
    required this.fileType,
    required this.byteSize,
    required this.courseId,
    required this.courseCode,
    required this.courseTitle,
    required this.subject,
    required this.uploadedAt,
    required this.availability,
    required this.summary,
    required this.approvedConceptLabels,
    required this.previewExcerpts,
    this.pageCount,
    this.prerequisiteConceptLabels = const [],
    this.supportsSignedDownload = false,
  });

  final String documentId;
  final String title;
  final String fileType;
  final int byteSize;
  final String courseId;
  final String courseCode;
  final String courseTitle;
  final String subject;
  final DateTime uploadedAt;
  final StudentMaterialAvailability availability;
  final String summary;
  final List<String> approvedConceptLabels;
  final List<ExtractedTextExcerpt> previewExcerpts;
  final int? pageCount;
  final List<String> prerequisiteConceptLabels;
  final bool supportsSignedDownload;

  String get formattedSize {
    if (byteSize < 1024) return '$byteSize B';
    final kb = byteSize / 1024;
    if (kb < 1024) return '${kb.toStringAsFixed(1)} KB';
    return '${(kb / 1024).toStringAsFixed(2)} MB';
  }
}
