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
import '../../mastery/models/mastery_band.dart' as _idnk340j;

/// Aggregated learning overview metrics aligned with the Student Dashboard contract.
abstract class LearningOverviewMetricsDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LearningOverviewMetricsDto._({
    required this.enrolledCoursesCount,
    required this.overallProgressPercent,
    required this.averageMasteryPercent,
    required this.overallBand,
    required this.masteryDeltaPercent,
    required this.bandDistribution,
  });

  factory LearningOverviewMetricsDto({
    required int enrolledCoursesCount,
    required double overallProgressPercent,
    required double averageMasteryPercent,
    required _idnk340j.MasteryBand overallBand,
    required double masteryDeltaPercent,
    required Map<String, int> bandDistribution,
  }) = _LearningOverviewMetricsDtoImpl;

  factory LearningOverviewMetricsDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return LearningOverviewMetricsDto(
      enrolledCoursesCount: jsonSerialization['enrolledCoursesCount'] as int,
      overallProgressPercent:
          (jsonSerialization['overallProgressPercent'] as num).toDouble(),
      averageMasteryPercent: (jsonSerialization['averageMasteryPercent'] as num)
          .toDouble(),
      overallBand: _idnk340j.MasteryBand.fromJson(
        (jsonSerialization['overallBand'] as String),
      ),
      masteryDeltaPercent: (jsonSerialization['masteryDeltaPercent'] as num)
          .toDouble(),
      bandDistribution: _ii81frjq.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['bandDistribution'],
      ),
    );
  }

  int enrolledCoursesCount;

  double overallProgressPercent;

  double averageMasteryPercent;

  _idnk340j.MasteryBand overallBand;

  double masteryDeltaPercent;

  Map<String, int> bandDistribution;

  /// Returns a shallow copy of this [LearningOverviewMetricsDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LearningOverviewMetricsDto copyWith({
    int? enrolledCoursesCount,
    double? overallProgressPercent,
    double? averageMasteryPercent,
    _idnk340j.MasteryBand? overallBand,
    double? masteryDeltaPercent,
    Map<String, int>? bandDistribution,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearningOverviewMetricsDto',
      'enrolledCoursesCount': enrolledCoursesCount,
      'overallProgressPercent': overallProgressPercent,
      'averageMasteryPercent': averageMasteryPercent,
      'overallBand': overallBand.toJson(),
      'masteryDeltaPercent': masteryDeltaPercent,
      'bandDistribution': bandDistribution.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LearningOverviewMetricsDto',
      'enrolledCoursesCount': enrolledCoursesCount,
      'overallProgressPercent': overallProgressPercent,
      'averageMasteryPercent': averageMasteryPercent,
      'overallBand': overallBand.toJson(),
      'masteryDeltaPercent': masteryDeltaPercent,
      'bandDistribution': bandDistribution.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LearningOverviewMetricsDtoImpl extends LearningOverviewMetricsDto {
  _LearningOverviewMetricsDtoImpl({
    required int enrolledCoursesCount,
    required double overallProgressPercent,
    required double averageMasteryPercent,
    required _idnk340j.MasteryBand overallBand,
    required double masteryDeltaPercent,
    required Map<String, int> bandDistribution,
  }) : super._(
         enrolledCoursesCount: enrolledCoursesCount,
         overallProgressPercent: overallProgressPercent,
         averageMasteryPercent: averageMasteryPercent,
         overallBand: overallBand,
         masteryDeltaPercent: masteryDeltaPercent,
         bandDistribution: bandDistribution,
       );

  /// Returns a shallow copy of this [LearningOverviewMetricsDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LearningOverviewMetricsDto copyWith({
    int? enrolledCoursesCount,
    double? overallProgressPercent,
    double? averageMasteryPercent,
    _idnk340j.MasteryBand? overallBand,
    double? masteryDeltaPercent,
    Map<String, int>? bandDistribution,
  }) {
    return LearningOverviewMetricsDto(
      enrolledCoursesCount: enrolledCoursesCount ?? this.enrolledCoursesCount,
      overallProgressPercent:
          overallProgressPercent ?? this.overallProgressPercent,
      averageMasteryPercent:
          averageMasteryPercent ?? this.averageMasteryPercent,
      overallBand: overallBand ?? this.overallBand,
      masteryDeltaPercent: masteryDeltaPercent ?? this.masteryDeltaPercent,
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
    );
  }
}
