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
import '../../recovery/models/recovery_activity_status.dart' as _irv1ez14;

/// Request to transition a student's recovery activity status.
abstract class UpdateRecoveryTaskRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UpdateRecoveryTaskRequest._({required this.status});

  factory UpdateRecoveryTaskRequest({
    required _irv1ez14.RecoveryActivityStatus status,
  }) = _UpdateRecoveryTaskRequestImpl;

  factory UpdateRecoveryTaskRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return UpdateRecoveryTaskRequest(
      status: _irv1ez14.RecoveryActivityStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
    );
  }

  _irv1ez14.RecoveryActivityStatus status;

  /// Returns a shallow copy of this [UpdateRecoveryTaskRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UpdateRecoveryTaskRequest copyWith({
    _irv1ez14.RecoveryActivityStatus? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UpdateRecoveryTaskRequest',
      'status': status.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UpdateRecoveryTaskRequest',
      'status': status.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UpdateRecoveryTaskRequestImpl extends UpdateRecoveryTaskRequest {
  _UpdateRecoveryTaskRequestImpl({
    required _irv1ez14.RecoveryActivityStatus status,
  }) : super._(status: status);

  /// Returns a shallow copy of this [UpdateRecoveryTaskRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UpdateRecoveryTaskRequest copyWith({
    _irv1ez14.RecoveryActivityStatus? status,
  }) {
    return UpdateRecoveryTaskRequest(status: status ?? this.status);
  }
}
