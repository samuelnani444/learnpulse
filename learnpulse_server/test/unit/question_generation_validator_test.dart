import 'dart:convert';

import 'package:learnpulse_server/src/assessments/question_generation_validator.dart';
import 'package:learnpulse_server/src/concepts/llm_service.dart';
import 'package:test/test.dart';

void main() {
  const chunks = [
    LlmChunkInput(
      chunkId: 'chunk-1',
      documentId: 'doc-1',
      startPage: 1,
      endPage: 2,
      text: 'Binary search divides a sorted array in half each step.',
    ),
  ];
  const approvedConcepts = {'concept-1'};

  Map<String, Object?> validMcq({
    String conceptId = 'concept-1',
    String sourceChunkId = 'chunk-1',
    String sourceDocumentId = 'doc-1',
    int sourcePageNumber = 1,
    String type = 'multipleChoice',
    String difficulty = 'medium',
    String questionText = 'What precondition does binary search require?',
    List<Map<String, Object?>>? options,
  }) => {
    'conceptId': conceptId,
    'sourceDocumentId': sourceDocumentId,
    'sourceChunkId': sourceChunkId,
    'sourcePageNumber': sourcePageNumber,
    'type': type,
    'questionText': questionText,
    'difficulty': difficulty,
    'marks': 2.0,
    'explanation':
        'Binary search relies on sorted ordering to discard half the array.',
    'options':
        options ??
        [
          {'optionText': 'Sorted array', 'isCorrect': true},
          {'optionText': 'Linked list', 'isCorrect': false},
          {'optionText': 'Random order', 'isCorrect': false},
        ],
  };

  group('QuestionGenerationValidator', () {
    test('validates assessment config bounds', () {
      expect(
        () => QuestionGenerationValidator.validateConfig(
          title: 'Diagnostic 1',
          questionCount: 10,
          timeLimitMinutes: 30,
        ),
        returnsNormally,
      );
      expect(
        () => QuestionGenerationValidator.validateConfig(
          title: 'Hi',
          questionCount: 10,
        ),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => QuestionGenerationValidator.validateConfig(
          title: 'Valid Title',
          questionCount: 0,
        ),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => QuestionGenerationValidator.validateConfig(
          title: 'Valid Title',
          questionCount: 31,
        ),
        throwsA(isA<FormatException>()),
      );
    });

    test(
      'validates MCQ and true/false questions grounded in approved concepts',
      () {
        final payload = jsonEncode({
          'questions': [
            validMcq(),
            {
              'conceptId': 'concept-1',
              'sourceDocumentId': 'doc-1',
              'sourceChunkId': 'chunk-1',
              'sourcePageNumber': 2,
              'type': 'trueFalse',
              'questionText':
                  'Binary search runs in logarithmic time on sorted arrays.',
              'difficulty': 'easy',
              'marks': 1.0,
              'explanation': 'Each step halves the remaining search interval.',
              'correctBooleanAnswer': true,
            },
          ],
        });

        final validated = QuestionGenerationValidator.validateAndGround(
          jsonText: payload,
          approvedConceptIds: approvedConcepts,
          allowedChunks: chunks,
        );
        expect(validated, hasLength(2));
        expect(validated[0].type, 'multipleChoice');
        expect(validated[0].options.where((o) => o.isCorrect), hasLength(1));
        expect(validated[1].type, 'trueFalse');
        expect(validated[1].correctBooleanAnswer, isTrue);
      },
    );

    test(
      'rejects unapproved concepts, invalid sources, bad types, and bad difficulty',
      () {
        expect(
          () => QuestionGenerationValidator.validateAndGround(
            jsonText: jsonEncode({
              'questions': [validMcq(conceptId: 'unapproved-concept')],
            }),
            approvedConceptIds: approvedConcepts,
            allowedChunks: chunks,
          ),
          throwsA(
            isA<QuestionValidationException>().having(
              (e) => e.code,
              'code',
              'unapproved_concept',
            ),
          ),
        );

        expect(
          () => QuestionGenerationValidator.validateAndGround(
            jsonText: jsonEncode({
              'questions': [validMcq(sourceChunkId: 'fake-chunk')],
            }),
            approvedConceptIds: approvedConcepts,
            allowedChunks: chunks,
          ),
          throwsA(
            isA<QuestionValidationException>().having(
              (e) => e.code,
              'code',
              'invalid_source_reference',
            ),
          ),
        );

        expect(
          () => QuestionGenerationValidator.validateAndGround(
            jsonText: jsonEncode({
              'questions': [validMcq(sourcePageNumber: 9)],
            }),
            approvedConceptIds: approvedConcepts,
            allowedChunks: chunks,
          ),
          throwsA(
            isA<QuestionValidationException>().having(
              (e) => e.code,
              'code',
              'invalid_source_reference',
            ),
          ),
        );

        expect(
          () => QuestionGenerationValidator.validateAndGround(
            jsonText: jsonEncode({
              'questions': [validMcq(type: 'essay')],
            }),
            approvedConceptIds: approvedConcepts,
            allowedChunks: chunks,
          ),
          throwsA(
            isA<QuestionValidationException>().having(
              (e) => e.code,
              'code',
              'invalid_question_type',
            ),
          ),
        );

        expect(
          () => QuestionGenerationValidator.validateAndGround(
            jsonText: jsonEncode({
              'questions': [validMcq(difficulty: 'extreme')],
            }),
            approvedConceptIds: approvedConcepts,
            allowedChunks: chunks,
          ),
          throwsA(
            isA<QuestionValidationException>().having(
              (e) => e.code,
              'code',
              'invalid_difficulty',
            ),
          ),
        );
      },
    );

    test('rejects invalid MCQ options and duplicate questions', () {
      expect(
        () => QuestionGenerationValidator.validateAndGround(
          jsonText: jsonEncode({
            'questions': [
              validMcq(
                options: [
                  {'optionText': 'Only one', 'isCorrect': true},
                ],
              ),
            ],
          }),
          approvedConceptIds: approvedConcepts,
          allowedChunks: chunks,
        ),
        throwsA(
          isA<QuestionValidationException>().having(
            (e) => e.code,
            'code',
            'invalid_options',
          ),
        ),
      );

      expect(
        () => QuestionGenerationValidator.validateAndGround(
          jsonText: jsonEncode({
            'questions': [
              validMcq(
                options: [
                  {'optionText': 'Option A', 'isCorrect': true},
                  {'optionText': 'Option B', 'isCorrect': true},
                ],
              ),
            ],
          }),
          approvedConceptIds: approvedConcepts,
          allowedChunks: chunks,
        ),
        throwsA(
          isA<QuestionValidationException>().having(
            (e) => e.code,
            'code',
            'invalid_options',
          ),
        ),
      );

      expect(
        () => QuestionGenerationValidator.validateAndGround(
          jsonText: jsonEncode({
            'questions': [
              validMcq(
                questionText: 'What precondition does binary search require?',
              ),
              validMcq(
                questionText:
                    '  what precondition does   binary search require?  ',
              ),
            ],
          }),
          approvedConceptIds: approvedConcepts,
          allowedChunks: chunks,
        ),
        throwsA(
          isA<QuestionValidationException>().having(
            (e) => e.code,
            'code',
            'duplicate_question',
          ),
        ),
      );
    });
  });
}
