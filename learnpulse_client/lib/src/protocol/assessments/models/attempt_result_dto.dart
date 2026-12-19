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
import '../../assessments/models/graded_answer_dto.dart' as _ia8daw0e;

/// Post-submission graded attempt summary and per-question explanations.
abstract class AttemptResultDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AttemptResultDto._({
    required this.attempt,
    required this.answers,
  });

  factory AttemptResultDto({
    required _ibks41x3.AttemptSummaryDto attempt,
    required List<_ia8daw0e.GradedAnswerDto> answers,
  }) = _AttemptResultDtoImpl;

  factory AttemptResultDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return AttemptResultDto(
      attempt: _ii81frjq.Protocol().deserialize<_ibks41x3.AttemptSummaryDto>(
        jsonSerialization['attempt'],
      ),
      answers: _ii81frjq.Protocol()
          .deserialize<List<_ia8daw0e.GradedAnswerDto>>(
            jsonSerialization['answers'],
          ),
    );
  }

  _ibks41x3.AttemptSummaryDto attempt;

  List<_ia8daw0e.GradedAnswerDto> answers;

  /// Returns a shallow copy of this [AttemptResultDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AttemptResultDto copyWith({
    _ibks41x3.AttemptSummaryDto? attempt,
    List<_ia8daw0e.GradedAnswerDto>? answers,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AttemptResultDto',
      'attempt': attempt.toJson(),
      'answers': answers.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AttemptResultDto',
      'attempt': attempt.toJsonForProtocol(),
      'answers': answers.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AttemptResultDtoImpl extends AttemptResultDto {
  _AttemptResultDtoImpl({
    required _ibks41x3.AttemptSummaryDto attempt,
    required List<_ia8daw0e.GradedAnswerDto> answers,
  }) : super._(
         attempt: attempt,
         answers: answers,
       );

  /// Returns a shallow copy of this [AttemptResultDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AttemptResultDto copyWith({
    _ibks41x3.AttemptSummaryDto? attempt,
    List<_ia8daw0e.GradedAnswerDto>? answers,
  }) {
    return AttemptResultDto(
      attempt: attempt ?? this.attempt.copyWith(),
      answers: answers ?? this.answers.map((e0) => e0.copyWith()).toList(),
    );
  }
}
