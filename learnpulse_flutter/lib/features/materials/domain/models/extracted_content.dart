import 'package:flutter/foundation.dart';

/// Teacher review decision on an extracted candidate concept.
enum ConceptDraftDecision {
  pending('Pending'),
  approved('Approved'),
  rejected('Rejected');

  const ConceptDraftDecision(this.label);

  final String label;
}

/// Representative text excerpt extracted from a PDF document with page citation.
@immutable
class ExtractedTextExcerpt {
  const ExtractedTextExcerpt({
    required this.id,
    required this.pageNumber,
    required this.sectionTitle,
    required this.content,
  });

  final String id;
  final int pageNumber;
  final String sectionTitle;
  final String content;
}

/// Candidate concept extracted from document text awaiting teacher approval.
@immutable
class ConceptDraftItem {
  const ConceptDraftItem({
    required this.draftId,
    required this.label,
    required this.learningObjective,
    required this.pageReferences,
    required this.confidencePercent,
    required this.decision,
  });

  final String draftId;
  final String label;
  final String learningObjective;
  final List<int> pageReferences;
  final double confidencePercent;
  final ConceptDraftDecision decision;

  String get formattedPages {
    if (pageReferences.isEmpty) return 'No page ref';
    if (pageReferences.length == 1) return 'p. ${pageReferences.first}';
    return 'pp. ${pageReferences.join(', ')}';
  }

  ConceptDraftItem copyWith({
    String? label,
    String? learningObjective,
    ConceptDraftDecision? decision,
  }) {
    return ConceptDraftItem(
      draftId: draftId,
      label: label ?? this.label,
      learningObjective: learningObjective ?? this.learningObjective,
      pageReferences: pageReferences,
      confidencePercent: confidencePercent,
      decision: decision ?? this.decision,
    );
  }
}

/// Bundle of extracted excerpts and concept drafts for teacher review.
@immutable
class DocumentReviewBundle {
  const DocumentReviewBundle({
    required this.documentId,
    required this.excerpts,
    required this.conceptDrafts,
    required this.isSimulatedFixture,
    this.lastReviewedAt,
  });

  final String documentId;
  final List<ExtractedTextExcerpt> excerpts;
  final List<ConceptDraftItem> conceptDrafts;
  final bool isSimulatedFixture;
  final DateTime? lastReviewedAt;
}
