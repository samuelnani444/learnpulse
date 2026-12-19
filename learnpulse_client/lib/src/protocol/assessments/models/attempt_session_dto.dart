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
import '../../assessments/models/attempt_summary_dto.dart' as _ibks41x3;
import '../../assessments/models/saved_answer_dto.dart' as _ibftiwva;
import '../../assessments/models/student_assessment_dto.dart' as _ienztzdn;

/// Active student attempt session with safe questions and saved answers.
abstract class AttemptSessionDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AttemptSessionDto._({
    required this.attempt,
    required this.assessment,
    required this.savedAnswers,
  });

  factory AttemptSessionDto({
    required _ibks41x3.AttemptSummaryDto attempt,
    required _ienztzdn.StudentAssessmentDto assessment,
    required List<_ibftiwva.SavedAnswerDto> savedAnswers,
  }) = _AttemptSessionDtoImpl;

  factory AttemptSessionDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return AttemptSessionDto(
      attempt: _ii81frjq.Protocol().deserialize<_ibks41x3.AttemptSummaryDto>(
        jsonSerialization['attempt'],
      ),
      assessment: _ii81frjq.Protocol()
          .deserialize<_ienztzdn.StudentAssessmentDto>(
            jsonSerialization['assessment'],
          ),
      savedAnswers: _ii81frjq.Protocol()
          .deserialize<List<_ibftiwva.SavedAnswerDto>>(
            jsonSerialization['savedAnswers'],
          ),
    );
  }

  _ibks41x3.AttemptSummaryDto attempt;

  _ienztzdn.StudentAssessmentDto assessment;

  List<_ibftiwva.SavedAnswerDto> savedAnswers;

  /// Returns a shallow copy of this [AttemptSessionDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AttemptSessionDto copyWith({
    _ibks41x3.AttemptSummaryDto? attempt,
    _ienztzdn.StudentAssessmentDto? assessment,
    List<_ibftiwva.SavedAnswerDto>? savedAnswers,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AttemptSessionDto',
      'attempt': attempt.toJson(),
      'assessment': assessment.toJson(),
      'savedAnswers': savedAnswers.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AttemptSessionDto',
      'attempt': attempt.toJsonForProtocol(),
      'assessment': assessment.toJsonForProtocol(),
      'savedAnswers': savedAnswers.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AttemptSessionDtoImpl extends AttemptSessionDto {
  _AttemptSessionDtoImpl({
    required _ibks41x3.AttemptSummaryDto attempt,
    required _ienztzdn.StudentAssessmentDto assessment,
    required List<_ibftiwva.SavedAnswerDto> savedAnswers,
  }) : super._(
         attempt: attempt,
         assessment: assessment,
         savedAnswers: savedAnswers,
       );

  /// Returns a shallow copy of this [AttemptSessionDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AttemptSessionDto copyWith({
    _ibks41x3.AttemptSummaryDto? attempt,
    _ienztzdn.StudentAssessmentDto? assessment,
    List<_ibftiwva.SavedAnswerDto>? savedAnswers,
  }) {
    return AttemptSessionDto(
      attempt: attempt ?? this.attempt.copyWith(),
      assessment: assessment ?? this.assessment.copyWith(),
      savedAnswers:
          savedAnswers ?? this.savedAnswers.map((e0) => e0.copyWith()).toList(),
    );
  }
}
