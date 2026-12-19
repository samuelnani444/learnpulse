import 'package:serverpod/serverpod.dart';

import '../auth/role_service.dart';
import '../courses/course_service.dart';
import '../generated/future_calls.dart';
import '../generated/protocol.dart';
import 'concept_graph_math.dart';
import 'concept_schema_validator.dart';
import 'gemini_http_service.dart';
import 'llm_service.dart';
import 'prompt_guard.dart';

/// Coordinates Gemini-powered concept extraction, strict source grounding,
/// idempotent DAG persistence, AI usage auditing, and teacher review workflows.
class ConceptGraphService {
  static const String extractionJobType = 'concept_extraction';

  final LlmService? llmServiceOverride;

  const ConceptGraphService({
    this.llmServiceOverride,
  });

  static const ConceptGraphService instance = ConceptGraphService();

  /// Enqueues an idempotent concept extraction job for a completed course PDF.
  Future<AiJobDto> triggerExtraction(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue documentId,
  }) async {
    final doc = await CourseDocument.db.findById(session, documentId);
    if (doc == null || doc.status == DocumentStatus.deleted) {
      throw ConceptException(
        reason: ConceptErrorReason.notFound,
        message: 'Document not found.',
      );
    }
    await _requireOwnedCourse(session, teacherAuthUserId, doc.courseId);

    if (doc.status != DocumentStatus.completed) {
      throw ConceptException(
        reason: ConceptErrorReason.invalidState,
        message: 'Concept extraction requires a completed document.',
      );
    }

    final idempotencyKey =
        'concept-extract:${doc.id}:${PromptGuard.conceptExtractionPromptVersion}';
    final existing = await AiJob.db.findFirstRow(
      session,
      where: (t) => t.idempotencyKey.equals(idempotencyKey),
    );

    final now = DateTime.now().toUtc();
    final AiJob job;
    if (existing != null) {
      if (existing.status == AiJobStatus.running ||
          existing.status == AiJobStatus.completed ||
          existing.status == AiJobStatus.pending) {
        return _toJobDto(existing);
      }
      // Retry a previously failed job cleanly.
      job = await AiJob.db.updateRow(
        session,
        existing.copyWith(
          status: AiJobStatus.pending,
          errorCode: null,
          errorMessage: null,
          updatedAt: now,
        ),
      );
    } else {
      job = await AiJob.db.insertRow(
        session,
        AiJob(
          courseId: doc.courseId,
          documentId: doc.id,
          jobType: extractionJobType,
          idempotencyKey: idempotencyKey,
          status: AiJobStatus.pending,
          attemptCount: 0,
          createdAt: now,
          updatedAt: now,
        ),
      );
    }

    await session.serverpod.futureCalls
        .callWithDelay(
          Duration.zero,
          identifier: 'concept-extract-${job.id}',
        )
        .conceptExtraction
        .extractForJob(job.id!);

    return _toJobDto(job);
  }

  /// Executes concept extraction for [jobId] safely and idempotently.
  Future<void> runExtractionJob(Session session, UuidValue jobId) async {
    final claimed = await session.db.transaction((tx) async {
      final job = await AiJob.db.findById(session, jobId, transaction: tx);
      if (job == null) return null;
      if (job.status == AiJobStatus.completed ||
          job.status == AiJobStatus.running) {
        return null;
      }
      final now = DateTime.now().toUtc();
      return await AiJob.db.updateRow(
        session,
        job.copyWith(
          status: AiJobStatus.running,
          attemptCount: job.attemptCount + 1,
          startedAt: now,
          errorCode: null,
          errorMessage: null,
          updatedAt: now,
        ),
        transaction: tx,
      );
    });
    if (claimed == null) return;

    final documentId = claimed.documentId;
    if (documentId == null) {
      await _failJob(
        session,
        claimed.id!,
        code: 'missing_document',
        message: 'Extraction job has no associated document.',
      );
      return;
    }

    final doc = await CourseDocument.db.findById(session, documentId);
    if (doc == null || doc.status != DocumentStatus.completed) {
      await _failJob(
        session,
        claimed.id!,
        code: 'document_not_ready',
        message: 'Document is missing or has not completed PDF extraction.',
      );
      return;
    }

    final course = await Course.db.findById(session, doc.courseId);
    if (course == null) {
      await _failJob(
        session,
        claimed.id!,
        code: 'course_not_found',
        message: 'Associated course was not found.',
      );
      return;
    }

    final chunks = await DocumentChunk.db.find(
      session,
      where: (t) => t.documentId.equals(documentId),
      orderBy: (t) => t.chunkIndex,
    );
    if (chunks.isEmpty) {
      await _failJob(
        session,
        claimed.id!,
        code: 'no_document_chunks',
        message: 'No extracted document chunks are available for analysis.',
      );
      return;
    }

    final existingConcepts = await Concept.db.find(
      session,
      where: (t) => t.courseId.equals(course.id!),
    );
    final approvedSlugs = existingConcepts
        .where((c) => c.status == ConceptStatus.approved)
        .map((c) => c.slug)
        .toList();
    final existingSlugs = existingConcepts.map((c) => c.slug).toSet();

    final prompt = PromptGuard.buildConceptExtractionPrompt(
      courseCode: course.code,
      courseTitle: course.title,
      existingApprovedSlugs: approvedSlugs,
      chunks: chunks
          .map(
            (c) => LlmChunkInput(
              chunkId: c.id!.toString(),
              documentId: c.documentId.toString(),
              startPage: c.startPage,
              endPage: c.endPage,
              text: c.extractedText,
            ),
          )
          .toList(),
    );

    final llm =
        llmServiceOverride ??
        GeminiHttpService(apiKey: session.passwords['geminiApiKey']);

    final LlmJsonResponse llmResponse;
    try {
      llmResponse = await llm.extractConceptsJson(
        systemPrompt: prompt.systemPrompt,
        userPrompt: prompt.userPrompt,
        responseSchema: prompt.responseSchema,
        promptVersion: prompt.promptVersion,
      );
    } on LlmException catch (e) {
      await _recordUsage(
        session,
        provider: e.provider,
        modelName: e.modelName,
        promptVersion: prompt.promptVersion,
        latencyMs: e.latencyMs,
        succeeded: false,
        errorCode: e.code,
      );
      await _failJob(session, claimed.id!, code: e.code, message: e.message);
      return;
    }

    final List<ValidatedConceptDraft> drafts;
    try {
      drafts = ConceptSchemaValidator.validateAndGround(
        jsonText: llmResponse.jsonText,
        allowedChunks: prompt.includedChunks,
        existingCourseSlugs: existingSlugs,
      );
    } on ConceptSchemaException catch (e) {
      await _recordUsage(
        session,
        provider: llmResponse.usage.provider,
        modelName: llmResponse.usage.modelName,
        promptVersion: llmResponse.usage.promptVersion,
        inputTokens: llmResponse.usage.inputTokens,
        outputTokens: llmResponse.usage.outputTokens,
        latencyMs: llmResponse.usage.latencyMs,
        succeeded: false,
        errorCode: e.code,
      );
      await _failJob(session, claimed.id!, code: e.code, message: e.message);
      return;
    }

    try {
      await _persistDraftsTransactionally(
        session,
        courseId: course.id!,
        documentId: documentId,
        drafts: drafts,
        modelName: llmResponse.usage.modelName,
        promptVersion: llmResponse.usage.promptVersion,
      );
    } on ConceptException catch (e) {
      await _recordUsage(
        session,
        provider: llmResponse.usage.provider,
        modelName: llmResponse.usage.modelName,
        promptVersion: llmResponse.usage.promptVersion,
        inputTokens: llmResponse.usage.inputTokens,
        outputTokens: llmResponse.usage.outputTokens,
        latencyMs: llmResponse.usage.latencyMs,
        succeeded: false,
        errorCode: e.reason.name,
      );
      await _failJob(
        session,
        claimed.id!,
        code: e.reason.name,
        message: e.message,
      );
      return;
    }

    await _recordUsage(
      session,
      provider: llmResponse.usage.provider,
      modelName: llmResponse.usage.modelName,
      promptVersion: llmResponse.usage.promptVersion,
      inputTokens: llmResponse.usage.inputTokens,
      outputTokens: llmResponse.usage.outputTokens,
      latencyMs: llmResponse.usage.latencyMs,
      succeeded: true,
    );

    final completedAt = DateTime.now().toUtc();
    await AiJob.db.updateRow(
      session,
      claimed.copyWith(
        status: AiJobStatus.completed,
        completedAt: completedAt,
        errorCode: null,
        errorMessage: null,
        updatedAt: completedAt,
      ),
    );
  }

  /// Lists concepts for a course. Students always receive `approved` only.
  Future<List<ConceptDto>> getCourseConcepts(
    Session session, {
    required UuidValue authUserId,
    required UuidValue courseId,
    required bool includeDrafts,
  }) async {
    final course = await _requireCourseAccess(session, authUserId, courseId);
    final role = await RoleService.getVerifiedRole(session, authUserId);
    final isOwningTeacher =
        role == AppRole.teacher && course.instructorAuthUserId == authUserId;
    final showDrafts = isOwningTeacher && includeDrafts;

    final concepts = await Concept.db.find(
      session,
      where: (t) => showDrafts
          ? t.courseId.equals(courseId)
          : t.courseId.equals(courseId) &
                t.status.equals(ConceptStatus.approved),
      orderBy: (t) => t.normalizedName,
    );
    return _buildConceptDtos(session, concepts);
  }

  /// Returns a consistent prerequisite DAG view for the course.
  Future<ConceptGraphDto> getConceptGraph(
    Session session, {
    required UuidValue authUserId,
    required UuidValue courseId,
  }) async {
    final course = await _requireCourseAccess(session, authUserId, courseId);
    final role = await RoleService.getVerifiedRole(session, authUserId);
    final isOwningTeacher =
        role == AppRole.teacher && course.instructorAuthUserId == authUserId;

    final concepts = await Concept.db.find(
      session,
      where: (t) => isOwningTeacher
          ? t.courseId.equals(courseId)
          : t.courseId.equals(courseId) &
                t.status.equals(ConceptStatus.approved),
      orderBy: (t) => t.normalizedName,
    );
    final visibleIds = concepts.map((c) => c.id!).toSet();
    final conceptDtos = await _buildConceptDtos(session, concepts);

    final edges = await ConceptPrerequisite.db.find(
      session,
      where: (t) => t.courseId.equals(courseId),
    );
    final visibleEdges = edges
        .where(
          (e) =>
              visibleIds.contains(e.conceptId) &&
              visibleIds.contains(e.prerequisiteConceptId),
        )
        .map(_toEdgeDto)
        .toList();

    return ConceptGraphDto(
      courseId: courseId.toString(),
      concepts: conceptDtos,
      edges: visibleEdges,
    );
  }

  /// Teacher review endpoint for approving, rejecting, or editing a concept.
  Future<ConceptDto> reviewConcept(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue conceptId,
    required ConceptStatus status,
    ConceptReviewRequest? edits,
  }) async {
    final concept = await Concept.db.findById(session, conceptId);
    if (concept == null) {
      throw ConceptException(
        reason: ConceptErrorReason.notFound,
        message: 'Concept not found.',
      );
    }
    await _requireOwnedCourse(session, teacherAuthUserId, concept.courseId);

    var nextTitle = concept.normalizedName;
    var nextSlug = concept.slug;
    var nextDescription = concept.description;
    var nextDifficulty = concept.difficulty;

    if (edits != null) {
      if (edits.title != null) {
        final trimmed = edits.title!.trim();
        if (trimmed.length < ConceptSchemaValidator.minTitleLength ||
            trimmed.length > ConceptSchemaValidator.maxTitleLength) {
          throw ConceptException(
            reason: ConceptErrorReason.invalidInput,
            message: 'Concept title must be between 2 and 100 characters.',
          );
        }
        nextTitle = trimmed;
        try {
          nextSlug = ConceptSchemaValidator.normalizeSlug(trimmed);
        } on ConceptSchemaException catch (e) {
          throw ConceptException(
            reason: ConceptErrorReason.invalidInput,
            message: e.message,
          );
        }
      }
      if (edits.description != null) {
        final trimmed = edits.description!.trim();
        if (trimmed.length < ConceptSchemaValidator.minDescriptionLength ||
            trimmed.length > ConceptSchemaValidator.maxDescriptionLength) {
          throw ConceptException(
            reason: ConceptErrorReason.invalidInput,
            message: 'Description must be between 10 and 1000 characters.',
          );
        }
        nextDescription = trimmed;
      }
      if (edits.difficulty != null) {
        nextDifficulty = edits.difficulty!;
      }
    }

    if (nextSlug != concept.slug) {
      final conflict = await Concept.db.findFirstRow(
        session,
        where: (t) =>
            t.courseId.equals(concept.courseId) & t.slug.equals(nextSlug),
      );
      if (conflict != null) {
        throw ConceptException(
          reason: ConceptErrorReason.alreadyExists,
          message: 'Another concept in this course already uses that slug.',
        );
      }
    }

    final updated = await Concept.db.updateRow(
      session,
      concept.copyWith(
        normalizedName: nextTitle,
        slug: nextSlug,
        description: nextDescription,
        difficulty: nextDifficulty,
        status: status,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    return (await _buildConceptDtos(session, [updated])).single;
  }

  /// Adds a validated prerequisite edge inside the same course DAG.
  Future<ConceptPrerequisiteEdgeDto> addPrerequisite(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue conceptId,
    required UuidValue prerequisiteConceptId,
    String? rationale,
  }) async {
    if (conceptId == prerequisiteConceptId) {
      throw ConceptException(
        reason: ConceptErrorReason.invalidInput,
        message: 'A concept cannot be a prerequisite of itself.',
      );
    }

    return session.db.transaction((tx) async {
      final concept = await Concept.db.findById(
        session,
        conceptId,
        transaction: tx,
      );
      final prereq = await Concept.db.findById(
        session,
        prerequisiteConceptId,
        transaction: tx,
      );
      if (concept == null || prereq == null) {
        throw ConceptException(
          reason: ConceptErrorReason.notFound,
          message: 'Concept or prerequisite concept not found.',
        );
      }
      if (concept.courseId != prereq.courseId) {
        throw ConceptException(
          reason: ConceptErrorReason.invalidInput,
          message: 'Prerequisite concepts must belong to the same course.',
        );
      }

      await _requireOwnedCourse(
        session,
        teacherAuthUserId,
        concept.courseId,
        transaction: tx,
      );

      final existingEdges = await ConceptPrerequisite.db.find(
        session,
        where: (t) => t.courseId.equals(concept.courseId),
        transaction: tx,
      );
      final alreadyExists = existingEdges.any(
        (e) =>
            e.conceptId == conceptId &&
            e.prerequisiteConceptId == prerequisiteConceptId,
      );
      if (alreadyExists) {
        throw ConceptException(
          reason: ConceptErrorReason.alreadyExists,
          message: 'This prerequisite relationship already exists.',
        );
      }

      final adjacency = _buildAdjacencyMap(existingEdges);
      if (ConceptGraphMath.wouldCreateCycle(
        prerequisitesByConcept: adjacency,
        conceptId: conceptId.toString(),
        prerequisiteConceptId: prerequisiteConceptId.toString(),
      )) {
        throw ConceptException(
          reason: ConceptErrorReason.cycleDetected,
          message:
              'Adding this prerequisite would create a cycle in the concept graph.',
        );
      }

      final created = await ConceptPrerequisite.db.insertRow(
        session,
        ConceptPrerequisite(
          courseId: concept.courseId,
          conceptId: conceptId,
          prerequisiteConceptId: prerequisiteConceptId,
          rationale: rationale?.trim().isEmpty == true
              ? null
              : rationale?.trim(),
          createdByAi: false,
          createdAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
      return _toEdgeDto(created);
    });
  }

  /// Removes a prerequisite edge (owning teacher only).
  Future<void> removePrerequisite(
    Session session, {
    required UuidValue teacherAuthUserId,
    required UuidValue edgeId,
  }) async {
    final edge = await ConceptPrerequisite.db.findById(session, edgeId);
    if (edge == null) {
      throw ConceptException(
        reason: ConceptErrorReason.notFound,
        message: 'Prerequisite relationship not found.',
      );
    }
    await _requireOwnedCourse(session, teacherAuthUserId, edge.courseId);
    await ConceptPrerequisite.db.deleteRow(session, edge);
  }

  Future<void> _persistDraftsTransactionally(
    Session session, {
    required UuidValue courseId,
    required UuidValue documentId,
    required List<ValidatedConceptDraft> drafts,
    required String modelName,
    required String promptVersion,
  }) async {
    if (drafts.isEmpty) return;

    final now = DateTime.now().toUtc();
    await session.db.transaction((tx) async {
      final existingConcepts = await Concept.db.find(
        session,
        where: (t) => t.courseId.equals(courseId),
        transaction: tx,
      );
      final bySlug = {for (final c in existingConcepts) c.slug: c};

      for (final draft in drafts) {
        final difficulty = _parseDifficulty(draft.difficulty);
        final existing = bySlug[draft.slug];
        final Concept persisted;
        if (existing == null) {
          persisted = await Concept.db.insertRow(
            session,
            Concept(
              courseId: courseId,
              sourceDocumentId: documentId,
              normalizedName: draft.title,
              slug: draft.slug,
              description: draft.description,
              difficulty: difficulty,
              status: ConceptStatus.draft,
              createdByAi: true,
              modelName: modelName,
              promptVersion: promptVersion,
              createdAt: now,
              updatedAt: now,
            ),
            transaction: tx,
          );
          bySlug[draft.slug] = persisted;
        } else if (existing.status == ConceptStatus.draft) {
          persisted = await Concept.db.updateRow(
            session,
            existing.copyWith(
              normalizedName: draft.title,
              description: draft.description,
              difficulty: difficulty,
              sourceDocumentId: documentId,
              modelName: modelName,
              promptVersion: promptVersion,
              updatedAt: now,
            ),
            transaction: tx,
          );
          bySlug[draft.slug] = persisted;
        } else {
          // Preserve teacher-reviewed (approved/rejected) concepts verbatim.
          persisted = existing;
        }

        // Attach verified source references idempotently.
        final existingRefs = await ConceptSourceReference.db.find(
          session,
          where: (t) => t.conceptId.equals(persisted.id!),
          transaction: tx,
        );
        final existingChunkIds = existingRefs.map((r) => r.chunkId).toSet();
        for (final ref in draft.sourceReferences) {
          final chunkUuid = UuidValue.fromString(ref.chunkId);
          if (existingChunkIds.contains(chunkUuid)) continue;
          await ConceptSourceReference.db.insertRow(
            session,
            ConceptSourceReference(
              conceptId: persisted.id!,
              documentId: UuidValue.fromString(ref.documentId),
              chunkId: chunkUuid,
              pageNumber: ref.pageNumber,
              excerpt: ref.excerpt,
              createdAt: now,
            ),
            transaction: tx,
          );
          existingChunkIds.add(chunkUuid);
        }
      }

      // Persist valid acyclic prerequisite suggestions without duplicates.
      final existingEdges = await ConceptPrerequisite.db.find(
        session,
        where: (t) => t.courseId.equals(courseId),
        transaction: tx,
      );
      final adjacency = _buildAdjacencyMap(existingEdges);
      final existingEdgeKeys = existingEdges
          .map((e) => '${e.conceptId}:${e.prerequisiteConceptId}')
          .toSet();

      for (final draft in drafts) {
        final concept = bySlug[draft.slug];
        if (concept == null) continue;
        for (final prereqSlug in draft.prerequisiteSlugs) {
          final prereq = bySlug[prereqSlug];
          if (prereq == null || prereq.id == concept.id) continue;
          final edgeKey = '${concept.id}:${prereq.id}';
          if (existingEdgeKeys.contains(edgeKey)) continue;
          if (ConceptGraphMath.wouldCreateCycle(
            prerequisitesByConcept: adjacency,
            conceptId: concept.id!.toString(),
            prerequisiteConceptId: prereq.id!.toString(),
          )) {
            throw ConceptException(
              reason: ConceptErrorReason.cycleDetected,
              message:
                  'AI suggested prerequisite edge would introduce a cycle.',
            );
          }

          await ConceptPrerequisite.db.insertRow(
            session,
            ConceptPrerequisite(
              courseId: courseId,
              conceptId: concept.id!,
              prerequisiteConceptId: prereq.id!,
              rationale: 'Suggested from document extraction',
              createdByAi: true,
              createdAt: now,
            ),
            transaction: tx,
          );
          existingEdgeKeys.add(edgeKey);
          adjacency
              .putIfAbsent(concept.id!.toString(), () => <String>{})
              .add(prereq.id!.toString());
        }
      }
    });
  }

  Map<String, Set<String>> _buildAdjacencyMap(
    List<ConceptPrerequisite> edges,
  ) {
    final map = <String, Set<String>>{};
    for (final edge in edges) {
      map
          .putIfAbsent(edge.conceptId.toString(), () => <String>{})
          .add(edge.prerequisiteConceptId.toString());
    }
    return map;
  }

  Future<List<ConceptDto>> _buildConceptDtos(
    Session session,
    List<Concept> concepts,
  ) async {
    if (concepts.isEmpty) return const [];
    final conceptIds = concepts.map((c) => c.id!).toSet();
    final refs = await ConceptSourceReference.db.find(
      session,
      where: (t) => t.conceptId.inSet(conceptIds),
      orderBy: (t) => t.pageNumber,
    );
    final docIds = refs.map((r) => r.documentId).toSet();
    final docs = docIds.isEmpty
        ? const <CourseDocument>[]
        : await CourseDocument.db.find(
            session,
            where: (t) => t.id.inSet(docIds),
          );
    final docNameById = {for (final d in docs) d.id!: d.originalFileName};

    final refsByConcept = <UuidValue, List<ConceptSourceRefDto>>{};
    for (final ref in refs) {
      refsByConcept
          .putIfAbsent(ref.conceptId, () => <ConceptSourceRefDto>[])
          .add(
            ConceptSourceRefDto(
              documentId: ref.documentId.toString(),
              documentFileName: docNameById[ref.documentId] ?? 'Document',
              pageNumber: ref.pageNumber,
              excerpt: ref.excerpt,
            ),
          );
    }

    return concepts
        .map(
          (c) => ConceptDto(
            conceptId: c.id!.toString(),
            courseId: c.courseId.toString(),
            title: c.normalizedName,
            slug: c.slug,
            description: c.description,
            difficulty: c.difficulty,
            status: c.status,
            sourceReferences: refsByConcept[c.id!] ?? const [],
            createdAt: c.createdAt,
            updatedAt: c.updatedAt,
          ),
        )
        .toList();
  }

  Future<void> _recordUsage(
    Session session, {
    required String provider,
    required String modelName,
    required String promptVersion,
    int? inputTokens,
    int? outputTokens,
    required int latencyMs,
    required bool succeeded,
    String? errorCode,
  }) async {
    await AiUsageLedger.db.insertRow(
      session,
      AiUsageLedger(
        provider: provider,
        modelName: modelName,
        operationType: extractionJobType,
        promptVersion: promptVersion,
        inputTokens: inputTokens,
        outputTokens: outputTokens,
        latencyMs: latencyMs,
        succeeded: succeeded,
        errorCode: errorCode,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<void> _failJob(
    Session session,
    UuidValue jobId, {
    required String code,
    required String message,
  }) async {
    final current = await AiJob.db.findById(session, jobId);
    if (current == null) return;
    final now = DateTime.now().toUtc();
    await AiJob.db.updateRow(
      session,
      current.copyWith(
        status: AiJobStatus.failed,
        errorCode: code,
        errorMessage: message,
        completedAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<Course> _requireOwnedCourse(
    Session session,
    UuidValue teacherAuthUserId,
    UuidValue courseId, {
    Transaction? transaction,
  }) async {
    try {
      return await CourseService.requireOwnedCourse(
        session,
        teacherAuthUserId,
        courseId,
        transaction: transaction,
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

  DifficultyLevel _parseDifficulty(String raw) => switch (raw) {
    'easy' => DifficultyLevel.easy,
    'hard' => DifficultyLevel.hard,
    _ => DifficultyLevel.medium,
  };

  ConceptException _mapCourseException(CourseException e) {
    final reason = switch (e.reason) {
      CourseErrorReason.notFound => ConceptErrorReason.notFound,
      CourseErrorReason.forbidden => ConceptErrorReason.forbidden,
      CourseErrorReason.invalidInput => ConceptErrorReason.invalidInput,
      _ => ConceptErrorReason.invalidState,
    };
    return ConceptException(reason: reason, message: e.message);
  }

  ConceptPrerequisiteEdgeDto _toEdgeDto(ConceptPrerequisite edge) {
    return ConceptPrerequisiteEdgeDto(
      edgeId: edge.id!.toString(),
      courseId: edge.courseId.toString(),
      conceptId: edge.conceptId.toString(),
      prerequisiteConceptId: edge.prerequisiteConceptId.toString(),
      rationale: edge.rationale,
    );
  }

  AiJobDto _toJobDto(AiJob job) {
    return AiJobDto(
      jobId: job.id!.toString(),
      documentId: job.documentId?.toString(),
      jobType: job.jobType,
      status: job.status,
      attemptCount: job.attemptCount,
      errorCode: job.errorCode,
      errorMessage: job.errorMessage,
      startedAt: job.startedAt,
      completedAt: job.completedAt,
    );
  }
}
