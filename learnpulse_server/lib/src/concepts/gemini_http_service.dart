import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'llm_service.dart';

/// Server-only Google Gemini REST API client using `x-goog-api-key` header,
/// structured JSON output (`responseMimeType` + `responseSchema`), explicit
/// timeouts, and bounded exponential backoff on transient failures.
class GeminiHttpService implements LlmService {
  static const String defaultModelName = 'gemini-2.5-flash';
  static const String _baseUrl =
      'https://generativelanguage.googleapis.com/v1beta/models';

  final String? apiKey;
  @override
  final String modelName;
  final Duration requestTimeout;
  final int maxAttempts;
  final Duration baseBackoff;
  final http.Client? httpClient;

  GeminiHttpService({
    required this.apiKey,
    this.modelName = defaultModelName,
    this.requestTimeout = const Duration(seconds: 30),
    this.maxAttempts = 3,
    this.baseBackoff = const Duration(milliseconds: 250),
    this.httpClient,
  });

  @override
  String get providerName => 'google_gemini';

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
    final key = apiKey?.trim();
    if (key == null || key.isEmpty) {
      throw LlmException(
        code: 'missing_api_key',
        message: 'Gemini API key is not configured on the server.',
        isTransient: false,
        provider: providerName,
        modelName: modelName,
      );
    }

    final uri = Uri.parse('$_baseUrl/$modelName:generateContent');
    final body = jsonEncode({
      'systemInstruction': {
        'parts': [
          {'text': systemPrompt},
        ],
      },
      'contents': [
        {
          'role': 'user',
          'parts': [
            {'text': userPrompt},
          ],
        },
      ],
      'generationConfig': {
        'responseMimeType': 'application/json',
        'responseSchema': responseSchema,
        'temperature': 0.1,
      },
    });

    final client = httpClient ?? http.Client();
    final ownsClient = httpClient == null;
    final stopwatch = Stopwatch()..start();

    try {
      for (var attempt = 1; attempt <= maxAttempts; attempt++) {
        try {
          final response = await client
              .post(
                uri,
                headers: {
                  'Content-Type': 'application/json',
                  // Header auth prevents API keys from appearing in URL logs.
                  'x-goog-api-key': key,
                },
                body: body,
              )
              .timeout(requestTimeout);

          final status = response.statusCode;
          if (status == 200) {
            return _parseSuccessResponse(
              response.body,
              promptVersion: promptVersion,
              latencyMs: stopwatch.elapsedMilliseconds,
            );
          }

          final isTransient = status == 429 || (status >= 500 && status <= 599);
          if (!isTransient || attempt >= maxAttempts) {
            throw LlmException(
              code: status == 429
                  ? 'rate_limited'
                  : (isTransient ? 'server_error' : 'invalid_request'),
              message: 'Gemini API returned HTTP $status.',
              isTransient: isTransient,
              latencyMs: stopwatch.elapsedMilliseconds,
              provider: providerName,
              modelName: modelName,
            );
          }
        } on TimeoutException {
          if (attempt >= maxAttempts) {
            throw LlmException(
              code: 'timeout',
              message: 'Gemini API request timed out.',
              isTransient: true,
              latencyMs: stopwatch.elapsedMilliseconds,
              provider: providerName,
              modelName: modelName,
            );
          }
        } on http.ClientException {
          if (attempt >= maxAttempts) {
            throw LlmException(
              code: 'network_error',
              message: 'Transient network error contacting Gemini API.',
              isTransient: true,
              latencyMs: stopwatch.elapsedMilliseconds,
              provider: providerName,
              modelName: modelName,
            );
          }
        }

        final delayMs = baseBackoff.inMilliseconds * (1 << (attempt - 1));
        await Future<void>.delayed(Duration(milliseconds: delayMs));
      }

      throw LlmException(
        code: 'retry_exhausted',
        message: 'Gemini API retries exhausted.',
        isTransient: true,
        latencyMs: stopwatch.elapsedMilliseconds,
        provider: providerName,
        modelName: modelName,
      );
    } finally {
      if (ownsClient) client.close();
    }
  }

  LlmJsonResponse _parseSuccessResponse(
    String rawBody, {
    required String promptVersion,
    required int latencyMs,
  }) {
    final Object? decoded;
    try {
      decoded = jsonDecode(rawBody);
    } on FormatException {
      throw LlmException(
        code: 'malformed_envelope',
        message: 'Gemini API returned non-JSON envelope.',
        isTransient: false,
        latencyMs: latencyMs,
        provider: providerName,
        modelName: modelName,
      );
    }

    if (decoded is! Map<String, dynamic>) {
      throw LlmException(
        code: 'malformed_envelope',
        message: 'Gemini API envelope must be a JSON object.',
        isTransient: false,
        latencyMs: latencyMs,
        provider: providerName,
        modelName: modelName,
      );
    }

    final candidates = decoded['candidates'];
    if (candidates is! List || candidates.isEmpty) {
      throw LlmException(
        code: 'empty_response',
        message: 'Gemini API returned no candidate outputs.',
        isTransient: false,
        latencyMs: latencyMs,
        provider: providerName,
        modelName: modelName,
      );
    }

    final first = candidates.first;
    final content = first is Map ? first['content'] : null;
    final parts = content is Map ? content['parts'] : null;
    final firstPart = parts is List && parts.isNotEmpty ? parts.first : null;
    final text = firstPart is Map ? firstPart['text'] : null;
    if (text is! String || text.trim().isEmpty) {
      throw LlmException(
        code: 'empty_response',
        message: 'Gemini candidate contained no JSON text.',
        isTransient: false,
        latencyMs: latencyMs,
        provider: providerName,
        modelName: modelName,
      );
    }

    int? inputTokens;
    int? outputTokens;
    final usageMeta = decoded['usageMetadata'];
    if (usageMeta is Map) {
      final promptCount = usageMeta['promptTokenCount'];
      final candidateCount = usageMeta['candidatesTokenCount'];
      if (promptCount is int) inputTokens = promptCount;
      if (candidateCount is int) outputTokens = candidateCount;
    }

    return LlmJsonResponse(
      jsonText: text,
      usage: LlmUsageMetrics(
        provider: providerName,
        modelName: modelName,
        promptVersion: promptVersion,
        inputTokens: inputTokens,
        outputTokens: outputTokens,
        latencyMs: latencyMs,
      ),
    );
  }
}
