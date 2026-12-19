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
import '../../courses/models/enrolled_course_summary_dto.dart' as _ifh484qj;
import '../../dashboard/models/learning_activity_dto.dart' as _ijxhto33;
import '../../dashboard/models/learning_overview_metrics_dto.dart' as _iw6dv2gn;
import '../../dashboard/models/progress_trend_point_dto.dart' as _iaswuuft;
import '../../dashboard/models/recommended_activity_dto.dart' as _id8exuom;
import '../../dashboard/models/upcoming_assessment_dto.dart' as _i6lub1qd;
import '../../dashboard/models/weak_concept_item_dto.dart' as _iiyzu3lf;
import '../../profile/models/student_profile_dto.dart' as _i9ik1wrp;

/// Composite Student Dashboard payload aligned with `student_dashboard_contracts.md`.
///
/// `profile` is nullable so newly authenticated students who have not yet
/// completed onboarding receive a truthful empty dashboard instead of an error.
abstract class StudentDashboardDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudentDashboardDto._({
    this.profile,
    required this.overview,
    required this.enrolledCourses,
    required this.upcomingAssessments,
    required this.recentActivities,
    required this.weakConcepts,
    required this.recommendations,
    required this.progressTrends,
  });

  factory StudentDashboardDto({
    _i9ik1wrp.StudentProfileDto? profile,
    required _iw6dv2gn.LearningOverviewMetricsDto overview,
    required List<_ifh484qj.EnrolledCourseSummaryDto> enrolledCourses,
    required List<_i6lub1qd.UpcomingAssessmentDto> upcomingAssessments,
    required List<_ijxhto33.LearningActivityDto> recentActivities,
    required List<_iiyzu3lf.WeakConceptItemDto> weakConcepts,
    required List<_id8exuom.RecommendedActivityDto> recommendations,
    required List<_iaswuuft.ProgressTrendPointDto> progressTrends,
  }) = _StudentDashboardDtoImpl;

  factory StudentDashboardDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudentDashboardDto(
      profile: jsonSerialization['profile'] == null
          ? null
          : _ii81frjq.Protocol().deserialize<_i9ik1wrp.StudentProfileDto>(
              jsonSerialization['profile'],
            ),
      overview: _ii81frjq.Protocol()
          .deserialize<_iw6dv2gn.LearningOverviewMetricsDto>(
            jsonSerialization['overview'],
          ),
      enrolledCourses: _ii81frjq.Protocol()
          .deserialize<List<_ifh484qj.EnrolledCourseSummaryDto>>(
            jsonSerialization['enrolledCourses'],
          ),
      upcomingAssessments: _ii81frjq.Protocol()
          .deserialize<List<_i6lub1qd.UpcomingAssessmentDto>>(
            jsonSerialization['upcomingAssessments'],
          ),
      recentActivities: _ii81frjq.Protocol()
          .deserialize<List<_ijxhto33.LearningActivityDto>>(
            jsonSerialization['recentActivities'],
          ),
      weakConcepts: _ii81frjq.Protocol()
          .deserialize<List<_iiyzu3lf.WeakConceptItemDto>>(
            jsonSerialization['weakConcepts'],
          ),
      recommendations: _ii81frjq.Protocol()
          .deserialize<List<_id8exuom.RecommendedActivityDto>>(
            jsonSerialization['recommendations'],
          ),
      progressTrends: _ii81frjq.Protocol()
          .deserialize<List<_iaswuuft.ProgressTrendPointDto>>(
            jsonSerialization['progressTrends'],
          ),
    );
  }

  _i9ik1wrp.StudentProfileDto? profile;

  _iw6dv2gn.LearningOverviewMetricsDto overview;

  List<_ifh484qj.EnrolledCourseSummaryDto> enrolledCourses;

  List<_i6lub1qd.UpcomingAssessmentDto> upcomingAssessments;

  List<_ijxhto33.LearningActivityDto> recentActivities;

  List<_iiyzu3lf.WeakConceptItemDto> weakConcepts;

  List<_id8exuom.RecommendedActivityDto> recommendations;

  List<_iaswuuft.ProgressTrendPointDto> progressTrends;

  /// Returns a shallow copy of this [StudentDashboardDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudentDashboardDto copyWith({
    _i9ik1wrp.StudentProfileDto? profile =
        const _UndefinedStudentDashboardDto$profile(),
    _iw6dv2gn.LearningOverviewMetricsDto? overview,
    List<_ifh484qj.EnrolledCourseSummaryDto>? enrolledCourses,
    List<_i6lub1qd.UpcomingAssessmentDto>? upcomingAssessments,
    List<_ijxhto33.LearningActivityDto>? recentActivities,
    List<_iiyzu3lf.WeakConceptItemDto>? weakConcepts,
    List<_id8exuom.RecommendedActivityDto>? recommendations,
    List<_iaswuuft.ProgressTrendPointDto>? progressTrends,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentDashboardDto',
      if (profile != null) 'profile': profile?.toJson(),
      'overview': overview.toJson(),
      'enrolledCourses': enrolledCourses.toJson(valueToJson: (v) => v.toJson()),
      'upcomingAssessments': upcomingAssessments.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'recentActivities': recentActivities.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'weakConcepts': weakConcepts.toJson(valueToJson: (v) => v.toJson()),
      'recommendations': recommendations.toJson(valueToJson: (v) => v.toJson()),
      'progressTrends': progressTrends.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentDashboardDto',
      if (profile != null) 'profile': profile?.toJsonForProtocol(),
      'overview': overview.toJsonForProtocol(),
      'enrolledCourses': enrolledCourses.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'upcomingAssessments': upcomingAssessments.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentActivities': recentActivities.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'weakConcepts': weakConcepts.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recommendations': recommendations.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'progressTrends': progressTrends.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedStudentDashboardDto$profile extends _isc.UndefinedSentinel
    implements _i9ik1wrp.StudentProfileDto {
  const _UndefinedStudentDashboardDto$profile();
}

