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

/// Input payload for creating or updating a course (teacher-only).
abstract class CourseRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CourseRequest._({
    required this.code,
    required this.title,
    this.description,
    this.instructorDisplayName,
  });

  factory CourseRequest({
    required String code,
    required String title,
    String? description,
    String? instructorDisplayName,
  }) = _CourseRequestImpl;

  factory CourseRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return CourseRequest(
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String?,
      instructorDisplayName:
          jsonSerialization['instructorDisplayName'] as String?,
    );
  }

  String code;

  String title;

  String? description;

  String? instructorDisplayName;

  /// Returns a shallow copy of this [CourseRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CourseRequest copyWith({
    String? code,
    String? title,
    String? description,
    String? instructorDisplayName,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CourseRequest',
      'code': code,
      'title': title,
      if (description != null) 'description': description,
      if (instructorDisplayName != null)
        'instructorDisplayName': instructorDisplayName,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CourseRequest',
      'code': code,
      'title': title,
      if (description != null) 'description': description,
      if (instructorDisplayName != null)
        'instructorDisplayName': instructorDisplayName,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CourseRequestImpl extends CourseRequest {
  _CourseRequestImpl({
    required String code,
    required String title,
    String? description,
    String? instructorDisplayName,
  }) : super._(
         code: code,
         title: title,
         description: description,
         instructorDisplayName: instructorDisplayName,
       );

  /// Returns a shallow copy of this [CourseRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CourseRequest copyWith({
    String? code,
    String? title,
    Object? description = _Undefined,
    Object? instructorDisplayName = _Undefined,
  }) {
    return CourseRequest(
      code: code ?? this.code,
      title: title ?? this.title,
      description: description is String? ? description : this.description,
      instructorDisplayName: instructorDisplayName is String?
          ? instructorDisplayName
          : this.instructorDisplayName,
    );
  }
}
