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
import '../../assessments/models/student_question_option_dto.dart' as _ix5ztzfe;
import '../../concepts/models/difficulty_level.dart' as _iff3k3kv;

/// Student-safe question DTO omitting answer keys and explanations before submit.
abstract class StudentQuestionDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudentQuestionDto._({
    required this.questionId,
    this.conceptId,
    required this.type,
    required this.questionText,
    required this.difficulty,
    required this.marks,
    required this.questionOrder,
    required this.options,
  });

  factory StudentQuestionDto({
    required String questionId,
    String? conceptId,
    required _ic6tvmvb.QuestionType type,
    required String questionText,
    required _iff3k3kv.DifficultyLevel difficulty,
    required double marks,
    required int questionOrder,
    required List<_ix5ztzfe.StudentQuestionOptionDto> options,
  }) = _StudentQuestionDtoImpl;

  factory StudentQuestionDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudentQuestionDto(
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
          .deserialize<List<_ix5ztzfe.StudentQuestionOptionDto>>(
            jsonSerialization['options'],
          ),
    );
  }

  String questionId;

  String? conceptId;

  _ic6tvmvb.QuestionType type;

  String questionText;

  _iff3k3kv.DifficultyLevel difficulty;

  double marks;

  int questionOrder;

  List<_ix5ztzfe.StudentQuestionOptionDto> options;

  /// Returns a shallow copy of this [StudentQuestionDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudentQuestionDto copyWith({
    String? questionId,
    String? conceptId,
    _ic6tvmvb.QuestionType? type,
    String? questionText,
    _iff3k3kv.DifficultyLevel? difficulty,
    double? marks,
    int? questionOrder,
    List<_ix5ztzfe.StudentQuestionOptionDto>? options,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentQuestionDto',
      'questionId': questionId,
      if (conceptId != null) 'conceptId': conceptId,
      'type': type.toJson(),
      'questionText': questionText,
      'difficulty': difficulty.toJson(),
      'marks': marks,
      'questionOrder': questionOrder,
      'options': options.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentQuestionDto',
      'questionId': questionId,
      if (conceptId != null) 'conceptId': conceptId,
      'type': type.toJson(),
      'questionText': questionText,
      'difficulty': difficulty.toJson(),
      'marks': marks,
      'questionOrder': questionOrder,
      'options': options.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudentQuestionDtoImpl extends StudentQuestionDto {
  _StudentQuestionDtoImpl({
    required String questionId,
    String? conceptId,
    required _ic6tvmvb.QuestionType type,
    required String questionText,
    required _iff3k3kv.DifficultyLevel difficulty,
    required double marks,
    required int questionOrder,
    required List<_ix5ztzfe.StudentQuestionOptionDto> options,
  }) : super._(
         questionId: questionId,
         conceptId: conceptId,
         type: type,
         questionText: questionText,
         difficulty: difficulty,
         marks: marks,
         questionOrder: questionOrder,
         options: options,
       );

  /// Returns a shallow copy of this [StudentQuestionDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudentQuestionDto copyWith({
    String? questionId,
    Object? conceptId = _Undefined,
    _ic6tvmvb.QuestionType? type,
    String? questionText,
    _iff3k3kv.DifficultyLevel? difficulty,
    double? marks,
    int? questionOrder,
    List<_ix5ztzfe.StudentQuestionOptionDto>? options,
  }) {
    return StudentQuestionDto(
      questionId: questionId ?? this.questionId,
      conceptId: conceptId is String? ? conceptId : this.conceptId,
      type: type ?? this.type,
      questionText: questionText ?? this.questionText,
      difficulty: difficulty ?? this.difficulty,
      marks: marks ?? this.marks,
      questionOrder: questionOrder ?? this.questionOrder,
      options: options ?? this.options.map((e0) => e0.copyWith()).toList(),
    );
  }
}
