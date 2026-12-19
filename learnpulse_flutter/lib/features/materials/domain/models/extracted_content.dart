import 'package:flutter/foundation.dart';

/// Teacher review decision on an extracted candidate concept.
enum ConceptDraftDecision {
  pending('Pending'),
  approved('Approved'),
  rejected('Rejected');

  const ConceptDraftDecision(this.label);

  final String label;
}

/// Concept difficulty level matching backend `DifficultyLevel`.
enum ConceptDifficulty {
  easy('Easy'),
  medium('Medium'),
  hard('Hard');

  const ConceptDifficulty(this.label);

  final String label;
}

/// Representative text excerpt grounded from a PDF document with page citation.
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

/// Candidate or reviewed concept grounded in a document.
///
/// [confidencePercent] is `null` in production since backend `ConceptDto` does
/// not compute or expose numeric extraction confidence scores.
@immutable
class ConceptDraftItem {
  const ConceptDraftItem({
    required this.draftId,
    required this.label,
    required this.learningObjective,
    required this.pageReferences,
    this.confidencePercent,
    required this.decision,
    this.difficulty,
    this.prerequisiteTitles = const [],
  });

  final String draftId;
  final String label;
  final String learningObjective;
  final List<int> pageReferences;
  final double? confidencePercent;
  final ConceptDraftDecision decision;
  final ConceptDifficulty? difficulty;
  final List<String> prerequisiteTitles;

  String get formattedPages {
    if (pageReferences.isEmpty) return 'No page ref';
    if (pageReferences.length == 1) return 'p. ${pageReferences.first}';
    return 'pp. ${pageReferences.join(', ')}';
  }

  ConceptDraftItem copyWith({
    String? label,
    String? learningObjective,
    ConceptDraftDecision? decision,
    ConceptDifficulty? difficulty,
    List<String>? prerequisiteTitles,
  }) {
    return ConceptDraftItem(
      draftId: draftId,
      label: label ?? this.label,
      learningObjective: learningObjective ?? this.learningObjective,
      pageReferences: pageReferences,
      confidencePercent: confidencePercent,
      decision: decision ?? this.decision,
      difficulty: difficulty ?? this.difficulty,
      prerequisiteTitles: prerequisiteTitles ?? this.prerequisiteTitles,
    );
  }
}

/// Bundle of source-grounded excerpts and course concepts for teacher review.
@immutable
class DocumentReviewBundle {
  const DocumentReviewBundle({
    required this.documentId,
    required this.excerpts,
    required this.conceptDrafts,
    required this.isSimulatedFixture,
    this.lastReviewedAt,
    this.supportsStandaloneExcerpts = true,
  });

  final String documentId;
  final List<ExtractedTextExcerpt> excerpts;
  final List<ConceptDraftItem> conceptDrafts;
  final bool isSimulatedFixture;
  final DateTime? lastReviewedAt;
  final bool supportsStandaloneExcerpts;
}
