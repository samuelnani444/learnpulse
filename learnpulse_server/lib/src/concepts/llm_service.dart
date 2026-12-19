/// Persisted document chunk passed to an [LlmService] (no student PII).
class LlmChunkInput {
  final String chunkId;
  final String documentId;
  final int startPage;
  final int endPage;
  final String text;

  const LlmChunkInput({
    required this.chunkId,
    required this.documentId,
    required this.startPage,
    required this.endPage,
    required this.text,
  });
}

/// Token and latency metadata reported for an AI call (never contains keys).
class LlmUsageMetrics {
  final String provider;
  final String modelName;
  final String promptVersion;
  final int? inputTokens;
  final int? outputTokens;
  final int latencyMs;

  const LlmUsageMetrics({
    required this.provider,
    required this.modelName,
    required this.promptVersion,
    this.inputTokens,
    this.outputTokens,
    required this.latencyMs,
  });
}

/// Raw structured JSON text returned by an [LlmService] prior to validation.
class LlmJsonResponse {
  final String jsonText;
  final LlmUsageMetrics usage;

  const LlmJsonResponse({
    required this.jsonText,
    required this.usage,
  });
}

/// Safe structured exception thrown by [LlmService] implementations.
class LlmException implements Exception {
  final String code;
  final String message;
  final bool isTransient;
  final int latencyMs;
  final String provider;
  final String modelName;

  const LlmException({
    required this.code,
    required this.message,
    required this.isTransient,
    this.latencyMs = 0,
    this.provider = 'unknown',
    this.modelName = 'unknown',
  });

  @override
  String toString() => 'LlmException($code, transient=$isTransient): $message';
}

/// Provider-independent backend abstraction for structured Gemini calls.
abstract interface class LlmService {
  String get providerName;
  String get modelName;

  Future<LlmJsonResponse> extractConceptsJson({
    required String systemPrompt,
    required String userPrompt,
    required Map<String, Object?> responseSchema,
    required String promptVersion,
  });

  /// Executes any bounded structured-JSON generation request (e.g. question
  /// generation) using the same provider, auth headers, retries, and timeouts.
  Future<LlmJsonResponse> generateStructuredJson({
    required String systemPrompt,
    required String userPrompt,
    required Map<String, Object?> responseSchema,
    required String promptVersion,
  });
}
