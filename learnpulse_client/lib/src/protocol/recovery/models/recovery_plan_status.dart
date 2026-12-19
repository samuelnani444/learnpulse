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

/// Lifecycle status for a personalized recovery plan.
enum RecoveryPlanStatus implements _isc.SerializableModel {
  draft,
  active,
  completed,
  superseded,
  cancelled;

  static RecoveryPlanStatus fromJson(String name) {
    switch (name) {
      case 'draft':
        return RecoveryPlanStatus.draft;
      case 'active':
        return RecoveryPlanStatus.active;
      case 'completed':
        return RecoveryPlanStatus.completed;
      case 'superseded':
        return RecoveryPlanStatus.superseded;
      case 'cancelled':
        return RecoveryPlanStatus.cancelled;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "RecoveryPlanStatus"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
