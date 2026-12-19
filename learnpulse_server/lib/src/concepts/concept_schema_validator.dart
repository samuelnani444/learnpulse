import 'dart:convert';

import 'llm_service.dart';

/// Validated source citation verified against a persisted [LlmChunkInput].
class ValidatedSourceReference {
  final String documentId;
  final String chunkId;
  final int pageNumber;
  final String? excerpt;

  const ValidatedSourceReference({
    required this.documentId,
    required this.chunkId,
    required this.pageNumber,
    required this.excerpt,
  });
}

/// Validated concept draft extracted from verified document chunks.
class ValidatedConceptDraft {
  final String title;
  final String slug;
  final String description;
  final String difficulty;
  final List<String> prerequisiteSlugs;
  final List<ValidatedSourceReference> sourceReferences;

  const ValidatedConceptDraft({
    required this.title,
    required this.slug,
    required this.description,
    required this.difficulty,
    required this.prerequisiteSlugs,
    required this.sourceReferences,
  });
}

/// Thrown when structured LLM output violates schema or grounding invariants.
class ConceptSchemaException implements Exception {
  final String code;
  final String message;

  const ConceptSchemaException({
    required this.code,
    required this.message,
  });

  @override
  String toString() => 'ConceptSchemaException($code): $message';
}

/// Pure Dart validator verifying Gemini JSON structure AND strict source
/// grounding against actual persisted document chunks.
abstract final class ConceptSchemaValidator {
  static const int minTitleLength = 2;
  static const int maxTitleLength = 100;
  static const int minDescriptionLength = 10;
  static const int maxDescriptionLength = 1000;
  static const int maxExcerptLength = 300;
  static const int maxSlugLength = 80;
  static const Set<String> allowedDifficulties = {'easy', 'medium', 'hard'};

  /// Normalizes a concept name into a stable course-scoped slug.
  static String normalizeSlug(String raw) {
    final lower = raw.trim().toLowerCase();
    final collapsed = lower
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
    if (collapsed.isEmpty) {
      throw const ConceptSchemaException(
        code: 'invalid_slug',
        message: 'Concept title cannot be normalized to a valid slug.',
      );
    }
    return collapsed.length <= maxSlugLength
        ? collapsed
        : collapsed.substring(0, maxSlugLength).replaceAll(RegExp(r'-+$'), '');
  }

