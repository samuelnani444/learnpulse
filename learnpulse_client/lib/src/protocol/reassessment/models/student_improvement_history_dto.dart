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

/// Student's chronological reassessment and improvement history for a course.
abstract class StudentImprovementHistoryDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudentImprovementHistoryDto._({
    required this.courseId,
    required this.courseCode,
    required this.reassessments,
    required this.records,
  });

  factory StudentImprovementHistoryDto({
    required String courseId,
    required String courseCode,
    required List<_ine1mu0p.ReassessmentSummaryDto> reassessments,
    required List<_i58i4jrz.ConceptImprovementDto> records,
  }) = _StudentImprovementHistoryDtoImpl;

  factory StudentImprovementHistoryDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return StudentImprovementHistoryDto(
      courseId: jsonSerialization['courseId'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      reassessments: _ii81frjq.Protocol()
          .deserialize<List<_ine1mu0p.ReassessmentSummaryDto>>(
            jsonSerialization['reassessments'],
          ),
      records: _ii81frjq.Protocol()
          .deserialize<List<_i58i4jrz.ConceptImprovementDto>>(
            jsonSerialization['records'],
          ),
    );
  }

  String courseId;

  String courseCode;

  List<_ine1mu0p.ReassessmentSummaryDto> reassessments;

  List<_i58i4jrz.ConceptImprovementDto> records;

  /// Returns a shallow copy of this [StudentImprovementHistoryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudentImprovementHistoryDto copyWith({
    String? courseId,
    String? courseCode,
    List<_ine1mu0p.ReassessmentSummaryDto>? reassessments,
    List<_i58i4jrz.ConceptImprovementDto>? records,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentImprovementHistoryDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'reassessments': reassessments.toJson(valueToJson: (v) => v.toJson()),
      'records': records.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentImprovementHistoryDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'reassessments': reassessments.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'records': records.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _StudentImprovementHistoryDtoImpl extends StudentImprovementHistoryDto {
  _StudentImprovementHistoryDtoImpl({
    required String courseId,
    required String courseCode,
    required List<_ine1mu0p.ReassessmentSummaryDto> reassessments,
    required List<_i58i4jrz.ConceptImprovementDto> records,
  }) : super._(
         courseId: courseId,
         courseCode: courseCode,
         reassessments: reassessments,
         records: records,
       );

  /// Returns a shallow copy of this [StudentImprovementHistoryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudentImprovementHistoryDto copyWith({
    String? courseId,
    String? courseCode,
    List<_ine1mu0p.ReassessmentSummaryDto>? reassessments,
    List<_i58i4jrz.ConceptImprovementDto>? records,
  }) {
    return StudentImprovementHistoryDto(
      courseId: courseId ?? this.courseId,
      courseCode: courseCode ?? this.courseCode,
      reassessments:
          reassessments ??
          this.reassessments.map((e0) => e0.copyWith()).toList(),
      records: records ?? this.records.map((e0) => e0.copyWith()).toList(),
    );
  }
}