class _StudentDashboardDtoImpl extends StudentDashboardDto {
  _StudentDashboardDtoImpl({
    _i9ik1wrp.StudentProfileDto? profile,
    required _iw6dv2gn.LearningOverviewMetricsDto overview,
    required List<_ifh484qj.EnrolledCourseSummaryDto> enrolledCourses,
    required List<_i6lub1qd.UpcomingAssessmentDto> upcomingAssessments,
    required List<_ijxhto33.LearningActivityDto> recentActivities,
    required List<_iiyzu3lf.WeakConceptItemDto> weakConcepts,
    required List<_id8exuom.RecommendedActivityDto> recommendations,
    required List<_iaswuuft.ProgressTrendPointDto> progressTrends,
  }) : super._(
         profile: profile,
         overview: overview,
         enrolledCourses: enrolledCourses,
         upcomingAssessments: upcomingAssessments,
         recentActivities: recentActivities,
         weakConcepts: weakConcepts,
         recommendations: recommendations,
         progressTrends: progressTrends,
       );

  /// Returns a shallow copy of this [StudentDashboardDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudentDashboardDto copyWith({
    _i9ik1wrp.StudentProfileDto? profile =
        const _UndefinedStudentDashboardDto$profile(),
    _iw6dv2gn.LearningOverviewMetricsDto? overview,
    List<_ifh484qj.EnrolledCourseSummaryDto>? enrolledCourses,
    List<_i6lub1qd.UpcomingAssessmentDto>? upcomingAssessments,
    List<_ijxhto33.LearningActivityDto>? recentActivities,
    List<_iiyzu3lf.WeakConceptItemDto>? weakConcepts,
    List<_id8exuom.RecommendedActivityDto>? recommendations,
    List<_iaswuuft.ProgressTrendPointDto>? progressTrends,
  }) {
    return StudentDashboardDto(
      profile: profile is _isc.UndefinedSentinel
          ? this.profile?.copyWith()
          : profile,
      overview: overview ?? this.overview.copyWith(),
      enrolledCourses:
          enrolledCourses ??
          this.enrolledCourses.map((e0) => e0.copyWith()).toList(),
      upcomingAssessments:
          upcomingAssessments ??
          this.upcomingAssessments.map((e0) => e0.copyWith()).toList(),
      recentActivities:
          recentActivities ??
          this.recentActivities.map((e0) => e0.copyWith()).toList(),
      weakConcepts:
          weakConcepts ?? this.weakConcepts.map((e0) => e0.copyWith()).toList(),
      recommendations:
          recommendations ??
          this.recommendations.map((e0) => e0.copyWith()).toList(),
      progressTrends:
          progressTrends ??
          this.progressTrends.map((e0) => e0.copyWith()).toList(),
    );
  }
}