  /// Parses, validates, and grounds an LLM JSON response against [allowedChunks].
  static List<ValidatedConceptDraft> validateAndGround({
    required String jsonText,
    required List<LlmChunkInput> allowedChunks,
    Set<String> existingCourseSlugs = const {},
  }) {
    final Object? decoded;
    try {
      decoded = jsonDecode(jsonText);
    } on FormatException {
      throw const ConceptSchemaException(
        code: 'malformed_json',
        message: 'AI response is not valid JSON.',
      );
    }
    if (decoded is! Map<String, dynamic>) {
      throw const ConceptSchemaException(
        code: 'invalid_root',
        message: 'AI response root must be a JSON object.',
      );
    }
    final rawConcepts = decoded['concepts'];
    if (rawConcepts is! List) {
      throw const ConceptSchemaException(
        code: 'missing_concepts',
        message: 'AI response is missing the concepts array.',
      );
    }

    final chunkById = {for (final c in allowedChunks) c.chunkId: c};
    final drafts = <ValidatedConceptDraft>[];
    final seenSlugs = <String>{};

    for (final item in rawConcepts) {
      if (item is! Map<String, dynamic>) {
        throw const ConceptSchemaException(
          code: 'invalid_concept',
          message: 'Each concept entry must be a JSON object.',
        );
      }

      final title = _requireString(
        item,
        'title',
        minTitleLength,
        maxTitleLength,
      );
      final slug = normalizeSlug(title);
      if (!seenSlugs.add(slug)) {
        throw ConceptSchemaException(
          code: 'duplicate_concept',
          message: 'AI response contained duplicate concept slug "$slug".',
        );
      }

      final description = _requireString(
        item,
        'description',
        minDescriptionLength,
        maxDescriptionLength,
      );
      final difficulty = _requireString(
        item,
        'difficulty',
        1,
        32,
      ).toLowerCase();
      if (!allowedDifficulties.contains(difficulty)) {
        throw ConceptSchemaException(
          code: 'invalid_difficulty',
          message: 'Invalid difficulty value "$difficulty".',
        );
      }

      final rawRefs = item['sourceReferences'];
      if (rawRefs is! List || rawRefs.isEmpty) {
        throw ConceptSchemaException(
          code: 'missing_source_references',
          message: 'Concept "$title" has no source references.',
        );
      }

      final verifiedRefs = <ValidatedSourceReference>[];
      final seenChunkIds = <String>{};
      for (final ref in rawRefs) {
        if (ref is! Map<String, dynamic>) {
          throw const ConceptSchemaException(
            code: 'invalid_source_reference',
            message: 'Each source reference must be a JSON object.',
          );
        }
        final docId = _requireString(ref, 'documentId', 1, 100);
        final chunkId = _requireString(ref, 'chunkId', 1, 100);
        final pageNumber = ref['pageNumber'];
        if (pageNumber is! int) {
          throw const ConceptSchemaException(
            code: 'invalid_page_number',
            message: 'Source reference pageNumber must be an integer.',
          );
        }

        final persisted = chunkById[chunkId];
        if (persisted == null) {
          throw ConceptSchemaException(
            code: 'unknown_chunk_reference',
            message:
                'Source chunk "$chunkId" does not exist in persisted chunks.',
          );
        }
        if (persisted.documentId != docId) {
          throw ConceptSchemaException(
            code: 'cross_document_reference',
            message: 'Chunk "$chunkId" does not belong to document "$docId".',
          );
        }
        if (pageNumber < persisted.startPage ||
            pageNumber > persisted.endPage) {
          throw ConceptSchemaException(
            code: 'invalid_page_number',
            message:
                'Page $pageNumber is outside chunk "$chunkId" bounds '
                '(${persisted.startPage}-${persisted.endPage}).',
          );
        }

        String? excerpt;
        final rawExcerpt = ref['excerpt'];
        if (rawExcerpt is String) {
          final trimmed = rawExcerpt.trim();
          if (trimmed.isNotEmpty) {
            excerpt = trimmed.length <= maxExcerptLength
                ? trimmed
                : trimmed.substring(0, maxExcerptLength);
          }
        }

        if (seenChunkIds.add(chunkId)) {
          verifiedRefs.add(
            ValidatedSourceReference(
              documentId: persisted.documentId,
              chunkId: persisted.chunkId,
              pageNumber: pageNumber,
              excerpt: excerpt,
            ),
          );
        }
      }

      final rawPrereqs = item['prerequisites'];
      final prereqSlugs = <String>[];
      if (rawPrereqs != null) {
        if (rawPrereqs is! List) {
          throw const ConceptSchemaException(
            code: 'invalid_prerequisites',
            message: 'prerequisites must be an array of strings.',
          );
        }
        for (final p in rawPrereqs) {
          if (p is! String) {
            throw const ConceptSchemaException(
              code: 'invalid_prerequisites',
              message: 'Prerequisite entries must be strings.',
            );
          }
          final pSlug = normalizeSlug(p);
          if (pSlug == slug) {
            throw ConceptSchemaException(
              code: 'self_prerequisite',
              message: 'Concept "$slug" cannot require itself.',
            );
          }
          if (!prereqSlugs.contains(pSlug)) {
            prereqSlugs.add(pSlug);
          }
        }
      }

      drafts.add(
        ValidatedConceptDraft(
          title: title,
          slug: slug,
          description: description,
          difficulty: difficulty,
          prerequisiteSlugs: prereqSlugs,
          sourceReferences: verifiedRefs,
        ),
      );
    }

    // Verify all suggested prerequisites resolve to real extracted or existing
    // course slugs so unsupported/hallucinated edges are never persisted.
    final knownSlugs = {...seenSlugs, ...existingCourseSlugs};
    for (final draft in drafts) {
      for (final prereqSlug in draft.prerequisiteSlugs) {
        if (!knownSlugs.contains(prereqSlug)) {
          throw ConceptSchemaException(
            code: 'unknown_prerequisite',
            message:
                'Concept "${draft.slug}" references unknown prerequisite "$prereqSlug".',
          );
        }
      }
    }

    return drafts;
  }

  static String _requireString(
    Map<String, dynamic> json,
    String key,
    int minLength,
    int maxLength,
  ) {
    final value = json[key];
    if (value is! String) {
      throw ConceptSchemaException(
        code: 'missing_field',
        message: 'Field "$key" must be a non-empty string.',
      );
    }
    final trimmed = value.trim();
    if (trimmed.length < minLength || trimmed.length > maxLength) {
      throw ConceptSchemaException(
        code: 'invalid_length',
        message:
            'Field "$key" must be between $minLength and $maxLength characters.',
      );
    }
    return trimmed;
  }
}
