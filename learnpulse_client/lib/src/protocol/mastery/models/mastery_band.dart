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

/// Concept mastery classification bands aligned with the frontend dashboard.
enum MasteryBand implements _isc.SerializableModel {
  mastered,
  proficient,
  developing,
  critical,
  unassessed;

  static MasteryBand fromJson(String name) {
    switch (name) {
      case 'mastered':
        return MasteryBand.mastered;
      case 'proficient':
        return MasteryBand.proficient;
      case 'developing':
        return MasteryBand.developing;
      case 'critical':
        return MasteryBand.critical;
      case 'unassessed':
        return MasteryBand.unassessed;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "MasteryBand"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
