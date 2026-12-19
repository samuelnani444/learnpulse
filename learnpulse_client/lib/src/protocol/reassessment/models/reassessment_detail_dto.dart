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
import '../../reassessment/models/concept_improvement_dto.dart' as _i58i4jrz;
import '../../reassessment/models/reassessment_summary_dto.dart' as _ine1mu0p;

/// Detailed view of a reassessment session with target concepts and any
/// recorded post-reassessment improvement results.
abstract class ReassessmentDetailDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReassessmentDetailDto._({
    required this.summary,
    required this.targetConceptNames,
    required this.improvements,
  });

  factory ReassessmentDetailDto({
    required _ine1mu0p.ReassessmentSummaryDto summary,
    required List<String> targetConceptNames,
    required List<_i58i4jrz.ConceptImprovementDto> improvements,
  }) = _ReassessmentDetailDtoImpl;

  factory ReassessmentDetailDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ReassessmentDetailDto(
      summary: _ii81frjq.Protocol()
          .deserialize<_ine1mu0p.ReassessmentSummaryDto>(
            jsonSerialization['summary'],
          ),
      targetConceptNames: _ii81frjq.Protocol().deserialize<List<String>>(
        jsonSerialization['targetConceptNames'],
      ),
      improvements: _ii81frjq.Protocol()
          .deserialize<List<_i58i4jrz.ConceptImprovementDto>>(
            jsonSerialization['improvements'],
          ),
    );
  }

  _ine1mu0p.ReassessmentSummaryDto summary;

  List<String> targetConceptNames;

  List<_i58i4jrz.ConceptImprovementDto> improvements;

  /// Returns a shallow copy of this [ReassessmentDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReassessmentDetailDto copyWith({
    _ine1mu0p.ReassessmentSummaryDto? summary,
    List<String>? targetConceptNames,
    List<_i58i4jrz.ConceptImprovementDto>? improvements,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReassessmentDetailDto',
      'summary': summary.toJson(),
      'targetConceptNames': targetConceptNames.toJson(),
      'improvements': improvements.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReassessmentDetailDto',
      'summary': summary.toJsonForProtocol(),
      'targetConceptNames': targetConceptNames.toJson(),
      'improvements': improvements.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ReassessmentDetailDtoImpl extends ReassessmentDetailDto {
  _ReassessmentDetailDtoImpl({
    required _ine1mu0p.ReassessmentSummaryDto summary,
    required List<String> targetConceptNames,
    required List<_i58i4jrz.ConceptImprovementDto> improvements,
  }) : super._(
         summary: summary,
         targetConceptNames: targetConceptNames,
         improvements: improvements,
       );

  /// Returns a shallow copy of this [ReassessmentDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReassessmentDetailDto copyWith({
    _ine1mu0p.ReassessmentSummaryDto? summary,
    List<String>? targetConceptNames,
    List<_i58i4jrz.ConceptImprovementDto>? improvements,
  }) {
    return ReassessmentDetailDto(
      summary: summary ?? this.summary.copyWith(),
      targetConceptNames:
          targetConceptNames ??
          this.targetConceptNames.map((e0) => e0).toList(),
      improvements:
          improvements ?? this.improvements.map((e0) => e0.copyWith()).toList(),
    );
  }
}
