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

/// Client-safe summary of a student's recovery plan.
///
/// Intentionally omits `studentAuthUserId` and internal diagnosis fingerprints.
abstract class RecoveryPlanSummaryDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RecoveryPlanSummaryDto._({
    required this.planId,
    required this.courseId,
    required this.courseCode,
    required this.title,
    required this.description,
    required this.status,
    required this.diagnosisVersion,
    required this.planGenerationVersion,
    required this.aiEnriched,
    required this.totalActivityCount,
    required this.completedActivityCount,
    required this.progressPercent,
    required this.estimatedTotalMinutes,
    this.teacherNote,
    this.teacherNoteUpdatedAt,
    required this.createdAt,
    required this.updatedAt,
    this.startedAt,
    this.completedAt,
  });

  factory RecoveryPlanSummaryDto({
    required String planId,
    required String courseId,
    required String courseCode,
    required String title,
    required String description,
    required _i0eythf0.RecoveryPlanStatus status,
    required String diagnosisVersion,
    required String planGenerationVersion,
    required bool aiEnriched,
    required int totalActivityCount,
    required int completedActivityCount,
    required double progressPercent,
    required int estimatedTotalMinutes,
    String? teacherNote,
    DateTime? teacherNoteUpdatedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? startedAt,
    DateTime? completedAt,
  }) = _RecoveryPlanSummaryDtoImpl;

  factory RecoveryPlanSummaryDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return RecoveryPlanSummaryDto(
      planId: jsonSerialization['planId'] as String,
      courseId: jsonSerialization['courseId'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      status: _i0eythf0.RecoveryPlanStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      diagnosisVersion: jsonSerialization['diagnosisVersion'] as String,
      planGenerationVersion:
          jsonSerialization['planGenerationVersion'] as String,
      aiEnriched: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['aiEnriched'],
      ),
      totalActivityCount: jsonSerialization['totalActivityCount'] as int,
      completedActivityCount:
          jsonSerialization['completedActivityCount'] as int,
      progressPercent: (jsonSerialization['progressPercent'] as num).toDouble(),
      estimatedTotalMinutes: jsonSerialization['estimatedTotalMinutes'] as int,
      teacherNote: jsonSerialization['teacherNote'] as String?,
      teacherNoteUpdatedAt: jsonSerialization['teacherNoteUpdatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['teacherNoteUpdatedAt'],
            ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  String planId;

  String courseId;

  String courseCode;

  String title;

  String description;

  _i0eythf0.RecoveryPlanStatus status;

  String diagnosisVersion;

  String planGenerationVersion;

  bool aiEnriched;

  int totalActivityCount;

  int completedActivityCount;

  double progressPercent;

  int estimatedTotalMinutes;

  String? teacherNote;

  DateTime? teacherNoteUpdatedAt;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? startedAt;

  DateTime? completedAt;

  /// Returns a shallow copy of this [RecoveryPlanSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecoveryPlanSummaryDto copyWith({
    String? planId,
    String? courseId,
    String? courseCode,
    String? title,
    String? description,
    _i0eythf0.RecoveryPlanStatus? status,
    String? diagnosisVersion,
    String? planGenerationVersion,
    bool? aiEnriched,
    int? totalActivityCount,
    int? completedActivityCount,
    double? progressPercent,
    int? estimatedTotalMinutes,
    String? teacherNote,
    DateTime? teacherNoteUpdatedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? startedAt = const _isc.$UndefinedDateTime(),
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecoveryPlanSummaryDto',
      'planId': planId,
      'courseId': courseId,
      'courseCode': courseCode,
      'title': title,
      'description': description,
      'status': status.toJson(),
      'diagnosisVersion': diagnosisVersion,
      'planGenerationVersion': planGenerationVersion,
      'aiEnriched': aiEnriched,
      'totalActivityCount': totalActivityCount,
      'completedActivityCount': completedActivityCount,
      'progressPercent': progressPercent,
      'estimatedTotalMinutes': estimatedTotalMinutes,
      if (teacherNote != null) 'teacherNote': teacherNote,
      if (teacherNoteUpdatedAt != null)
        'teacherNoteUpdatedAt': teacherNoteUpdatedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecoveryPlanSummaryDto',
      'planId': planId,
      'courseId': courseId,
      'courseCode': courseCode,
      'title': title,
      'description': description,
      'status': status.toJson(),
      'diagnosisVersion': diagnosisVersion,
      'planGenerationVersion': planGenerationVersion,
      'aiEnriched': aiEnriched,
      'totalActivityCount': totalActivityCount,
      'completedActivityCount': completedActivityCount,
      'progressPercent': progressPercent,
      'estimatedTotalMinutes': estimatedTotalMinutes,
      if (teacherNote != null) 'teacherNote': teacherNote,
      if (teacherNoteUpdatedAt != null)
        'teacherNoteUpdatedAt': teacherNoteUpdatedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecoveryPlanSummaryDtoImpl extends RecoveryPlanSummaryDto {
  _RecoveryPlanSummaryDtoImpl({
    required String planId,
    required String courseId,
    required String courseCode,
    required String title,
    required String description,
    required _i0eythf0.RecoveryPlanStatus status,
    required String diagnosisVersion,
    required String planGenerationVersion,
    required bool aiEnriched,
    required int totalActivityCount,
    required int completedActivityCount,
    required double progressPercent,
    required int estimatedTotalMinutes,
    String? teacherNote,
    DateTime? teacherNoteUpdatedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? startedAt,
    DateTime? completedAt,
  }) : super._(
         planId: planId,
         courseId: courseId,
         courseCode: courseCode,
         title: title,
         description: description,
         status: status,
         diagnosisVersion: diagnosisVersion,
         planGenerationVersion: planGenerationVersion,
         aiEnriched: aiEnriched,
         totalActivityCount: totalActivityCount,
         completedActivityCount: completedActivityCount,
         progressPercent: progressPercent,
         estimatedTotalMinutes: estimatedTotalMinutes,
         teacherNote: teacherNote,
         teacherNoteUpdatedAt: teacherNoteUpdatedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
         startedAt: startedAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [RecoveryPlanSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecoveryPlanSummaryDto copyWith({
    String? planId,
    String? courseId,
    String? courseCode,
    String? title,
    String? description,
    _i0eythf0.RecoveryPlanStatus? status,
    String? diagnosisVersion,
    String? planGenerationVersion,
    bool? aiEnriched,
    int? totalActivityCount,
    int? completedActivityCount,
    double? progressPercent,
    int? estimatedTotalMinutes,
    Object? teacherNote = _Undefined,
    DateTime? teacherNoteUpdatedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? startedAt = const _isc.$UndefinedDateTime(),
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  }) {
    return RecoveryPlanSummaryDto(
      planId: planId ?? this.planId,
      courseId: courseId ?? this.courseId,
      courseCode: courseCode ?? this.courseCode,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      diagnosisVersion: diagnosisVersion ?? this.diagnosisVersion,
      planGenerationVersion:
          planGenerationVersion ?? this.planGenerationVersion,
      aiEnriched: aiEnriched ?? this.aiEnriched,
      totalActivityCount: totalActivityCount ?? this.totalActivityCount,
      completedActivityCount:
          completedActivityCount ?? this.completedActivityCount,
      progressPercent: progressPercent ?? this.progressPercent,
      estimatedTotalMinutes:
          estimatedTotalMinutes ?? this.estimatedTotalMinutes,
      teacherNote: teacherNote is String? ? teacherNote : this.teacherNote,
      teacherNoteUpdatedAt: teacherNoteUpdatedAt is _isc.UndefinedSentinel
          ? this.teacherNoteUpdatedAt
          : teacherNoteUpdatedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      startedAt: startedAt is _isc.UndefinedSentinel
          ? this.startedAt
          : startedAt,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
    );
  }
}
