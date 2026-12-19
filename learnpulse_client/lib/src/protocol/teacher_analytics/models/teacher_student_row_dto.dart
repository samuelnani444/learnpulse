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
import '../../courses/models/enrollment_status.dart' as _idksk2kv;
import '../../mastery/models/mastery_band.dart' as _idnk340j;

/// Safe summary row for a student enrolled in a teacher-owned course.
///
/// Uses opaque `studentEnrollmentId` instead of exposing raw `authUserId`.
abstract class TeacherStudentRowDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeacherStudentRowDto._({
    required this.studentEnrollmentId,
    required this.displayName,
    this.program,
    this.yearOfStudy,
    required this.enrollmentStatus,
    required this.assessedConceptCount,
    this.averageMasteryPercent,
    required this.overallBand,
    required this.activeGapCount,
    required this.activeRecoveryProgressPercent,
    required this.completedReassessments,
    this.averageImprovementDelta,
  });

  factory TeacherStudentRowDto({
    required String studentEnrollmentId,
    required String displayName,
    String? program,
    int? yearOfStudy,
    required _idksk2kv.EnrollmentStatus enrollmentStatus,
    required int assessedConceptCount,
    double? averageMasteryPercent,
    required _idnk340j.MasteryBand overallBand,
    required int activeGapCount,
    required double activeRecoveryProgressPercent,
    required int completedReassessments,
    double? averageImprovementDelta,
  }) = _TeacherStudentRowDtoImpl;

  factory TeacherStudentRowDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherStudentRowDto(
      studentEnrollmentId: jsonSerialization['studentEnrollmentId'] as String,
      displayName: jsonSerialization['displayName'] as String,
      program: jsonSerialization['program'] as String?,
      yearOfStudy: jsonSerialization['yearOfStudy'] as int?,
      enrollmentStatus: _idksk2kv.EnrollmentStatus.fromJson(
        (jsonSerialization['enrollmentStatus'] as String),
      ),
      assessedConceptCount: jsonSerialization['assessedConceptCount'] as int,
      averageMasteryPercent:
          (jsonSerialization['averageMasteryPercent'] as num?)?.toDouble(),
      overallBand: _idnk340j.MasteryBand.fromJson(
        (jsonSerialization['overallBand'] as String),
      ),
      activeGapCount: jsonSerialization['activeGapCount'] as int,
      activeRecoveryProgressPercent:
          (jsonSerialization['activeRecoveryProgressPercent'] as num)
              .toDouble(),
      completedReassessments:
          jsonSerialization['completedReassessments'] as int,
      averageImprovementDelta:
          (jsonSerialization['averageImprovementDelta'] as num?)?.toDouble(),
    );
  }

  String studentEnrollmentId;

  String displayName;

  String? program;

  int? yearOfStudy;

  _idksk2kv.EnrollmentStatus enrollmentStatus;

  int assessedConceptCount;

  double? averageMasteryPercent;

  _idnk340j.MasteryBand overallBand;

  int activeGapCount;

  double activeRecoveryProgressPercent;

  int completedReassessments;

  double? averageImprovementDelta;

  /// Returns a shallow copy of this [TeacherStudentRowDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherStudentRowDto copyWith({
    String? studentEnrollmentId,
    String? displayName,
    String? program,
    int? yearOfStudy,
    _idksk2kv.EnrollmentStatus? enrollmentStatus,
    int? assessedConceptCount,
    double? averageMasteryPercent,
    _idnk340j.MasteryBand? overallBand,
    int? activeGapCount,
    double? activeRecoveryProgressPercent,
    int? completedReassessments,
    double? averageImprovementDelta,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherStudentRowDto',
      'studentEnrollmentId': studentEnrollmentId,
      'displayName': displayName,
      if (program != null) 'program': program,
      if (yearOfStudy != null) 'yearOfStudy': yearOfStudy,
      'enrollmentStatus': enrollmentStatus.toJson(),
      'assessedConceptCount': assessedConceptCount,
      if (averageMasteryPercent != null)
        'averageMasteryPercent': averageMasteryPercent,
      'overallBand': overallBand.toJson(),
      'activeGapCount': activeGapCount,
      'activeRecoveryProgressPercent': activeRecoveryProgressPercent,
      'completedReassessments': completedReassessments,
      if (averageImprovementDelta != null)
        'averageImprovementDelta': averageImprovementDelta,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherStudentRowDto',
      'studentEnrollmentId': studentEnrollmentId,
      'displayName': displayName,
      if (program != null) 'program': program,
      if (yearOfStudy != null) 'yearOfStudy': yearOfStudy,
      'enrollmentStatus': enrollmentStatus.toJson(),
      'assessedConceptCount': assessedConceptCount,
      if (averageMasteryPercent != null)
        'averageMasteryPercent': averageMasteryPercent,
      'overallBand': overallBand.toJson(),
      'activeGapCount': activeGapCount,
      'activeRecoveryProgressPercent': activeRecoveryProgressPercent,
      'completedReassessments': completedReassessments,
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

