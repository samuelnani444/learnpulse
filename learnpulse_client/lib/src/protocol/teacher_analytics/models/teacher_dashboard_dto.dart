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
import '../../courses/models/teacher_course_summary_dto.dart' as _i67obwth;

/// High-level teacher dashboard summary aggregated strictly across courses
/// owned by the authenticated teacher.
abstract class TeacherDashboardDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeacherDashboardDto._({
    required this.totalOwnedCourses,
    required this.publishedCourses,
    required this.totalActiveEnrollments,
    required this.totalAssessments,
    required this.studentsWithEvidenceCount,
    this.averageCourseMasteryPercent,
    required this.bandDistribution,
    required this.totalActiveKnowledgeGaps,
    required this.totalCompletedRecoveryActivities,
    required this.totalRecoveryActivities,
    required this.completedReassessments,
    this.averageImprovementDelta,
    required this.courses,
    this.lastUpdatedAt,
  });

  factory TeacherDashboardDto({
    required int totalOwnedCourses,
    required int publishedCourses,
    required int totalActiveEnrollments,
    required int totalAssessments,
    required int studentsWithEvidenceCount,
    double? averageCourseMasteryPercent,
    required Map<String, int> bandDistribution,
    required int totalActiveKnowledgeGaps,
    required int totalCompletedRecoveryActivities,
    required int totalRecoveryActivities,
    required int completedReassessments,
    double? averageImprovementDelta,
    required List<_i67obwth.TeacherCourseSummaryDto> courses,
    DateTime? lastUpdatedAt,
  }) = _TeacherDashboardDtoImpl;

  factory TeacherDashboardDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return TeacherDashboardDto(
      totalOwnedCourses: jsonSerialization['totalOwnedCourses'] as int,
      publishedCourses: jsonSerialization['publishedCourses'] as int,
      totalActiveEnrollments:
          jsonSerialization['totalActiveEnrollments'] as int,
      totalAssessments: jsonSerialization['totalAssessments'] as int,
      studentsWithEvidenceCount:
          jsonSerialization['studentsWithEvidenceCount'] as int,
      averageCourseMasteryPercent:
          (jsonSerialization['averageCourseMasteryPercent'] as num?)
              ?.toDouble(),
      bandDistribution: _ii81frjq.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['bandDistribution'],
      ),
      totalActiveKnowledgeGaps:
          jsonSerialization['totalActiveKnowledgeGaps'] as int,
      totalCompletedRecoveryActivities:
          jsonSerialization['totalCompletedRecoveryActivities'] as int,
      totalRecoveryActivities:
          jsonSerialization['totalRecoveryActivities'] as int,
      completedReassessments:
          jsonSerialization['completedReassessments'] as int,
      averageImprovementDelta:
          (jsonSerialization['averageImprovementDelta'] as num?)?.toDouble(),
      courses: _ii81frjq.Protocol()
          .deserialize<List<_i67obwth.TeacherCourseSummaryDto>>(
            jsonSerialization['courses'],
          ),
      lastUpdatedAt: jsonSerialization['lastUpdatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastUpdatedAt'],
            ),
    );
  }

  int totalOwnedCourses;

  int publishedCourses;

  int totalActiveEnrollments;

  int totalAssessments;

  int studentsWithEvidenceCount;

  double? averageCourseMasteryPercent;

  Map<String, int> bandDistribution;

  int totalActiveKnowledgeGaps;

  int totalCompletedRecoveryActivities;

  int totalRecoveryActivities;

  int completedReassessments;

  double? averageImprovementDelta;

  List<_i67obwth.TeacherCourseSummaryDto> courses;

  DateTime? lastUpdatedAt;

  /// Returns a shallow copy of this [TeacherDashboardDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherDashboardDto copyWith({
    int? totalOwnedCourses,
    int? publishedCourses,
    int? totalActiveEnrollments,
    int? totalAssessments,
    int? studentsWithEvidenceCount,
    double? averageCourseMasteryPercent,
    Map<String, int>? bandDistribution,
    int? totalActiveKnowledgeGaps,
    int? totalCompletedRecoveryActivities,
    int? totalRecoveryActivities,
    int? completedReassessments,
    double? averageImprovementDelta,
    List<_i67obwth.TeacherCourseSummaryDto>? courses,
    DateTime? lastUpdatedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherDashboardDto',
      'totalOwnedCourses': totalOwnedCourses,
      'publishedCourses': publishedCourses,
      'totalActiveEnrollments': totalActiveEnrollments,
      'totalAssessments': totalAssessments,
      'studentsWithEvidenceCount': studentsWithEvidenceCount,
      if (averageCourseMasteryPercent != null)
        'averageCourseMasteryPercent': averageCourseMasteryPercent,
      'bandDistribution': bandDistribution.toJson(),
      'totalActiveKnowledgeGaps': totalActiveKnowledgeGaps,
      'totalCompletedRecoveryActivities': totalCompletedRecoveryActivities,
      'totalRecoveryActivities': totalRecoveryActivities,
      'completedReassessments': completedReassessments,
      if (averageImprovementDelta != null)
        'averageImprovementDelta': averageImprovementDelta,
      'courses': courses.toJson(valueToJson: (v) => v.toJson()),
      if (lastUpdatedAt != null) 'lastUpdatedAt': lastUpdatedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherDashboardDto',
      'totalOwnedCourses': totalOwnedCourses,
      'publishedCourses': publishedCourses,
      'totalActiveEnrollments': totalActiveEnrollments,
      'totalAssessments': totalAssessments,
      'studentsWithEvidenceCount': studentsWithEvidenceCount,
      if (averageCourseMasteryPercent != null)
        'averageCourseMasteryPercent': averageCourseMasteryPercent,
      'bandDistribution': bandDistribution.toJson(),
      'totalActiveKnowledgeGaps': totalActiveKnowledgeGaps,
      'totalCompletedRecoveryActivities': totalCompletedRecoveryActivities,
      'totalRecoveryActivities': totalRecoveryActivities,
      'completedReassessments': completedReassessments,
      if (averageImprovementDelta != null)
        'averageImprovementDelta': averageImprovementDelta,
      'courses': courses.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (lastUpdatedAt != null) 'lastUpdatedAt': lastUpdatedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TeacherDashboardDtoImpl extends TeacherDashboardDto {
  _TeacherDashboardDtoImpl({
    required int totalOwnedCourses,
    required int publishedCourses,
    required int totalActiveEnrollments,
    required int totalAssessments,
    required int studentsWithEvidenceCount,
    double? averageCourseMasteryPercent,
    required Map<String, int> bandDistribution,
    required int totalActiveKnowledgeGaps,
    required int totalCompletedRecoveryActivities,
    required int totalRecoveryActivities,
    required int completedReassessments,
    double? averageImprovementDelta,
    required List<_i67obwth.TeacherCourseSummaryDto> courses,
    DateTime? lastUpdatedAt,
  }) : super._(
         totalOwnedCourses: totalOwnedCourses,
         publishedCourses: publishedCourses,
         totalActiveEnrollments: totalActiveEnrollments,
         totalAssessments: totalAssessments,
         studentsWithEvidenceCount: studentsWithEvidenceCount,
         averageCourseMasteryPercent: averageCourseMasteryPercent,
         bandDistribution: bandDistribution,
         totalActiveKnowledgeGaps: totalActiveKnowledgeGaps,
         totalCompletedRecoveryActivities: totalCompletedRecoveryActivities,
         totalRecoveryActivities: totalRecoveryActivities,
         completedReassessments: completedReassessments,
         averageImprovementDelta: averageImprovementDelta,
         courses: courses,
         lastUpdatedAt: lastUpdatedAt,
       );

  /// Returns a shallow copy of this [TeacherDashboardDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherDashboardDto copyWith({
    int? totalOwnedCourses,
    int? publishedCourses,
    int? totalActiveEnrollments,
    int? totalAssessments,
    int? studentsWithEvidenceCount,
    Object? averageCourseMasteryPercent = _Undefined,
    Map<String, int>? bandDistribution,
    int? totalActiveKnowledgeGaps,
    int? totalCompletedRecoveryActivities,
    int? totalRecoveryActivities,
    int? completedReassessments,
    Object? averageImprovementDelta = _Undefined,
    List<_i67obwth.TeacherCourseSummaryDto>? courses,
    DateTime? lastUpdatedAt = const _isc.$UndefinedDateTime(),
  }) {
    return TeacherDashboardDto(
      totalOwnedCourses: totalOwnedCourses ?? this.totalOwnedCourses,
      publishedCourses: publishedCourses ?? this.publishedCourses,
      totalActiveEnrollments:
          totalActiveEnrollments ?? this.totalActiveEnrollments,
      totalAssessments: totalAssessments ?? this.totalAssessments,
      studentsWithEvidenceCount:
          studentsWithEvidenceCount ?? this.studentsWithEvidenceCount,
      averageCourseMasteryPercent: averageCourseMasteryPercent is double?
          ? averageCourseMasteryPercent
          : this.averageCourseMasteryPercent,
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
      totalActiveKnowledgeGaps:
          totalActiveKnowledgeGaps ?? this.totalActiveKnowledgeGaps,
      totalCompletedRecoveryActivities:
          totalCompletedRecoveryActivities ??
          this.totalCompletedRecoveryActivities,
      totalRecoveryActivities:
          totalRecoveryActivities ?? this.totalRecoveryActivities,
      completedReassessments:
          completedReassessments ?? this.completedReassessments,
      averageImprovementDelta: averageImprovementDelta is double?
          ? averageImprovementDelta
          : this.averageImprovementDelta,
      courses: courses ?? this.courses.map((e0) => e0.copyWith()).toList(),
      lastUpdatedAt: lastUpdatedAt is _isc.UndefinedSentinel
          ? this.lastUpdatedAt
          : lastUpdatedAt,
    );
  }
}
