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

/// Course-wide analytics summary for the owning teacher.
abstract class TeacherCourseAnalyticsDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeacherCourseAnalyticsDto._({
    required this.courseId,
    required this.courseCode,
    required this.title,
    required this.enrolledStudentCount,
    required this.assessedStudentCount,
    required this.unassessedStudentCount,
    required this.assessmentCount,
    required this.completedAttemptCount,
    this.averageAssessmentScorePercent,
    this.averageMasteryPercent,
    required this.bandDistribution,
    required this.activeGapCount,
    required this.recoveryCompletionPercent,
    required this.completedReassessments,
    this.averageImprovementDelta,
    required this.weakestConceptNames,
    this.lastUpdatedAt,
  });

  factory TeacherCourseAnalyticsDto({
    required String courseId,
    required String courseCode,
    required String title,
    required int enrolledStudentCount,
    required int assessedStudentCount,
    required int unassessedStudentCount,
    required int assessmentCount,
    required int completedAttemptCount,
    double? averageAssessmentScorePercent,
    double? averageMasteryPercent,
    required Map<String, int> bandDistribution,
    required int activeGapCount,
    required double recoveryCompletionPercent,
    required int completedReassessments,
    double? averageImprovementDelta,
    required List<String> weakestConceptNames,
    DateTime? lastUpdatedAt,
  }) = _TeacherCourseAnalyticsDtoImpl;

  factory TeacherCourseAnalyticsDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherCourseAnalyticsDto(
      courseId: jsonSerialization['courseId'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      title: jsonSerialization['title'] as String,
      enrolledStudentCount: jsonSerialization['enrolledStudentCount'] as int,
      assessedStudentCount: jsonSerialization['assessedStudentCount'] as int,
      unassessedStudentCount:
          jsonSerialization['unassessedStudentCount'] as int,
      assessmentCount: jsonSerialization['assessmentCount'] as int,
      completedAttemptCount: jsonSerialization['completedAttemptCount'] as int,
      averageAssessmentScorePercent:
          (jsonSerialization['averageAssessmentScorePercent'] as num?)
              ?.toDouble(),
      averageMasteryPercent:
          (jsonSerialization['averageMasteryPercent'] as num?)?.toDouble(),
      bandDistribution: _ii81frjq.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['bandDistribution'],
      ),
      activeGapCount: jsonSerialization['activeGapCount'] as int,
      recoveryCompletionPercent:
          (jsonSerialization['recoveryCompletionPercent'] as num).toDouble(),
      completedReassessments:
          jsonSerialization['completedReassessments'] as int,
      averageImprovementDelta:
          (jsonSerialization['averageImprovementDelta'] as num?)?.toDouble(),
      weakestConceptNames: _ii81frjq.Protocol().deserialize<List<String>>(
        jsonSerialization['weakestConceptNames'],
      ),
      lastUpdatedAt: jsonSerialization['lastUpdatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastUpdatedAt'],
            ),
    );
  }

  String courseId;

  String courseCode;

  String title;

  int enrolledStudentCount;

  int assessedStudentCount;

  int unassessedStudentCount;

  int assessmentCount;

  int completedAttemptCount;

  double? averageAssessmentScorePercent;

  double? averageMasteryPercent;

  Map<String, int> bandDistribution;

  int activeGapCount;

  double recoveryCompletionPercent;

  int completedReassessments;

  double? averageImprovementDelta;

  List<String> weakestConceptNames;

  DateTime? lastUpdatedAt;

  /// Returns a shallow copy of this [TeacherCourseAnalyticsDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherCourseAnalyticsDto copyWith({
    String? courseId,
    String? courseCode,
    String? title,
    int? enrolledStudentCount,
    int? assessedStudentCount,
    int? unassessedStudentCount,
    int? assessmentCount,
    int? completedAttemptCount,
    double? averageAssessmentScorePercent,
    double? averageMasteryPercent,
    Map<String, int>? bandDistribution,
    int? activeGapCount,
    double? recoveryCompletionPercent,
    int? completedReassessments,
    double? averageImprovementDelta,
    List<String>? weakestConceptNames,
    DateTime? lastUpdatedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherCourseAnalyticsDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'title': title,
      'enrolledStudentCount': enrolledStudentCount,
      'assessedStudentCount': assessedStudentCount,
      'unassessedStudentCount': unassessedStudentCount,
      'assessmentCount': assessmentCount,
      'completedAttemptCount': completedAttemptCount,
      if (averageAssessmentScorePercent != null)
        'averageAssessmentScorePercent': averageAssessmentScorePercent,
      if (averageMasteryPercent != null)
        'averageMasteryPercent': averageMasteryPercent,
      'bandDistribution': bandDistribution.toJson(),
      'activeGapCount': activeGapCount,
      'recoveryCompletionPercent': recoveryCompletionPercent,
      'completedReassessments': completedReassessments,
      if (averageImprovementDelta != null)
        'averageImprovementDelta': averageImprovementDelta,
      'weakestConceptNames': weakestConceptNames.toJson(),
      if (lastUpdatedAt != null) 'lastUpdatedAt': lastUpdatedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherCourseAnalyticsDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'title': title,
      'enrolledStudentCount': enrolledStudentCount,
      'assessedStudentCount': assessedStudentCount,
      'unassessedStudentCount': unassessedStudentCount,
      'assessmentCount': assessmentCount,
      'completedAttemptCount': completedAttemptCount,
      if (averageAssessmentScorePercent != null)
        'averageAssessmentScorePercent': averageAssessmentScorePercent,
      if (averageMasteryPercent != null)
        'averageMasteryPercent': averageMasteryPercent,
      'bandDistribution': bandDistribution.toJson(),
      'activeGapCount': activeGapCount,
      'recoveryCompletionPercent': recoveryCompletionPercent,
      'completedReassessments': completedReassessments,
      if (averageImprovementDelta != null)
        'averageImprovementDelta': averageImprovementDelta,
      'weakestConceptNames': weakestConceptNames.toJson(),
      if (lastUpdatedAt != null) 'lastUpdatedAt': lastUpdatedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TeacherCourseAnalyticsDtoImpl extends TeacherCourseAnalyticsDto {
  _TeacherCourseAnalyticsDtoImpl({
    required String courseId,
    required String courseCode,
    required String title,
    required int enrolledStudentCount,
    required int assessedStudentCount,
    required int unassessedStudentCount,
    required int assessmentCount,
    required int completedAttemptCount,
    double? averageAssessmentScorePercent,
    double? averageMasteryPercent,
    required Map<String, int> bandDistribution,
    required int activeGapCount,
    required double recoveryCompletionPercent,
    required int completedReassessments,
    double? averageImprovementDelta,
    required List<String> weakestConceptNames,
    DateTime? lastUpdatedAt,
  }) : super._(
         courseId: courseId,
         courseCode: courseCode,
         title: title,
         enrolledStudentCount: enrolledStudentCount,
         assessedStudentCount: assessedStudentCount,
         unassessedStudentCount: unassessedStudentCount,
         assessmentCount: assessmentCount,
         completedAttemptCount: completedAttemptCount,
         averageAssessmentScorePercent: averageAssessmentScorePercent,
         averageMasteryPercent: averageMasteryPercent,
         bandDistribution: bandDistribution,
         activeGapCount: activeGapCount,
         recoveryCompletionPercent: recoveryCompletionPercent,
         completedReassessments: completedReassessments,
         averageImprovementDelta: averageImprovementDelta,
         weakestConceptNames: weakestConceptNames,
         lastUpdatedAt: lastUpdatedAt,
       );

  /// Returns a shallow copy of this [TeacherCourseAnalyticsDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherCourseAnalyticsDto copyWith({
    String? courseId,
    String? courseCode,
    String? title,
    int? enrolledStudentCount,
    int? assessedStudentCount,
    int? unassessedStudentCount,
    int? assessmentCount,
    int? completedAttemptCount,
    Object? averageAssessmentScorePercent = _Undefined,
    Object? averageMasteryPercent = _Undefined,
    Map<String, int>? bandDistribution,
    int? activeGapCount,
    double? recoveryCompletionPercent,
    int? completedReassessments,
    Object? averageImprovementDelta = _Undefined,
    List<String>? weakestConceptNames,
    DateTime? lastUpdatedAt = const _isc.$UndefinedDateTime(),
  }) {
    return TeacherCourseAnalyticsDto(
      courseId: courseId ?? this.courseId,
      courseCode: courseCode ?? this.courseCode,
      title: title ?? this.title,
      enrolledStudentCount: enrolledStudentCount ?? this.enrolledStudentCount,
      assessedStudentCount: assessedStudentCount ?? this.assessedStudentCount,
      unassessedStudentCount:
          unassessedStudentCount ?? this.unassessedStudentCount,
      assessmentCount: assessmentCount ?? this.assessmentCount,
      completedAttemptCount:
          completedAttemptCount ?? this.completedAttemptCount,
      averageAssessmentScorePercent: averageAssessmentScorePercent is double?
          ? averageAssessmentScorePercent
          : this.averageAssessmentScorePercent,
      averageMasteryPercent: averageMasteryPercent is double?
          ? averageMasteryPercent
          : this.averageMasteryPercent,
      bandDistribution:
          bandDistribution ??
          this.bandDistribution.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      activeGapCount: activeGapCount ?? this.activeGapCount,
      recoveryCompletionPercent:
          recoveryCompletionPercent ?? this.recoveryCompletionPercent,
      completedReassessments:
          completedReassessments ?? this.completedReassessments,
      averageImprovementDelta: averageImprovementDelta is double?
          ? averageImprovementDelta
          : this.averageImprovementDelta,
      weakestConceptNames:
          weakestConceptNames ??
          this.weakestConceptNames.map((e0) => e0).toList(),
      lastUpdatedAt: lastUpdatedAt is _isc.UndefinedSentinel
          ? this.lastUpdatedAt
          : lastUpdatedAt,
    );
  }
}
