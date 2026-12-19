import 'package:serverpod/serverpod.dart';

import '../concepts/gemini_http_service.dart';
import '../concepts/llm_service.dart';
import '../generated/protocol.dart';
import 'question_generation_validator.dart';

/// Generates, validates, grounds, and persists reusable course questions using
/// the shared Milestone 3.5 [LlmService] / [GeminiHttpService].
class QuestionGenerationService {
  static const String operationType = 'question_generation';

  final LlmService? llmServiceOverride;

  const QuestionGenerationService({
    this.llmServiceOverride,
  });

  /// Generates validated questions grounded in approved course concepts and
  /// persisted source chunks, persisting them into the reusable question bank.
  Future<List<Question>> generateForCourse(
    Session session, {
    required Course course,
    required AssessmentType assessmentType,
    required int questionCount,
    List<UuidValue>? conceptIdsFilter,
    Set<String> excludeFingerprints = const {},
    bool requireFreshOnly = false,
  }) async {
    final concepts = await Concept.db.find(
      session,
      where: (t) =>
          t.courseId.equals(course.id!) &
          t.status.equals(ConceptStatus.approved) &
          (conceptIdsFilter != null && conceptIdsFilter.isNotEmpty
              ? t.id.inSet(conceptIdsFilter.toSet())
              : Constant.bool(true)),
    );
    if (concepts.isEmpty) {
      throw AssessmentException(
        reason: AssessmentErrorReason.invalidState,
        message:
            'Course has no approved concepts available for question generation.',
      );
    }

    if (conceptIdsFilter != null &&
        conceptIdsFilter.toSet().length != concepts.length) {
      throw AssessmentException(
        reason: AssessmentErrorReason.invalidInput,
        message:
            'One or more requested concepts do not exist or are not approved in this course.',
      );
    }

    final conceptIds = concepts.map((c) => c.id!).toSet();
    final sourceRefs = await ConceptSourceReference.db.find(
      session,
      where: (t) => t.conceptId.inSet(conceptIds),
    );
    final chunkIds = sourceRefs.map((r) => r.chunkId).toSet();
    if (chunkIds.isEmpty) {
      throw AssessmentException(
        reason: AssessmentErrorReason.invalidState,
        message: 'Approved concepts lack verified document source chunks.',
      );
    }

    final chunks = await DocumentChunk.db.find(
      session,
      where: (t) => t.id.inSet(chunkIds),
    );
    final chunkById = {for (final c in chunks) c.id!: c};
    final refsByConcept = <UuidValue, List<LlmChunkInput>>{};
    for (final ref in sourceRefs) {
      final chunk = chunkById[ref.chunkId];
      if (chunk == null) continue;
      refsByConcept
          .putIfAbsent(ref.conceptId, () => <LlmChunkInput>[])
          .add(
            LlmChunkInput(
              chunkId: chunk.id!.toString(),
              documentId: chunk.documentId.toString(),
              startPage: chunk.startPage,
              endPage: chunk.endPage,
              text: chunk.extractedText,
            ),
          );
    }

    final inputs = concepts
        .where((c) => (refsByConcept[c.id!] ?? const []).isNotEmpty)
        .map(
          (c) => ApprovedConceptInput(
            conceptId: c.id!.toString(),
            title: c.normalizedName,
            description: c.description,
            difficulty: c.difficulty.name,
            sourceChunks: refsByConcept[c.id!]!,
          ),
        )
        .toList();
    if (inputs.isEmpty) {
      throw AssessmentException(
        reason: AssessmentErrorReason.invalidState,
        message: 'No grounded source chunks were found for selected concepts.',
      );
    }

    final prompt = QuestionGenerationValidator.buildPrompt(
      courseCode: course.code,
      courseTitle: course.title,
      assessmentType: assessmentType.name,
      questionCount: questionCount,
      concepts: inputs,
    );

    final llm =
        llmServiceOverride ??
        GeminiHttpService(apiKey: session.passwords['geminiApiKey']);

    final LlmJsonResponse response;
    try {
      response = await llm.generateStructuredJson(
        systemPrompt: prompt.systemPrompt,
        userPrompt: prompt.userPrompt,
        responseSchema: prompt.responseSchema,
        promptVersion: QuestionGenerationValidator.promptVersion,
      );
    } on LlmException catch (e) {
      await _recordUsage(
        session,
        provider: e.provider,
        modelName: e.modelName,
        inputTokens: null,
        outputTokens: null,
        latencyMs: e.latencyMs,
        succeeded: false,
        errorCode: e.code,
      );
      throw AssessmentException(
        reason: AssessmentErrorReason.llmError,
        message: e.message,
      );
    }

    final List<ValidatedQuestionDraft> drafts;
    try {
      drafts = QuestionGenerationValidator.validateAndGround(
        jsonText: response.jsonText,
        approvedConceptIds: inputs.map((c) => c.conceptId).toSet(),
        allowedChunks: prompt.allowedChunks,
      );
    } on QuestionValidationException catch (e) {
      await _recordUsage(
        session,
        provider: response.usage.provider,
        modelName: response.usage.modelName,
        inputTokens: response.usage.inputTokens,
        outputTokens: response.usage.outputTokens,
        latencyMs: response.usage.latencyMs,
        succeeded: false,
        errorCode: e.code,
      );
      throw AssessmentException(
        reason: AssessmentErrorReason.llmError,
        message: e.message,
      );
    }

    await _recordUsage(
      session,
      provider: response.usage.provider,
      modelName: response.usage.modelName,
      inputTokens: response.usage.inputTokens,
      outputTokens: response.usage.outputTokens,
      latencyMs: response.usage.latencyMs,
      succeeded: true,
    );

    // Persist reusable questions deduplicated by (courseId, fingerprint).
    final persisted = <Question>[];
    final now = DateTime.now().toUtc();
    await session.db.transaction((tx) async {
      final existing = await Question.db.find(
        session,
        where: (t) => t.courseId.equals(course.id!),
        transaction: tx,
      );
      final byFingerprint = {for (final q in existing) q.fingerprint: q};

      for (final draft in drafts) {
        if (excludeFingerprints.contains(draft.fingerprint)) {
          continue;
        }
        final match = byFingerprint[draft.fingerprint];
        if (match != null) {
          if (requireFreshOnly &&
              excludeFingerprints.contains(match.fingerprint)) {
            continue;
          }
          persisted.add(match);
          continue;
        }

        final question = await Question.db.insertRow(
          session,
          Question(
            courseId: course.id!,
            conceptId: UuidValue.fromString(draft.conceptId),
            sourceChunkId: UuidValue.fromString(draft.sourceChunkId),
            sourceDocumentId: UuidValue.fromString(draft.sourceDocumentId),
            sourcePageNumber: draft.sourcePageNumber,
            type: draft.type == 'trueFalse'
                ? QuestionType.trueFalse
                : QuestionType.multipleChoice,
            questionText: draft.questionText,
            difficulty: _parseDifficulty(draft.difficulty),
            marks: draft.marks,
            correctBooleanAnswer: draft.correctBooleanAnswer,
            explanation: draft.explanation,
            fingerprint: draft.fingerprint,
            createdByAi: true,
            modelName: response.usage.modelName,
            promptVersion: QuestionGenerationValidator.promptVersion,
            createdAt: now,
          ),
          transaction: tx,
        );

        if (draft.options.isNotEmpty) {
          await QuestionOption.db.insert(
            session,
            draft.options
                .map(
                  (opt) => QuestionOption(
                    questionId: question.id!,
                    optionText: opt.optionText,
                    optionOrder: opt.optionOrder,
                    isCorrect: opt.isCorrect,
                  ),
                )
                .toList(),
            transaction: tx,
          );
        }

        byFingerprint[draft.fingerprint] = question;
        persisted.add(question);
      }
    });

    return persisted;
  }

  DifficultyLevel _parseDifficulty(String raw) => switch (raw) {
    'easy' => DifficultyLevel.easy,
    'hard' => DifficultyLevel.hard,
    _ => DifficultyLevel.medium,
  };

  Future<void> _recordUsage(
    Session session, {
    required String provider,
    required String modelName,
    required int? inputTokens,
    required int? outputTokens,
    required int latencyMs,
    required bool succeeded,
    String? errorCode,
  }) async {
    await AiUsageLedger.db.insertRow(
      session,
      AiUsageLedger(
        provider: provider,
        modelName: modelName,
        operationType: operationType,
        promptVersion: QuestionGenerationValidator.promptVersion,
        inputTokens: inputTokens,
        outputTokens: outputTokens,
        latencyMs: latencyMs,
        succeeded: succeeded,
        errorCode: errorCode,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }
}
