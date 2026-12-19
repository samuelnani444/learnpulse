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

/// Per-concept analytics for a teacher-owned course distinguishing assessed
/// evidence from unassessed students.
abstract class TeacherConceptAnalyticsDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeacherConceptAnalyticsDto._({
    required this.conceptId,
    required this.conceptName,
    required this.assessedStudentCount,
    required this.masteredCount,
    required this.proficientCount,
    required this.developingCount,
    required this.criticalCount,
    required this.unassessedStudentCount,
    this.averageMasteryPercent,
    required this.activeGapCount,
    required this.prerequisiteRelatedGapCount,
    this.averageImprovementDelta,
  });

  factory TeacherConceptAnalyticsDto({
    required String conceptId,
    required String conceptName,
    required int assessedStudentCount,
    required int masteredCount,
    required int proficientCount,
    required int developingCount,
    required int criticalCount,
    required int unassessedStudentCount,
    double? averageMasteryPercent,
    required int activeGapCount,
    required int prerequisiteRelatedGapCount,
    double? averageImprovementDelta,
  }) = _TeacherConceptAnalyticsDtoImpl;

  factory TeacherConceptAnalyticsDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherConceptAnalyticsDto(
      conceptId: jsonSerialization['conceptId'] as String,
      conceptName: jsonSerialization['conceptName'] as String,
      assessedStudentCount: jsonSerialization['assessedStudentCount'] as int,
      masteredCount: jsonSerialization['masteredCount'] as int,
      proficientCount: jsonSerialization['proficientCount'] as int,
      developingCount: jsonSerialization['developingCount'] as int,
      criticalCount: jsonSerialization['criticalCount'] as int,
      unassessedStudentCount:
          jsonSerialization['unassessedStudentCount'] as int,
      averageMasteryPercent:
          (jsonSerialization['averageMasteryPercent'] as num?)?.toDouble(),
      activeGapCount: jsonSerialization['activeGapCount'] as int,
      prerequisiteRelatedGapCount:
          jsonSerialization['prerequisiteRelatedGapCount'] as int,
      averageImprovementDelta:
          (jsonSerialization['averageImprovementDelta'] as num?)?.toDouble(),
    );
  }

  String conceptId;

  String conceptName;

  int assessedStudentCount;

  int masteredCount;

  int proficientCount;

  int developingCount;

  int criticalCount;

  int unassessedStudentCount;

  double? averageMasteryPercent;

  int activeGapCount;

  int prerequisiteRelatedGapCount;

  double? averageImprovementDelta;

  /// Returns a shallow copy of this [TeacherConceptAnalyticsDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherConceptAnalyticsDto copyWith({
    String? conceptId,
    String? conceptName,
    int? assessedStudentCount,
    int? masteredCount,
    int? proficientCount,
    int? developingCount,
    int? criticalCount,
    int? unassessedStudentCount,
    double? averageMasteryPercent,
    int? activeGapCount,
    int? prerequisiteRelatedGapCount,
    double? averageImprovementDelta,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherConceptAnalyticsDto',
      'conceptId': conceptId,
      'conceptName': conceptName,
      'assessedStudentCount': assessedStudentCount,
      'masteredCount': masteredCount,
      'proficientCount': proficientCount,
      'developingCount': developingCount,
      'criticalCount': criticalCount,
      'unassessedStudentCount': unassessedStudentCount,
      if (averageMasteryPercent != null)
        'averageMasteryPercent': averageMasteryPercent,
      'activeGapCount': activeGapCount,
      'prerequisiteRelatedGapCount': prerequisiteRelatedGapCount,
      if (averageImprovementDelta != null)
        'averageImprovementDelta': averageImprovementDelta,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherConceptAnalyticsDto',
      'conceptId': conceptId,
      'conceptName': conceptName,
      'assessedStudentCount': assessedStudentCount,
      'masteredCount': masteredCount,
      'proficientCount': proficientCount,
      'developingCount': developingCount,
      'criticalCount': criticalCount,
      'unassessedStudentCount': unassessedStudentCount,
      if (averageMasteryPercent != null)
        'averageMasteryPercent': averageMasteryPercent,
      'activeGapCount': activeGapCount,
      'prerequisiteRelatedGapCount': prerequisiteRelatedGapCount,
      if (averageImprovementDelta != null)
        'averageImprovementDelta': averageImprovementDelta,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TeacherConceptAnalyticsDtoImpl extends TeacherConceptAnalyticsDto {
  _TeacherConceptAnalyticsDtoImpl({
    required String conceptId,
    required String conceptName,
    required int assessedStudentCount,
    required int masteredCount,
    required int proficientCount,
    required int developingCount,
    required int criticalCount,
    required int unassessedStudentCount,
    double? averageMasteryPercent,
    required int activeGapCount,
    required int prerequisiteRelatedGapCount,
    double? averageImprovementDelta,
  }) : super._(
         conceptId: conceptId,
         conceptName: conceptName,
         assessedStudentCount: assessedStudentCount,
         masteredCount: masteredCount,
         proficientCount: proficientCount,
         developingCount: developingCount,
         criticalCount: criticalCount,
         unassessedStudentCount: unassessedStudentCount,
         averageMasteryPercent: averageMasteryPercent,
         activeGapCount: activeGapCount,
         prerequisiteRelatedGapCount: prerequisiteRelatedGapCount,
         averageImprovementDelta: averageImprovementDelta,
       );

  /// Returns a shallow copy of this [TeacherConceptAnalyticsDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherConceptAnalyticsDto copyWith({
    String? conceptId,
    String? conceptName,
    int? assessedStudentCount,
    int? masteredCount,
    int? proficientCount,
    int? developingCount,
    int? criticalCount,
    int? unassessedStudentCount,
    Object? averageMasteryPercent = _Undefined,
    int? activeGapCount,
    int? prerequisiteRelatedGapCount,
    Object? averageImprovementDelta = _Undefined,
  }) {
    return TeacherConceptAnalyticsDto(
      conceptId: conceptId ?? this.conceptId,
      conceptName: conceptName ?? this.conceptName,
      assessedStudentCount: assessedStudentCount ?? this.assessedStudentCount,
      masteredCount: masteredCount ?? this.masteredCount,
      proficientCount: proficientCount ?? this.proficientCount,
      developingCount: developingCount ?? this.developingCount,
      criticalCount: criticalCount ?? this.criticalCount,
      unassessedStudentCount:
          unassessedStudentCount ?? this.unassessedStudentCount,
      averageMasteryPercent: averageMasteryPercent is double?
          ? averageMasteryPercent
          : this.averageMasteryPercent,
      activeGapCount: activeGapCount ?? this.activeGapCount,
      prerequisiteRelatedGapCount:
          prerequisiteRelatedGapCount ?? this.prerequisiteRelatedGapCount,
      averageImprovementDelta: averageImprovementDelta is double?
          ? averageImprovementDelta
          : this.averageImprovementDelta,
    );
  }
}
