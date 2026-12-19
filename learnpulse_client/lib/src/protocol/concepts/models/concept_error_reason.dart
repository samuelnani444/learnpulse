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

/// Safe error reasons for concept extraction and prerequisite graph endpoints.
enum ConceptErrorReason implements _isc.SerializableModel {
  invalidInput,
  notFound,
  alreadyExists,
  forbidden,
  invalidState,
  cycleDetected,
  llmError;

  static ConceptErrorReason fromJson(String name) {
    switch (name) {
      case 'invalidInput':
        return ConceptErrorReason.invalidInput;
      case 'notFound':
        return ConceptErrorReason.notFound;
      case 'alreadyExists':
        return ConceptErrorReason.alreadyExists;
      case 'forbidden':
        return ConceptErrorReason.forbidden;
      case 'invalidState':
        return ConceptErrorReason.invalidState;
      case 'cycleDetected':
        return ConceptErrorReason.cycleDetected;
      case 'llmError':
        return ConceptErrorReason.llmError;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "ConceptErrorReason"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
