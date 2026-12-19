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

/// Lifecycle status for a personalized reassessment session.
enum ReassessmentStatus implements _isc.SerializableModel {
  draft,
  available,
  inProgress,
  submitted,
  evaluated,
  completed,
  expired,
  cancelled;

  static ReassessmentStatus fromJson(String name) {
    switch (name) {
      case 'draft':
        return ReassessmentStatus.draft;
      case 'available':
        return ReassessmentStatus.available;
      case 'inProgress':
        return ReassessmentStatus.inProgress;
      case 'submitted':
        return ReassessmentStatus.submitted;
      case 'evaluated':
        return ReassessmentStatus.evaluated;
      case 'completed':
        return ReassessmentStatus.completed;
      case 'expired':
        return ReassessmentStatus.expired;
      case 'cancelled':
        return ReassessmentStatus.cancelled;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "ReassessmentStatus"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