class _TeacherStudentRowDtoImpl extends TeacherStudentRowDto {
  _TeacherStudentRowDtoImpl({
    required String studentEnrollmentId,
    required String displayName,
    String? program,
    int? yearOfStudy,
    required _idksk2kv.EnrollmentStatus enrollmentStatus,
    required int assessedConceptCount,
    double? averageMasteryPercent,
    required _idnk340j.MasteryBand overallBand,
    required int activeGapCount,
    required double activeRecoveryProgressPercent,
    required int completedReassessments,
    double? averageImprovementDelta,
  }) : super._(
         studentEnrollmentId: studentEnrollmentId,
         displayName: displayName,
         program: program,
         yearOfStudy: yearOfStudy,
         enrollmentStatus: enrollmentStatus,
         assessedConceptCount: assessedConceptCount,
         averageMasteryPercent: averageMasteryPercent,
         overallBand: overallBand,
         activeGapCount: activeGapCount,
         activeRecoveryProgressPercent: activeRecoveryProgressPercent,
         completedReassessments: completedReassessments,
         averageImprovementDelta: averageImprovementDelta,
       );

  /// Returns a shallow copy of this [TeacherStudentRowDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherStudentRowDto copyWith({
    String? studentEnrollmentId,
    String? displayName,
    Object? program = _Undefined,
    Object? yearOfStudy = _Undefined,
    _idksk2kv.EnrollmentStatus? enrollmentStatus,
    int? assessedConceptCount,
    Object? averageMasteryPercent = _Undefined,
    _idnk340j.MasteryBand? overallBand,
    int? activeGapCount,
    double? activeRecoveryProgressPercent,
    int? completedReassessments,
    Object? averageImprovementDelta = _Undefined,
  }) {
    return TeacherStudentRowDto(
      studentEnrollmentId: studentEnrollmentId ?? this.studentEnrollmentId,
      displayName: displayName ?? this.displayName,
      program: program is String? ? program : this.program,
      yearOfStudy: yearOfStudy is int? ? yearOfStudy : this.yearOfStudy,
      enrollmentStatus: enrollmentStatus ?? this.enrollmentStatus,
      assessedConceptCount: assessedConceptCount ?? this.assessedConceptCount,
      averageMasteryPercent: averageMasteryPercent is double?
          ? averageMasteryPercent
          : this.averageMasteryPercent,
      overallBand: overallBand ?? this.overallBand,
      activeGapCount: activeGapCount ?? this.activeGapCount,
      activeRecoveryProgressPercent:
          activeRecoveryProgressPercent ?? this.activeRecoveryProgressPercent,
      completedReassessments:
          completedReassessments ?? this.completedReassessments,
      averageImprovementDelta: averageImprovementDelta is double?
          ? averageImprovementDelta
          : this.averageImprovementDelta,
    );
  }
}
