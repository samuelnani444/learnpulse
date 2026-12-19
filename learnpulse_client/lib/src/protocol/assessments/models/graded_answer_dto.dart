/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../assessments/models/question_type.dart' as _ic6tvmvb;

/// Post-submission graded question feedback (never returned prior to submit).
abstract class GradedAnswerDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GradedAnswerDto._({
    required this.questionId,
    this.conceptId,
    required this.type,
    required this.questionText,
    this.selectedOptionId,
    this.selectedBoolean,
    required this.isCorrect,
    required this.awardedMarks,
    required this.maxMarks,
    required this.explanation,
    this.correctOptionId,
    this.correctBooleanAnswer,
  });

  factory GradedAnswerDto({
    required String questionId,
    String? conceptId,
    required _ic6tvmvb.QuestionType type,
    required String questionText,
    String? selectedOptionId,
    bool? selectedBoolean,
    required bool isCorrect,
    required double awardedMarks,
    required double maxMarks,
    required String explanation,
    String? correctOptionId,
    bool? correctBooleanAnswer,
  }) = _GradedAnswerDtoImpl;

  factory GradedAnswerDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return GradedAnswerDto(
      questionId: jsonSerialization['questionId'] as String,
      conceptId: jsonSerialization['conceptId'] as String?,
      type: _ic6tvmvb.QuestionType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      questionText: jsonSerialization['questionText'] as String,
      selectedOptionId: jsonSerialization['selectedOptionId'] as String?,
      selectedBoolean: jsonSerialization['selectedBoolean'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['selectedBoolean'],
            ),
      isCorrect: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isCorrect'],
      ),
      awardedMarks: (jsonSerialization['awardedMarks'] as num).toDouble(),
      maxMarks: (jsonSerialization['maxMarks'] as num).toDouble(),
      explanation: jsonSerialization['explanation'] as String,
      correctOptionId: jsonSerialization['correctOptionId'] as String?,
      correctBooleanAnswer: jsonSerialization['correctBooleanAnswer'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['correctBooleanAnswer'],
            ),
    );
  }

  String questionId;

  String? conceptId;

  _ic6tvmvb.QuestionType type;

  String questionText;

  String? selectedOptionId;

  bool? selectedBoolean;

  bool isCorrect;

  double awardedMarks;

  double maxMarks;

  String explanation;

  String? correctOptionId;

  bool? correctBooleanAnswer;

  /// Returns a shallow copy of this [GradedAnswerDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GradedAnswerDto copyWith({
    String? questionId,
    String? conceptId,
    _ic6tvmvb.QuestionType? type,
    String? questionText,
    String? selectedOptionId,
    bool? selectedBoolean,
    bool? isCorrect,
    double? awardedMarks,
    double? maxMarks,
    String? explanation,
    String? correctOptionId,
    bool? correctBooleanAnswer,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GradedAnswerDto',
      'questionId': questionId,
      if (conceptId != null) 'conceptId': conceptId,
      'type': type.toJson(),
      'questionText': questionText,
      if (selectedOptionId != null) 'selectedOptionId': selectedOptionId,
      if (selectedBoolean != null) 'selectedBoolean': selectedBoolean,
      'isCorrect': isCorrect,
      'awardedMarks': awardedMarks,
      'maxMarks': maxMarks,
      'explanation': explanation,
      if (correctOptionId != null) 'correctOptionId': correctOptionId,
      if (correctBooleanAnswer != null)
        'correctBooleanAnswer': correctBooleanAnswer,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GradedAnswerDto',
      'questionId': questionId,
      if (conceptId != null) 'conceptId': conceptId,
      'type': type.toJson(),
      'questionText': questionText,
      if (selectedOptionId != null) 'selectedOptionId': selectedOptionId,
      if (selectedBoolean != null) 'selectedBoolean': selectedBoolean,
      'isCorrect': isCorrect,
      'awardedMarks': awardedMarks,
      'maxMarks': maxMarks,
      'explanation': explanation,
      if (correctOptionId != null) 'correctOptionId': correctOptionId,
      if (correctBooleanAnswer != null)
        'correctBooleanAnswer': correctBooleanAnswer,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GradedAnswerDtoImpl extends GradedAnswerDto {
  _GradedAnswerDtoImpl({
    required String questionId,
    String? conceptId,
    required _ic6tvmvb.QuestionType type,
    required String questionText,
    String? selectedOptionId,
    bool? selectedBoolean,
    required bool isCorrect,
    required double awardedMarks,
    required double maxMarks,
    required String explanation,
    String? correctOptionId,
    bool? correctBooleanAnswer,
  }) : super._(
         questionId: questionId,
         conceptId: conceptId,
         type: type,
         questionText: questionText,
         selectedOptionId: selectedOptionId,
         selectedBoolean: selectedBoolean,
         isCorrect: isCorrect,
         awardedMarks: awardedMarks,
         maxMarks: maxMarks,
         explanation: explanation,
         correctOptionId: correctOptionId,
         correctBooleanAnswer: correctBooleanAnswer,
       );

  /// Returns a shallow copy of this [GradedAnswerDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GradedAnswerDto copyWith({
    String? questionId,
    Object? conceptId = _Undefined,
    _ic6tvmvb.QuestionType? type,
    String? questionText,
    Object? selectedOptionId = _Undefined,
    Object? selectedBoolean = _Undefined,
    bool? isCorrect,
    double? awardedMarks,
    double? maxMarks,
    String? explanation,
    Object? correctOptionId = _Undefined,
    Object? correctBooleanAnswer = _Undefined,
  }) {
    return GradedAnswerDto(
      questionId: questionId ?? this.questionId,
      conceptId: conceptId is String? ? conceptId : this.conceptId,
      type: type ?? this.type,
      questionText: questionText ?? this.questionText,
      selectedOptionId: selectedOptionId is String?
          ? selectedOptionId
          : this.selectedOptionId,
      selectedBoolean: selectedBoolean is bool?
          ? selectedBoolean
          : this.selectedBoolean,
      isCorrect: isCorrect ?? this.isCorrect,
      awardedMarks: awardedMarks ?? this.awardedMarks,
      maxMarks: maxMarks ?? this.maxMarks,
      explanation: explanation ?? this.explanation,
      correctOptionId: correctOptionId is String?
          ? correctOptionId
          : this.correctOptionId,
      correctBooleanAnswer: correctBooleanAnswer is bool?
          ? correctBooleanAnswer
          : this.correctBooleanAnswer,
    );
  }
}
