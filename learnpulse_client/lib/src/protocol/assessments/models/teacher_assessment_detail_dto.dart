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
import '../../assessments/models/assessment_summary_dto.dart' as _iogkm901;
import '../../assessments/models/teacher_question_dto.dart' as _intyhk8k;

/// Teacher-only assessment view including answer keys for draft review.
abstract class TeacherAssessmentDetailDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeacherAssessmentDetailDto._({
    required this.summary,
    required this.questions,
  });

  factory TeacherAssessmentDetailDto({
    required _iogkm901.AssessmentSummaryDto summary,
    required List<_intyhk8k.TeacherQuestionDto> questions,
  }) = _TeacherAssessmentDetailDtoImpl;

  factory TeacherAssessmentDetailDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherAssessmentDetailDto(
      summary: _ii81frjq.Protocol().deserialize<_iogkm901.AssessmentSummaryDto>(
        jsonSerialization['summary'],
      ),
      questions: _ii81frjq.Protocol()
          .deserialize<List<_intyhk8k.TeacherQuestionDto>>(
            jsonSerialization['questions'],
          ),
    );
  }

  _iogkm901.AssessmentSummaryDto summary;

  List<_intyhk8k.TeacherQuestionDto> questions;

  /// Returns a shallow copy of this [TeacherAssessmentDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherAssessmentDetailDto copyWith({
    _iogkm901.AssessmentSummaryDto? summary,
    List<_intyhk8k.TeacherQuestionDto>? questions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherAssessmentDetailDto',
      'summary': summary.toJson(),
      'questions': questions.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherAssessmentDetailDto',
      'summary': summary.toJsonForProtocol(),
      'questions': questions.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TeacherAssessmentDetailDtoImpl extends TeacherAssessmentDetailDto {
  _TeacherAssessmentDetailDtoImpl({
    required _iogkm901.AssessmentSummaryDto summary,
    required List<_intyhk8k.TeacherQuestionDto> questions,
  }) : super._(
         summary: summary,
         questions: questions,
       );

  /// Returns a shallow copy of this [TeacherAssessmentDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherAssessmentDetailDto copyWith({
    _iogkm901.AssessmentSummaryDto? summary,
    List<_intyhk8k.TeacherQuestionDto>? questions,
  }) {
    return TeacherAssessmentDetailDto(
      summary: summary ?? this.summary.copyWith(),
      questions:
          questions ?? this.questions.map((e0) => e0.copyWith()).toList(),
    );
  }
}
