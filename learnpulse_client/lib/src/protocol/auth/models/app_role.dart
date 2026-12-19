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

/// Application-level roles assigned strictly by the server.
///
/// `admin` is reserved for future administrative workflows and has no exposed
/// endpoints in Milestone 3.1.
enum AppRole implements _isc.SerializableModel {
  student,
  teacher,
  admin;

  static AppRole fromJson(String name) {
    switch (name) {
      case 'student':
        return AppRole.student;
      case 'teacher':
        return AppRole.teacher;
      case 'admin':
        return AppRole.admin;
      default:
        throw ArgumentError('Value "$name" cannot be converted to "AppRole"');
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
