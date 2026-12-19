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

/// Anonymized course-level recovery plan analytics for the owning teacher.
abstract class TeacherRecoverySummaryDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeacherRecoverySummaryDto._({
    required this.courseId,
    required this.courseCode,
    required this.enrolledStudentCount,
    required this.studentsWithActivePlanCount,
    required this.totalActivePlans,
    required this.totalCompletedActivities,
    required this.totalActivities,
    required this.commonRecoveryConcepts,
    this.lastUpdatedAt,
  });

  factory TeacherRecoverySummaryDto({
    required String courseId,
    required String courseCode,
    required int enrolledStudentCount,
    required int studentsWithActivePlanCount,
    required int totalActivePlans,
    required int totalCompletedActivities,
    required int totalActivities,
    required List<String> commonRecoveryConcepts,
    DateTime? lastUpdatedAt,
  }) = _TeacherRecoverySummaryDtoImpl;

  factory TeacherRecoverySummaryDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherRecoverySummaryDto(
      courseId: jsonSerialization['courseId'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      enrolledStudentCount: jsonSerialization['enrolledStudentCount'] as int,
      studentsWithActivePlanCount:
          jsonSerialization['studentsWithActivePlanCount'] as int,
      totalActivePlans: jsonSerialization['totalActivePlans'] as int,
      totalCompletedActivities:
          jsonSerialization['totalCompletedActivities'] as int,
      totalActivities: jsonSerialization['totalActivities'] as int,
      commonRecoveryConcepts: _ii81frjq.Protocol().deserialize<List<String>>(
        jsonSerialization['commonRecoveryConcepts'],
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

  int studentsWithActivePlanCount;

  int totalActivePlans;

  int totalCompletedActivities;

  int totalActivities;

  List<String> commonRecoveryConcepts;

  DateTime? lastUpdatedAt;

  /// Returns a shallow copy of this [TeacherRecoverySummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherRecoverySummaryDto copyWith({
    String? courseId,
    String? courseCode,
    int? enrolledStudentCount,
    int? studentsWithActivePlanCount,
    int? totalActivePlans,
    int? totalCompletedActivities,
    int? totalActivities,
    List<String>? commonRecoveryConcepts,
    DateTime? lastUpdatedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherRecoverySummaryDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'enrolledStudentCount': enrolledStudentCount,
      'studentsWithActivePlanCount': studentsWithActivePlanCount,
      'totalActivePlans': totalActivePlans,
      'totalCompletedActivities': totalCompletedActivities,
      'totalActivities': totalActivities,
      'commonRecoveryConcepts': commonRecoveryConcepts.toJson(),
      if (lastUpdatedAt != null) 'lastUpdatedAt': lastUpdatedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherRecoverySummaryDto',
      'courseId': courseId,
      'courseCode': courseCode,
      'enrolledStudentCount': enrolledStudentCount,
      'studentsWithActivePlanCount': studentsWithActivePlanCount,
      'totalActivePlans': totalActivePlans,
      'totalCompletedActivities': totalCompletedActivities,
      'totalActivities': totalActivities,
      'commonRecoveryConcepts': commonRecoveryConcepts.toJson(),
      if (lastUpdatedAt != null) 'lastUpdatedAt': lastUpdatedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TeacherRecoverySummaryDtoImpl extends TeacherRecoverySummaryDto {
  _TeacherRecoverySummaryDtoImpl({
    required String courseId,
    required String courseCode,
    required int enrolledStudentCount,
    required int studentsWithActivePlanCount,
    required int totalActivePlans,
    required int totalCompletedActivities,
    required int totalActivities,
    required List<String> commonRecoveryConcepts,
    DateTime? lastUpdatedAt,
  }) : super._(
         courseId: courseId,
         courseCode: courseCode,
         enrolledStudentCount: enrolledStudentCount,
         studentsWithActivePlanCount: studentsWithActivePlanCount,
         totalActivePlans: totalActivePlans,
         totalCompletedActivities: totalCompletedActivities,
         totalActivities: totalActivities,
         commonRecoveryConcepts: commonRecoveryConcepts,
         lastUpdatedAt: lastUpdatedAt,
       );

  /// Returns a shallow copy of this [TeacherRecoverySummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherRecoverySummaryDto copyWith({
    String? courseId,
    String? courseCode,
    int? enrolledStudentCount,
    int? studentsWithActivePlanCount,
    int? totalActivePlans,
    int? totalCompletedActivities,
    int? totalActivities,
    List<String>? commonRecoveryConcepts,
    DateTime? lastUpdatedAt = const _isc.$UndefinedDateTime(),
  }) {
    return TeacherRecoverySummaryDto(
      courseId: courseId ?? this.courseId,
      courseCode: courseCode ?? this.courseCode,
      enrolledStudentCount: enrolledStudentCount ?? this.enrolledStudentCount,
      studentsWithActivePlanCount:
          studentsWithActivePlanCount ?? this.studentsWithActivePlanCount,
      totalActivePlans: totalActivePlans ?? this.totalActivePlans,
      totalCompletedActivities:
          totalCompletedActivities ?? this.totalCompletedActivities,
      totalActivities: totalActivities ?? this.totalActivities,
      commonRecoveryConcepts:
          commonRecoveryConcepts ??
          this.commonRecoveryConcepts.map((e0) => e0).toList(),
      lastUpdatedAt: lastUpdatedAt is _isc.UndefinedSentinel
          ? this.lastUpdatedAt
          : lastUpdatedAt,
    );
  }
}
