import 'llm_service.dart';

/// Deterministic offline fake [LlmService] for unit and integration tests.
class FakeLlmService implements LlmService {
  final List<String> recordedSystemPrompts = [];
  final List<String> recordedUserPrompts = [];
  final List<Future<LlmJsonResponse> Function()> _handlers = [];

  @override
  final String providerName;
  @override
  final String modelName;

  FakeLlmService({
    this.providerName = 'fake_llm',
    this.modelName = 'fake-gemini-2.5-flash',
  });

  void enqueueJson(
    String jsonText, {
    int? inputTokens = 100,
    int? outputTokens = 50,
    int latencyMs = 10,
  }) {
    _handlers.add(() async {
      return LlmJsonResponse(
        jsonText: jsonText,
        usage: LlmUsageMetrics(
          provider: providerName,
          modelName: modelName,
          promptVersion: 'test-v1',
          inputTokens: inputTokens,
          outputTokens: outputTokens,
          latencyMs: latencyMs,
        ),
      );
    });
  }

  void enqueueError(LlmException error) {
    _handlers.add(() async => throw error);
  }

  @override
  Future<LlmJsonResponse> extractConceptsJson({
    required String systemPrompt,
    required String userPrompt,
    required Map<String, Object?> responseSchema,
    required String promptVersion,
  }) => generateStructuredJson(
    systemPrompt: systemPrompt,
    userPrompt: userPrompt,
    responseSchema: responseSchema,
    promptVersion: promptVersion,
  );

  @override
  Future<LlmJsonResponse> generateStructuredJson({
    required String systemPrompt,
    required String userPrompt,
    required Map<String, Object?> responseSchema,
    required String promptVersion,
  }) async {
    recordedSystemPrompts.add(systemPrompt);
    recordedUserPrompts.add(userPrompt);
    if (_handlers.isEmpty) {
      return LlmJsonResponse(
        jsonText: '{"concepts":[]}',
        usage: LlmUsageMetrics(
          provider: providerName,
          modelName: modelName,
          promptVersion: promptVersion,
          inputTokens: 0,
          outputTokens: 0,
          latencyMs: 0,
        ),
      );
    }
    return _handlers.removeAt(0)();
  }
}
