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

/// Client-safe summary of reassessment improvement for a student in a course.
abstract class CourseImprovementSummaryDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CourseImprovementSummaryDto._({
    required this.courseId,
    required this.courseCode,
    required this.algorithmVersion,
    required this.totalReassessmentSessions,
    required this.completedReassessments,
    required this.measuredConceptCount,
    required this.improvedCount,
    required this.unchangedCount,
    required this.declinedCount,
    required this.insufficientEvidenceCount,
    this.averageImprovementDelta,
    this.lastEvaluatedAt,
  });

  factory CourseImprovementSummaryDto({
    required String courseId,
    required String courseCode,
    required String algorithmVersion,
    required int totalReassessmentSessions,
    required int completedReassessments,
    required int measuredConceptCount,
    required int improvedCount,
    required int unchangedCount,
    required int declinedCount,
    required int insufficientEvidenceCount,
    double? averageImprovementDelta,
    DateTime? lastEvaluatedAt,
  }) = _CourseImprovementSummaryDtoImpl;

  factory CourseImprovementSummaryDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CourseImprovementSummaryDto(
      courseId: jsonSerialization['courseId'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      algorithmVersion: jsonSerialization['algorithmVersion'] as String,
      totalReassessmentSessions:
          jsonSerialization['totalReassessmentSessions'] as int,
      completedReassessments:
          jsonSerialization['completedReassessments'] as int,
      measuredConceptCount: jsonSerialization['measuredConceptCount'] as int,
      improvedCount: jsonSerialization['improvedCount'] as int,
      unchangedCount: jsonSerialization['unchangedCount'] as int,
      declinedCount: jsonSerialization['declinedCount'] as int,
      insufficientEvidenceCount:
          jsonSerialization['insufficientEvidenceCount'] as int,
      averageImprovementDelta:
          (jsonSerialization['averageImprovementDelta'] as num?)?.toDouble(),
      lastEvaluatedAt: jsonSerialization['lastEvaluatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastEvaluatedAt'],
            ),
    );
  }

  String courseId;

  String courseCode;

  String algorithmVersion;

  int totalReassessmentSessions;

  int completedReassessments;

  int measuredConceptCount;

  int improvedCount;

  int unchangedCount;

  int declinedCount;

  int insufficientEvidenceCount;

  double? averageImprovementDelta;

  DateTime? lastEvaluatedAt;

  /// Returns a shallow copy of this [CourseImprovementSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CourseImprovementSummaryDto copyWith({
    String? courseId,
    String? courseCode,
    String? algorithmVersion,
    int? totalReassessmentSessions,
    int? completedReassessments,
    int? measuredConceptCount,
    int? improvedCount,
    int? unchangedCount,
    int? declinedCount,
    int? insufficientEvidenceCount,
    double? averageImprovementDelta,
    DateTime? lastEvaluatedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CourseImprovementSummaryDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'algorithmVersion': algorithmVersion,
      'totalReassessmentSessions': totalReassessmentSessions,
      'completedReassessments': completedReassessments,
      'measuredConceptCount': measuredConceptCount,
      'improvedCount': improvedCount,
      'unchangedCount': unchangedCount,
      'declinedCount': declinedCount,
      'insufficientEvidenceCount': insufficientEvidenceCount,
      if (averageImprovementDelta != null)
        'averageImprovementDelta': averageImprovementDelta,
      if (lastEvaluatedAt != null) 'lastEvaluatedAt': lastEvaluatedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CourseImprovementSummaryDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'algorithmVersion': algorithmVersion,
      'totalReassessmentSessions': totalReassessmentSessions,
      'completedReassessments': completedReassessments,
      'measuredConceptCount': measuredConceptCount,
      'improvedCount': improvedCount,
      'unchangedCount': unchangedCount,
      'declinedCount': declinedCount,
      'insufficientEvidenceCount': insufficientEvidenceCount,
      if (averageImprovementDelta != null)
        'averageImprovementDelta': averageImprovementDelta,
      if (lastEvaluatedAt != null) 'lastEvaluatedAt': lastEvaluatedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CourseImprovementSummaryDtoImpl extends CourseImprovementSummaryDto {
  _CourseImprovementSummaryDtoImpl({
    required String courseId,
    required String courseCode,
    required String algorithmVersion,
    required int totalReassessmentSessions,
    required int completedReassessments,
    required int measuredConceptCount,
    required int improvedCount,
    required int unchangedCount,
    required int declinedCount,
    required int insufficientEvidenceCount,
    double? averageImprovementDelta,
    DateTime? lastEvaluatedAt,
  }) : super._(
         courseId: courseId,
         courseCode: courseCode,
         algorithmVersion: algorithmVersion,
         totalReassessmentSessions: totalReassessmentSessions,
         completedReassessments: completedReassessments,
         measuredConceptCount: measuredConceptCount,
         improvedCount: improvedCount,
         unchangedCount: unchangedCount,
         declinedCount: declinedCount,
         insufficientEvidenceCount: insufficientEvidenceCount,
         averageImprovementDelta: averageImprovementDelta,
         lastEvaluatedAt: lastEvaluatedAt,
       );

  /// Returns a shallow copy of this [CourseImprovementSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CourseImprovementSummaryDto copyWith({
    String? courseId,
    String? courseCode,
    String? algorithmVersion,
    int? totalReassessmentSessions,
    int? completedReassessments,
    int? measuredConceptCount,
    int? improvedCount,
    int? unchangedCount,
    int? declinedCount,
    int? insufficientEvidenceCount,
    Object? averageImprovementDelta = _Undefined,
    DateTime? lastEvaluatedAt = const _isc.$UndefinedDateTime(),
  }) {
    return CourseImprovementSummaryDto(
      courseId: courseId ?? this.courseId,
      courseCode: courseCode ?? this.courseCode,
      algorithmVersion: algorithmVersion ?? this.algorithmVersion,
      totalReassessmentSessions:
          totalReassessmentSessions ?? this.totalReassessmentSessions,
      completedReassessments:
          completedReassessments ?? this.completedReassessments,
      measuredConceptCount: measuredConceptCount ?? this.measuredConceptCount,
      improvedCount: improvedCount ?? this.improvedCount,
      unchangedCount: unchangedCount ?? this.unchangedCount,
      declinedCount: declinedCount ?? this.declinedCount,
      insufficientEvidenceCount:
          insufficientEvidenceCount ?? this.insufficientEvidenceCount,
      averageImprovementDelta: averageImprovementDelta is double?
          ? averageImprovementDelta
          : this.averageImprovementDelta,
      lastEvaluatedAt: lastEvaluatedAt is _isc.UndefinedSentinel
          ? this.lastEvaluatedAt
          : lastEvaluatedAt,
    );
  }
}
