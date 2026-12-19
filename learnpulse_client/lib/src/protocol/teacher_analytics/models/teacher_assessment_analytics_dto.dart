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

/// Course-level assessment participation and performance summary.
abstract class TeacherAssessmentAnalyticsDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeacherAssessmentAnalyticsDto._({
    required this.courseId,
    required this.courseCode,
    required this.totalAssessments,
    required this.publishedAssessments,
    required this.draftAssessments,
    required this.totalSubmittedAttempts,
    this.averageScorePercent,
    required this.diagnosticCount,
    required this.practiceCount,
    required this.reassessmentCount,
  });

  factory TeacherAssessmentAnalyticsDto({
    required String courseId,
    required String courseCode,
    required int totalAssessments,
    required int publishedAssessments,
    required int draftAssessments,
    required int totalSubmittedAttempts,
    double? averageScorePercent,
    required int diagnosticCount,
    required int practiceCount,
    required int reassessmentCount,
  }) = _TeacherAssessmentAnalyticsDtoImpl;

  factory TeacherAssessmentAnalyticsDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherAssessmentAnalyticsDto(
      courseId: jsonSerialization['courseId'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      totalAssessments: jsonSerialization['totalAssessments'] as int,
      publishedAssessments: jsonSerialization['publishedAssessments'] as int,
      draftAssessments: jsonSerialization['draftAssessments'] as int,
      totalSubmittedAttempts:
          jsonSerialization['totalSubmittedAttempts'] as int,
      averageScorePercent: (jsonSerialization['averageScorePercent'] as num?)
          ?.toDouble(),
      diagnosticCount: jsonSerialization['diagnosticCount'] as int,
      practiceCount: jsonSerialization['practiceCount'] as int,
      reassessmentCount: jsonSerialization['reassessmentCount'] as int,
    );
  }

  String courseId;

  String courseCode;

  int totalAssessments;

  int publishedAssessments;

  int draftAssessments;

  int totalSubmittedAttempts;

  double? averageScorePercent;

  int diagnosticCount;

  int practiceCount;

  int reassessmentCount;

  /// Returns a shallow copy of this [TeacherAssessmentAnalyticsDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherAssessmentAnalyticsDto copyWith({
    String? courseId,
    String? courseCode,
    int? totalAssessments,
    int? publishedAssessments,
    int? draftAssessments,
    int? totalSubmittedAttempts,
    double? averageScorePercent,
    int? diagnosticCount,
    int? practiceCount,
    int? reassessmentCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherAssessmentAnalyticsDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'totalAssessments': totalAssessments,
      'publishedAssessments': publishedAssessments,
      'draftAssessments': draftAssessments,
      'totalSubmittedAttempts': totalSubmittedAttempts,
      if (averageScorePercent != null)
        'averageScorePercent': averageScorePercent,
      'diagnosticCount': diagnosticCount,
      'practiceCount': practiceCount,
      'reassessmentCount': reassessmentCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherAssessmentAnalyticsDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'totalAssessments': totalAssessments,
      'publishedAssessments': publishedAssessments,
      'draftAssessments': draftAssessments,
      'totalSubmittedAttempts': totalSubmittedAttempts,
      if (averageScorePercent != null)
        'averageScorePercent': averageScorePercent,
      'diagnosticCount': diagnosticCount,
      'practiceCount': practiceCount,
      'reassessmentCount': reassessmentCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TeacherAssessmentAnalyticsDtoImpl extends TeacherAssessmentAnalyticsDto {
  _TeacherAssessmentAnalyticsDtoImpl({
    required String courseId,
    required String courseCode,
    required int totalAssessments,
    required int publishedAssessments,
    required int draftAssessments,
    required int totalSubmittedAttempts,
    double? averageScorePercent,
    required int diagnosticCount,
    required int practiceCount,
    required int reassessmentCount,
  }) : super._(
         courseId: courseId,
         courseCode: courseCode,
         totalAssessments: totalAssessments,
         publishedAssessments: publishedAssessments,
         draftAssessments: draftAssessments,
         totalSubmittedAttempts: totalSubmittedAttempts,
         averageScorePercent: averageScorePercent,
         diagnosticCount: diagnosticCount,
         practiceCount: practiceCount,
         reassessmentCount: reassessmentCount,
       );

  /// Returns a shallow copy of this [TeacherAssessmentAnalyticsDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherAssessmentAnalyticsDto copyWith({
    String? courseId,
    String? courseCode,
    int? totalAssessments,
    int? publishedAssessments,
    int? draftAssessments,
    int? totalSubmittedAttempts,
    Object? averageScorePercent = _Undefined,
    int? diagnosticCount,
    int? practiceCount,
    int? reassessmentCount,
  }) {
    return TeacherAssessmentAnalyticsDto(
      courseId: courseId ?? this.courseId,
      courseCode: courseCode ?? this.courseCode,
      totalAssessments: totalAssessments ?? this.totalAssessments,
      publishedAssessments: publishedAssessments ?? this.publishedAssessments,
      draftAssessments: draftAssessments ?? this.draftAssessments,
      totalSubmittedAttempts:
          totalSubmittedAttempts ?? this.totalSubmittedAttempts,
      averageScorePercent: averageScorePercent is double?
          ? averageScorePercent
          : this.averageScorePercent,
      diagnosticCount: diagnosticCount ?? this.diagnosticCount,
      practiceCount: practiceCount ?? this.practiceCount,
      reassessmentCount: reassessmentCount ?? this.reassessmentCount,
    );
  }
}
