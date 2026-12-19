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
import '../../assessments/models/student_question_dto.dart' as _iac4z0pv;

/// Student-safe assessment view containing no answer keys or explanations.
abstract class StudentAssessmentDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudentAssessmentDto._({
    required this.summary,
    required this.questions,
  });

  factory StudentAssessmentDto({
    required _iogkm901.AssessmentSummaryDto summary,
    required List<_iac4z0pv.StudentQuestionDto> questions,
  }) = _StudentAssessmentDtoImpl;

  factory StudentAssessmentDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return StudentAssessmentDto(
      summary: _ii81frjq.Protocol().deserialize<_iogkm901.AssessmentSummaryDto>(
        jsonSerialization['summary'],
      ),
      questions: _ii81frjq.Protocol()
          .deserialize<List<_iac4z0pv.StudentQuestionDto>>(
            jsonSerialization['questions'],
          ),
    );
  }

  _iogkm901.AssessmentSummaryDto summary;

  List<_iac4z0pv.StudentQuestionDto> questions;

  /// Returns a shallow copy of this [StudentAssessmentDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudentAssessmentDto copyWith({
    _iogkm901.AssessmentSummaryDto? summary,
    List<_iac4z0pv.StudentQuestionDto>? questions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentAssessmentDto',
      'summary': summary.toJson(),
      'questions': questions.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentAssessmentDto',
      'summary': summary.toJsonForProtocol(),
      'questions': questions.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _StudentAssessmentDtoImpl extends StudentAssessmentDto {
  _StudentAssessmentDtoImpl({
    required _iogkm901.AssessmentSummaryDto summary,
    required List<_iac4z0pv.StudentQuestionDto> questions,
  }) : super._(
         summary: summary,
         questions: questions,
       );

  /// Returns a shallow copy of this [StudentAssessmentDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudentAssessmentDto copyWith({
    _iogkm901.AssessmentSummaryDto? summary,
    List<_iac4z0pv.StudentQuestionDto>? questions,
  }) {
    return StudentAssessmentDto(
      summary: summary ?? this.summary.copyWith(),
      questions:
          questions ?? this.questions.map((e0) => e0.copyWith()).toList(),
    );
  }
}
