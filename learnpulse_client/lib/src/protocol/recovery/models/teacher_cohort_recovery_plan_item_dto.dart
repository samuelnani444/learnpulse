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
import '../../recovery/models/recovery_plan_status.dart' as _i0eythf0;

/// Cohort row summarizing a student's recovery plan using opaque
/// `studentEnrollmentId` (never exposes raw `authUserId`).
abstract class TeacherCohortRecoveryPlanItemDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeacherCohortRecoveryPlanItemDto._({
    required this.planId,
    required this.studentEnrollmentId,
    required this.studentDisplayName,
    required this.status,
    required this.totalActivityCount,
    required this.completedActivityCount,
    required this.progressPercent,
    required this.estimatedTotalMinutes,
    required this.pinnedCount,
    required this.teacherAssignedCount,
    required this.hasTeacherNote,
    required this.updatedAt,
  });

  factory TeacherCohortRecoveryPlanItemDto({
    required String planId,
    required String studentEnrollmentId,
    required String studentDisplayName,
    required _i0eythf0.RecoveryPlanStatus status,
    required int totalActivityCount,
    required int completedActivityCount,
    required double progressPercent,
    required int estimatedTotalMinutes,
    required int pinnedCount,
    required int teacherAssignedCount,
    required bool hasTeacherNote,
    required DateTime updatedAt,
  }) = _TeacherCohortRecoveryPlanItemDtoImpl;

  factory TeacherCohortRecoveryPlanItemDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherCohortRecoveryPlanItemDto(
      planId: jsonSerialization['planId'] as String,
      studentEnrollmentId: jsonSerialization['studentEnrollmentId'] as String,
      studentDisplayName: jsonSerialization['studentDisplayName'] as String,
      status: _i0eythf0.RecoveryPlanStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      totalActivityCount: jsonSerialization['totalActivityCount'] as int,
      completedActivityCount:
          jsonSerialization['completedActivityCount'] as int,
      progressPercent: (jsonSerialization['progressPercent'] as num).toDouble(),
      estimatedTotalMinutes: jsonSerialization['estimatedTotalMinutes'] as int,
      pinnedCount: jsonSerialization['pinnedCount'] as int,
      teacherAssignedCount: jsonSerialization['teacherAssignedCount'] as int,
      hasTeacherNote: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasTeacherNote'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  String planId;

  String studentEnrollmentId;

  String studentDisplayName;

  _i0eythf0.RecoveryPlanStatus status;

  int totalActivityCount;

  int completedActivityCount;

  double progressPercent;

  int estimatedTotalMinutes;

  int pinnedCount;

  int teacherAssignedCount;

  bool hasTeacherNote;

  DateTime updatedAt;

  /// Returns a shallow copy of this [TeacherCohortRecoveryPlanItemDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherCohortRecoveryPlanItemDto copyWith({
    String? planId,
    String? studentEnrollmentId,
    String? studentDisplayName,
    _i0eythf0.RecoveryPlanStatus? status,
    int? totalActivityCount,
    int? completedActivityCount,
    double? progressPercent,
    int? estimatedTotalMinutes,
    int? pinnedCount,
    int? teacherAssignedCount,
    bool? hasTeacherNote,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherCohortRecoveryPlanItemDto',
      'planId': planId,
      'studentEnrollmentId': studentEnrollmentId,
      'studentDisplayName': studentDisplayName,
      'status': status.toJson(),
      'totalActivityCount': totalActivityCount,
      'completedActivityCount': completedActivityCount,
      'progressPercent': progressPercent,
      'estimatedTotalMinutes': estimatedTotalMinutes,
      'pinnedCount': pinnedCount,
      'teacherAssignedCount': teacherAssignedCount,
      'hasTeacherNote': hasTeacherNote,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherCohortRecoveryPlanItemDto',
      'planId': planId,
      'studentEnrollmentId': studentEnrollmentId,
      'studentDisplayName': studentDisplayName,
      'status': status.toJson(),
      'totalActivityCount': totalActivityCount,
      'completedActivityCount': completedActivityCount,
      'progressPercent': progressPercent,
      'estimatedTotalMinutes': estimatedTotalMinutes,
      'pinnedCount': pinnedCount,
      'teacherAssignedCount': teacherAssignedCount,
      'hasTeacherNote': hasTeacherNote,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TeacherCohortRecoveryPlanItemDtoImpl
    extends TeacherCohortRecoveryPlanItemDto {
  _TeacherCohortRecoveryPlanItemDtoImpl({
    required String planId,
    required String studentEnrollmentId,
    required String studentDisplayName,
    required _i0eythf0.RecoveryPlanStatus status,
    required int totalActivityCount,
    required int completedActivityCount,
    required double progressPercent,
    required int estimatedTotalMinutes,
    required int pinnedCount,
    required int teacherAssignedCount,
    required bool hasTeacherNote,
    required DateTime updatedAt,
  }) : super._(
         planId: planId,
         studentEnrollmentId: studentEnrollmentId,
         studentDisplayName: studentDisplayName,
         status: status,
         totalActivityCount: totalActivityCount,
         completedActivityCount: completedActivityCount,
         progressPercent: progressPercent,
         estimatedTotalMinutes: estimatedTotalMinutes,
         pinnedCount: pinnedCount,
         teacherAssignedCount: teacherAssignedCount,
         hasTeacherNote: hasTeacherNote,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [TeacherCohortRecoveryPlanItemDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherCohortRecoveryPlanItemDto copyWith({
    String? planId,
    String? studentEnrollmentId,
    String? studentDisplayName,
    _i0eythf0.RecoveryPlanStatus? status,
    int? totalActivityCount,
    int? completedActivityCount,
    double? progressPercent,
    int? estimatedTotalMinutes,
    int? pinnedCount,
    int? teacherAssignedCount,
    bool? hasTeacherNote,
    DateTime? updatedAt,
  }) {
    return TeacherCohortRecoveryPlanItemDto(
      planId: planId ?? this.planId,
      studentEnrollmentId: studentEnrollmentId ?? this.studentEnrollmentId,
      studentDisplayName: studentDisplayName ?? this.studentDisplayName,
      status: status ?? this.status,
      totalActivityCount: totalActivityCount ?? this.totalActivityCount,
      completedActivityCount:
          completedActivityCount ?? this.completedActivityCount,
      progressPercent: progressPercent ?? this.progressPercent,
      estimatedTotalMinutes:
          estimatedTotalMinutes ?? this.estimatedTotalMinutes,
      pinnedCount: pinnedCount ?? this.pinnedCount,
      teacherAssignedCount: teacherAssignedCount ?? this.teacherAssignedCount,
      hasTeacherNote: hasTeacherNote ?? this.hasTeacherNote,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
