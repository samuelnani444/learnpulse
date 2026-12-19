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
import '../../recovery/models/recovery_activity_dto.dart' as _iehqpr85;
import '../../recovery/models/recovery_plan_summary_dto.dart' as _i2dlgsnm;

/// Detailed recovery plan including ordered activities.
abstract class RecoveryPlanDetailDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RecoveryPlanDetailDto._({
    required this.plan,
    required this.activities,
  });

  factory RecoveryPlanDetailDto({
    required _i2dlgsnm.RecoveryPlanSummaryDto plan,
    required List<_iehqpr85.RecoveryActivityDto> activities,
  }) = _RecoveryPlanDetailDtoImpl;

  factory RecoveryPlanDetailDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return RecoveryPlanDetailDto(
      plan: _ii81frjq.Protocol().deserialize<_i2dlgsnm.RecoveryPlanSummaryDto>(
        jsonSerialization['plan'],
      ),
      activities: _ii81frjq.Protocol()
          .deserialize<List<_iehqpr85.RecoveryActivityDto>>(
            jsonSerialization['activities'],
          ),
    );
  }

  _i2dlgsnm.RecoveryPlanSummaryDto plan;

  List<_iehqpr85.RecoveryActivityDto> activities;

  /// Returns a shallow copy of this [RecoveryPlanDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecoveryPlanDetailDto copyWith({
    _i2dlgsnm.RecoveryPlanSummaryDto? plan,
    List<_iehqpr85.RecoveryActivityDto>? activities,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecoveryPlanDetailDto',
      'plan': plan.toJson(),
      'activities': activities.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecoveryPlanDetailDto',
      'plan': plan.toJsonForProtocol(),
      'activities': activities.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RecoveryPlanDetailDtoImpl extends RecoveryPlanDetailDto {
  _RecoveryPlanDetailDtoImpl({
    required _i2dlgsnm.RecoveryPlanSummaryDto plan,
    required List<_iehqpr85.RecoveryActivityDto> activities,
  }) : super._(
         plan: plan,
         activities: activities,
       );

  /// Returns a shallow copy of this [RecoveryPlanDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecoveryPlanDetailDto copyWith({
    _i2dlgsnm.RecoveryPlanSummaryDto? plan,
    List<_iehqpr85.RecoveryActivityDto>? activities,
  }) {
    return RecoveryPlanDetailDto(
      plan: plan ?? this.plan.copyWith(),
      activities:
          activities ?? this.activities.map((e0) => e0.copyWith()).toList(),
    );
  }
}
