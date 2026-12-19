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
import 'package:learnpulse_client/src/protocol/protocol.dart' as _ii81frjq;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../assessments/models/question_type.dart' as _ic6tvmvb;
import '../../assessments/models/teacher_question_option_dto.dart' as _i3mqc4v5;
import '../../concepts/models/difficulty_level.dart' as _iff3k3kv;

/// Teacher-only question detail for reviewing generated drafts before publishing.
abstract class TeacherQuestionDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeacherQuestionDto._({
    required this.questionId,
    this.conceptId,
    required this.type,
    required this.questionText,
    required this.difficulty,
    required this.marks,
    required this.questionOrder,
    required this.options,
    this.correctBooleanAnswer,
    required this.explanation,
    this.sourceDocumentId,
    this.sourcePageNumber,
  });

  factory TeacherQuestionDto({
    required String questionId,
    String? conceptId,
    required _ic6tvmvb.QuestionType type,
    required String questionText,
    required _iff3k3kv.DifficultyLevel difficulty,
    required double marks,
    required int questionOrder,
    required List<_i3mqc4v5.TeacherQuestionOptionDto> options,
    bool? correctBooleanAnswer,
    required String explanation,
    String? sourceDocumentId,
    int? sourcePageNumber,
  }) = _TeacherQuestionDtoImpl;

  factory TeacherQuestionDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return TeacherQuestionDto(
      questionId: jsonSerialization['questionId'] as String,
      conceptId: jsonSerialization['conceptId'] as String?,
      type: _ic6tvmvb.QuestionType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      questionText: jsonSerialization['questionText'] as String,
      difficulty: _iff3k3kv.DifficultyLevel.fromJson(
        (jsonSerialization['difficulty'] as String),
      ),
      marks: (jsonSerialization['marks'] as num).toDouble(),
      questionOrder: jsonSerialization['questionOrder'] as int,
      options: _ii81frjq.Protocol()
          .deserialize<List<_i3mqc4v5.TeacherQuestionOptionDto>>(
            jsonSerialization['options'],
          ),
      correctBooleanAnswer: jsonSerialization['correctBooleanAnswer'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['correctBooleanAnswer'],
            ),
      explanation: jsonSerialization['explanation'] as String,
      sourceDocumentId: jsonSerialization['sourceDocumentId'] as String?,
      sourcePageNumber: jsonSerialization['sourcePageNumber'] as int?,
    );
  }

  String questionId;

  String? conceptId;

  _ic6tvmvb.QuestionType type;

  String questionText;

  _iff3k3kv.DifficultyLevel difficulty;

  double marks;

  int questionOrder;

  List<_i3mqc4v5.TeacherQuestionOptionDto> options;

  bool? correctBooleanAnswer;

  String explanation;

  String? sourceDocumentId;

  int? sourcePageNumber;

  /// Returns a shallow copy of this [TeacherQuestionDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherQuestionDto copyWith({
    String? questionId,
    String? conceptId,
    _ic6tvmvb.QuestionType? type,
    String? questionText,
    _iff3k3kv.DifficultyLevel? difficulty,
    double? marks,
    int? questionOrder,
    List<_i3mqc4v5.TeacherQuestionOptionDto>? options,
    bool? correctBooleanAnswer,
    String? explanation,
    String? sourceDocumentId,
    int? sourcePageNumber,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherQuestionDto',
      'questionId': questionId,
      if (conceptId != null) 'conceptId': conceptId,
      'type': type.toJson(),
      'questionText': questionText,
      'difficulty': difficulty.toJson(),
      'marks': marks,
      'questionOrder': questionOrder,
      'options': options.toJson(valueToJson: (v) => v.toJson()),
      if (correctBooleanAnswer != null)
        'correctBooleanAnswer': correctBooleanAnswer,
      'explanation': explanation,
      if (sourceDocumentId != null) 'sourceDocumentId': sourceDocumentId,
      if (sourcePageNumber != null) 'sourcePageNumber': sourcePageNumber,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherQuestionDto',
      'questionId': questionId,
      if (conceptId != null) 'conceptId': conceptId,
      'type': type.toJson(),
      'questionText': questionText,
      'difficulty': difficulty.toJson(),
      'marks': marks,
      'questionOrder': questionOrder,
      'options': options.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (correctBooleanAnswer != null)
        'correctBooleanAnswer': correctBooleanAnswer,
      'explanation': explanation,
      if (sourceDocumentId != null) 'sourceDocumentId': sourceDocumentId,
      if (sourcePageNumber != null) 'sourcePageNumber': sourcePageNumber,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TeacherQuestionDtoImpl extends TeacherQuestionDto {
  _TeacherQuestionDtoImpl({
    required String questionId,
    String? conceptId,
    required _ic6tvmvb.QuestionType type,
    required String questionText,
    required _iff3k3kv.DifficultyLevel difficulty,
    required double marks,
    required int questionOrder,
    required List<_i3mqc4v5.TeacherQuestionOptionDto> options,
    bool? correctBooleanAnswer,
    required String explanation,
    String? sourceDocumentId,
    int? sourcePageNumber,
  }) : super._(
         questionId: questionId,
         conceptId: conceptId,
         type: type,
         questionText: questionText,
         difficulty: difficulty,
         marks: marks,
         questionOrder: questionOrder,
         options: options,
         correctBooleanAnswer: correctBooleanAnswer,
         explanation: explanation,
         sourceDocumentId: sourceDocumentId,
         sourcePageNumber: sourcePageNumber,
       );

  /// Returns a shallow copy of this [TeacherQuestionDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherQuestionDto copyWith({
    String? questionId,
    Object? conceptId = _Undefined,
    _ic6tvmvb.QuestionType? type,
    String? questionText,
    _iff3k3kv.DifficultyLevel? difficulty,
    double? marks,
    int? questionOrder,
    List<_i3mqc4v5.TeacherQuestionOptionDto>? options,
    Object? correctBooleanAnswer = _Undefined,
    String? explanation,
    Object? sourceDocumentId = _Undefined,
    Object? sourcePageNumber = _Undefined,
  }) {
    return TeacherQuestionDto(
      questionId: questionId ?? this.questionId,
      conceptId: conceptId is String? ? conceptId : this.conceptId,
      type: type ?? this.type,
      questionText: questionText ?? this.questionText,
      difficulty: difficulty ?? this.difficulty,
      marks: marks ?? this.marks,
      questionOrder: questionOrder ?? this.questionOrder,
      options: options ?? this.options.map((e0) => e0.copyWith()).toList(),
      correctBooleanAnswer: correctBooleanAnswer is bool?
          ? correctBooleanAnswer
          : this.correctBooleanAnswer,
      explanation: explanation ?? this.explanation,
      sourceDocumentId: sourceDocumentId is String?
          ? sourceDocumentId
          : this.sourceDocumentId,
      sourcePageNumber: sourcePageNumber is int?
          ? sourcePageNumber
          : this.sourcePageNumber,
    );
  }
}
