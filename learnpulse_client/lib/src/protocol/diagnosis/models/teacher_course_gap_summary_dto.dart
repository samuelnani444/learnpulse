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
import '../../diagnosis/models/teacher_concept_gap_stat_dto.dart' as _iwio17s7;

/// Anonymized course-wide knowledge gap summary for the owning teacher.
abstract class TeacherCourseGapSummaryDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeacherCourseGapSummaryDto._({
    required this.courseId,
    required this.courseCode,
    required this.enrolledStudentCount,
    required this.diagnosedStudentCount,
    required this.totalActiveGaps,
    required this.conceptStats,
    this.lastUpdatedAt,
  });

  factory TeacherCourseGapSummaryDto({
    required String courseId,
    required String courseCode,
    required int enrolledStudentCount,
    required int diagnosedStudentCount,
    required int totalActiveGaps,
    required List<_iwio17s7.TeacherConceptGapStatDto> conceptStats,
    DateTime? lastUpdatedAt,
  }) = _TeacherCourseGapSummaryDtoImpl;

  factory TeacherCourseGapSummaryDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherCourseGapSummaryDto(
      courseId: jsonSerialization['courseId'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      enrolledStudentCount: jsonSerialization['enrolledStudentCount'] as int,
      diagnosedStudentCount: jsonSerialization['diagnosedStudentCount'] as int,
      totalActiveGaps: jsonSerialization['totalActiveGaps'] as int,
      conceptStats: _ii81frjq.Protocol()
          .deserialize<List<_iwio17s7.TeacherConceptGapStatDto>>(
            jsonSerialization['conceptStats'],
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

  int enrolledStudentCount;

  int diagnosedStudentCount;

  int totalActiveGaps;

  List<_iwio17s7.TeacherConceptGapStatDto> conceptStats;

  DateTime? lastUpdatedAt;

  /// Returns a shallow copy of this [TeacherCourseGapSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherCourseGapSummaryDto copyWith({
    String? courseId,
    String? courseCode,
    int? enrolledStudentCount,
    int? diagnosedStudentCount,
    int? totalActiveGaps,
    List<_iwio17s7.TeacherConceptGapStatDto>? conceptStats,
    DateTime? lastUpdatedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherCourseGapSummaryDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'enrolledStudentCount': enrolledStudentCount,
      'diagnosedStudentCount': diagnosedStudentCount,
      'totalActiveGaps': totalActiveGaps,
      'conceptStats': conceptStats.toJson(valueToJson: (v) => v.toJson()),
      if (lastUpdatedAt != null) 'lastUpdatedAt': lastUpdatedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherCourseGapSummaryDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'enrolledStudentCount': enrolledStudentCount,
      'diagnosedStudentCount': diagnosedStudentCount,
      'totalActiveGaps': totalActiveGaps,
      'conceptStats': conceptStats.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      if (lastUpdatedAt != null) 'lastUpdatedAt': lastUpdatedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TeacherCourseGapSummaryDtoImpl extends TeacherCourseGapSummaryDto {
  _TeacherCourseGapSummaryDtoImpl({
    required String courseId,
    required String courseCode,
    required int enrolledStudentCount,
    required int diagnosedStudentCount,
    required int totalActiveGaps,
    required List<_iwio17s7.TeacherConceptGapStatDto> conceptStats,
    DateTime? lastUpdatedAt,
  }) : super._(
         courseId: courseId,
         courseCode: courseCode,
         enrolledStudentCount: enrolledStudentCount,
         diagnosedStudentCount: diagnosedStudentCount,
         totalActiveGaps: totalActiveGaps,
         conceptStats: conceptStats,
         lastUpdatedAt: lastUpdatedAt,
       );

  /// Returns a shallow copy of this [TeacherCourseGapSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherCourseGapSummaryDto copyWith({
    String? courseId,
    String? courseCode,
    int? enrolledStudentCount,
    int? diagnosedStudentCount,
    int? totalActiveGaps,
    List<_iwio17s7.TeacherConceptGapStatDto>? conceptStats,
    DateTime? lastUpdatedAt = const _isc.$UndefinedDateTime(),
  }) {
    return TeacherCourseGapSummaryDto(
      courseId: courseId ?? this.courseId,
      courseCode: courseCode ?? this.courseCode,
      enrolledStudentCount: enrolledStudentCount ?? this.enrolledStudentCount,
      diagnosedStudentCount:
          diagnosedStudentCount ?? this.diagnosedStudentCount,
      totalActiveGaps: totalActiveGaps ?? this.totalActiveGaps,
      conceptStats:
          conceptStats ?? this.conceptStats.map((e0) => e0.copyWith()).toList(),
      lastUpdatedAt: lastUpdatedAt is _isc.UndefinedSentinel
          ? this.lastUpdatedAt
          : lastUpdatedAt,
    );
  }
}
