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
import '../../diagnosis/models/knowledge_gap_dto.dart' as _ijj5lhvy;
import '../../reassessment/models/concept_improvement_dto.dart' as _i58i4jrz;
import '../../reassessment/models/reassessment_summary_dto.dart' as _ine1mu0p;
import '../../recovery/models/recovery_plan_summary_dto.dart' as _i2dlgsnm;
import '../../teacher_analytics/models/teacher_student_row_dto.dart'
    as _ij1uclmc;

/// Authorized student progress detail scoped to a teacher-owned course.
abstract class TeacherStudentDetailDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeacherStudentDetailDto._({
    required this.student,
    this.institution,
    required this.courseId,
    required this.courseCode,
    required this.recentAttempts,
    required this.activeGaps,
    required this.recoveryPlans,
    required this.reassessments,
    required this.improvements,
  });

  factory TeacherStudentDetailDto({
    required _ij1uclmc.TeacherStudentRowDto student,
    String? institution,
    required String courseId,
    required String courseCode,
    required List<_ibks41x3.AttemptSummaryDto> recentAttempts,
    required List<_ijj5lhvy.KnowledgeGapDto> activeGaps,
    required List<_i2dlgsnm.RecoveryPlanSummaryDto> recoveryPlans,
    required List<_ine1mu0p.ReassessmentSummaryDto> reassessments,
    required List<_i58i4jrz.ConceptImprovementDto> improvements,
  }) = _TeacherStudentDetailDtoImpl;

  factory TeacherStudentDetailDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherStudentDetailDto(
      student: _ii81frjq.Protocol().deserialize<_ij1uclmc.TeacherStudentRowDto>(
        jsonSerialization['student'],
      ),
      institution: jsonSerialization['institution'] as String?,
      courseId: jsonSerialization['courseId'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      recentAttempts: _ii81frjq.Protocol()
          .deserialize<List<_ibks41x3.AttemptSummaryDto>>(
            jsonSerialization['recentAttempts'],
          ),
      activeGaps: _ii81frjq.Protocol()
          .deserialize<List<_ijj5lhvy.KnowledgeGapDto>>(
            jsonSerialization['activeGaps'],
          ),
      recoveryPlans: _ii81frjq.Protocol()
          .deserialize<List<_i2dlgsnm.RecoveryPlanSummaryDto>>(
            jsonSerialization['recoveryPlans'],
          ),
      reassessments: _ii81frjq.Protocol()
          .deserialize<List<_ine1mu0p.ReassessmentSummaryDto>>(
            jsonSerialization['reassessments'],
          ),
      improvements: _ii81frjq.Protocol()
          .deserialize<List<_i58i4jrz.ConceptImprovementDto>>(
            jsonSerialization['improvements'],
          ),
    );
  }

  _ij1uclmc.TeacherStudentRowDto student;

  String? institution;

  String courseId;

  String courseCode;

  List<_ibks41x3.AttemptSummaryDto> recentAttempts;

  List<_ijj5lhvy.KnowledgeGapDto> activeGaps;

  List<_i2dlgsnm.RecoveryPlanSummaryDto> recoveryPlans;

  List<_ine1mu0p.ReassessmentSummaryDto> reassessments;

  List<_i58i4jrz.ConceptImprovementDto> improvements;

  /// Returns a shallow copy of this [TeacherStudentDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherStudentDetailDto copyWith({
    _ij1uclmc.TeacherStudentRowDto? student,
    String? institution,
    String? courseId,
    String? courseCode,
    List<_ibks41x3.AttemptSummaryDto>? recentAttempts,
    List<_ijj5lhvy.KnowledgeGapDto>? activeGaps,
    List<_i2dlgsnm.RecoveryPlanSummaryDto>? recoveryPlans,
    List<_ine1mu0p.ReassessmentSummaryDto>? reassessments,
    List<_i58i4jrz.ConceptImprovementDto>? improvements,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherStudentDetailDto',
      'student': student.toJson(),
      if (institution != null) 'institution': institution,
      'courseId': courseId,
      'courseCode': courseCode,
      'recentAttempts': recentAttempts.toJson(valueToJson: (v) => v.toJson()),
      'activeGaps': activeGaps.toJson(valueToJson: (v) => v.toJson()),
      'recoveryPlans': recoveryPlans.toJson(valueToJson: (v) => v.toJson()),
      'reassessments': reassessments.toJson(valueToJson: (v) => v.toJson()),
      'improvements': improvements.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherStudentDetailDto',
      'student': student.toJsonForProtocol(),
      if (institution != null) 'institution': institution,
      'courseId': courseId,
      'courseCode': courseCode,
      'recentAttempts': recentAttempts.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'activeGaps': activeGaps.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recoveryPlans': recoveryPlans.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'reassessments': reassessments.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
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

class _Undefined {}

class _TeacherStudentDetailDtoImpl extends TeacherStudentDetailDto {
  _TeacherStudentDetailDtoImpl({
    required _ij1uclmc.TeacherStudentRowDto student,
    String? institution,
    required String courseId,
    required String courseCode,
    required List<_ibks41x3.AttemptSummaryDto> recentAttempts,
    required List<_ijj5lhvy.KnowledgeGapDto> activeGaps,
    required List<_i2dlgsnm.RecoveryPlanSummaryDto> recoveryPlans,
    required List<_ine1mu0p.ReassessmentSummaryDto> reassessments,
    required List<_i58i4jrz.ConceptImprovementDto> improvements,
  }) : super._(
         student: student,
         institution: institution,
         courseId: courseId,
         courseCode: courseCode,
         recentAttempts: recentAttempts,
         activeGaps: activeGaps,
         recoveryPlans: recoveryPlans,
         reassessments: reassessments,
         improvements: improvements,
       );

  /// Returns a shallow copy of this [TeacherStudentDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherStudentDetailDto copyWith({
    _ij1uclmc.TeacherStudentRowDto? student,
    Object? institution = _Undefined,
    String? courseId,
    String? courseCode,
    List<_ibks41x3.AttemptSummaryDto>? recentAttempts,
    List<_ijj5lhvy.KnowledgeGapDto>? activeGaps,
    List<_i2dlgsnm.RecoveryPlanSummaryDto>? recoveryPlans,
    List<_ine1mu0p.ReassessmentSummaryDto>? reassessments,
    List<_i58i4jrz.ConceptImprovementDto>? improvements,
  }) {
    return TeacherStudentDetailDto(
      student: student ?? this.student.copyWith(),
      institution: institution is String? ? institution : this.institution,
      courseId: courseId ?? this.courseId,
      courseCode: courseCode ?? this.courseCode,
      recentAttempts:
          recentAttempts ??
          this.recentAttempts.map((e0) => e0.copyWith()).toList(),
      activeGaps:
          activeGaps ?? this.activeGaps.map((e0) => e0.copyWith()).toList(),
      recoveryPlans:
          recoveryPlans ??
          this.recoveryPlans.map((e0) => e0.copyWith()).toList(),
      reassessments:
          reassessments ??
          this.reassessments.map((e0) => e0.copyWith()).toList(),
      improvements:
          improvements ?? this.improvements.map((e0) => e0.copyWith()).toList(),
    );
  }
}
