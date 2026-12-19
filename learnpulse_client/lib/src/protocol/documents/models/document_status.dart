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

/// Processing lifecycle states for an uploaded course PDF document.
enum DocumentStatus implements _isc.SerializableModel {
  pendingUpload,
  uploaded,
  processing,
  completed,
  failed,
  deleted;

  static DocumentStatus fromJson(String name) {
    switch (name) {
      case 'pendingUpload':
        return DocumentStatus.pendingUpload;
      case 'uploaded':
        return DocumentStatus.uploaded;
      case 'processing':
        return DocumentStatus.processing;
      case 'completed':
        return DocumentStatus.completed;
      case 'failed':
        return DocumentStatus.failed;
      case 'deleted':
        return DocumentStatus.deleted;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "DocumentStatus"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
