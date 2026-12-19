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

/// Progress snapshot returned when querying or updating a recovery plan.
abstract class RecoveryProgressDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RecoveryProgressDto._({
    required this.planId,
    required this.status,
    required this.totalActivityCount,
    required this.completedActivityCount,
    required this.pendingActivityCount,
    required this.progressPercent,
    required this.estimatedRemainingMinutes,
    this.nextActivityTitle,
    this.completedAt,
  });

  factory RecoveryProgressDto({
    required String planId,
    required _i0eythf0.RecoveryPlanStatus status,
    required int totalActivityCount,
    required int completedActivityCount,
    required int pendingActivityCount,
    required double progressPercent,
    required int estimatedRemainingMinutes,
    String? nextActivityTitle,
    DateTime? completedAt,
  }) = _RecoveryProgressDtoImpl;

  factory RecoveryProgressDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecoveryProgressDto(
      planId: jsonSerialization['planId'] as String,
      status: _i0eythf0.RecoveryPlanStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      totalActivityCount: jsonSerialization['totalActivityCount'] as int,
      completedActivityCount:
          jsonSerialization['completedActivityCount'] as int,
      pendingActivityCount: jsonSerialization['pendingActivityCount'] as int,
      progressPercent: (jsonSerialization['progressPercent'] as num).toDouble(),
      estimatedRemainingMinutes:
          jsonSerialization['estimatedRemainingMinutes'] as int,
      nextActivityTitle: jsonSerialization['nextActivityTitle'] as String?,
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  String planId;

  _i0eythf0.RecoveryPlanStatus status;

  int totalActivityCount;

  int completedActivityCount;

  int pendingActivityCount;

  double progressPercent;

  int estimatedRemainingMinutes;

  String? nextActivityTitle;

  DateTime? completedAt;

  /// Returns a shallow copy of this [RecoveryProgressDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecoveryProgressDto copyWith({
    String? planId,
    _i0eythf0.RecoveryPlanStatus? status,
    int? totalActivityCount,
    int? completedActivityCount,
    int? pendingActivityCount,
    double? progressPercent,
    int? estimatedRemainingMinutes,
    String? nextActivityTitle,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecoveryProgressDto',
      'planId': planId,
      'status': status.toJson(),
      'totalActivityCount': totalActivityCount,
      'completedActivityCount': completedActivityCount,
      'pendingActivityCount': pendingActivityCount,
      'progressPercent': progressPercent,
      'estimatedRemainingMinutes': estimatedRemainingMinutes,
      if (nextActivityTitle != null) 'nextActivityTitle': nextActivityTitle,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecoveryProgressDto',
      'planId': planId,
      'status': status.toJson(),
      'totalActivityCount': totalActivityCount,
      'completedActivityCount': completedActivityCount,
      'pendingActivityCount': pendingActivityCount,
      'progressPercent': progressPercent,
      'estimatedRemainingMinutes': estimatedRemainingMinutes,
      if (nextActivityTitle != null) 'nextActivityTitle': nextActivityTitle,
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecoveryProgressDtoImpl extends RecoveryProgressDto {
  _RecoveryProgressDtoImpl({
    required String planId,
    required _i0eythf0.RecoveryPlanStatus status,
    required int totalActivityCount,
    required int completedActivityCount,
    required int pendingActivityCount,
    required double progressPercent,
    required int estimatedRemainingMinutes,
    String? nextActivityTitle,
    DateTime? completedAt,
  }) : super._(
         planId: planId,
         status: status,
         totalActivityCount: totalActivityCount,
         completedActivityCount: completedActivityCount,
         pendingActivityCount: pendingActivityCount,
         progressPercent: progressPercent,
         estimatedRemainingMinutes: estimatedRemainingMinutes,
         nextActivityTitle: nextActivityTitle,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [RecoveryProgressDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecoveryProgressDto copyWith({
    String? planId,
    _i0eythf0.RecoveryPlanStatus? status,
    int? totalActivityCount,
    int? completedActivityCount,
    int? pendingActivityCount,
    double? progressPercent,
    int? estimatedRemainingMinutes,
    Object? nextActivityTitle = _Undefined,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  }) {
    return RecoveryProgressDto(
      planId: planId ?? this.planId,
      status: status ?? this.status,
      totalActivityCount: totalActivityCount ?? this.totalActivityCount,
      completedActivityCount:
          completedActivityCount ?? this.completedActivityCount,
      pendingActivityCount: pendingActivityCount ?? this.pendingActivityCount,
      progressPercent: progressPercent ?? this.progressPercent,
      estimatedRemainingMinutes:
          estimatedRemainingMinutes ?? this.estimatedRemainingMinutes,
      nextActivityTitle: nextActivityTitle is String?
          ? nextActivityTitle
          : this.nextActivityTitle,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
    );
  }
}
