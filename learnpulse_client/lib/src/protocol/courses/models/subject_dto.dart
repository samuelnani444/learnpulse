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

/// Client-facing representation of a subject belonging to a course.
abstract class SubjectDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SubjectDto._({
    required this.subjectId,
    required this.courseId,
    required this.code,
    required this.title,
    this.description,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SubjectDto({
    required String subjectId,
    required String courseId,
    required String code,
    required String title,
    String? description,
    required int sortOrder,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _SubjectDtoImpl;

  factory SubjectDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return SubjectDto(
      subjectId: jsonSerialization['subjectId'] as String,
      courseId: jsonSerialization['courseId'] as String,
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String?,
      sortOrder: jsonSerialization['sortOrder'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  String subjectId;

  String courseId;

  String code;

  String title;

  String? description;

  int sortOrder;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [SubjectDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SubjectDto copyWith({
    String? subjectId,
    String? courseId,
    String? code,
    String? title,
    String? description,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SubjectDto',
      'subjectId': subjectId,
      'courseId': courseId,
      'code': code,
      'title': title,
      if (description != null) 'description': description,
      'sortOrder': sortOrder,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SubjectDto',
      'subjectId': subjectId,
      'courseId': courseId,
      'code': code,
      'title': title,
      if (description != null) 'description': description,
      'sortOrder': sortOrder,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SubjectDtoImpl extends SubjectDto {
  _SubjectDtoImpl({
    required String subjectId,
    required String courseId,
    required String code,
    required String title,
    String? description,
    required int sortOrder,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         subjectId: subjectId,
         courseId: courseId,
         code: code,
         title: title,
         description: description,
         sortOrder: sortOrder,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [SubjectDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SubjectDto copyWith({
    String? subjectId,
    String? courseId,
    String? code,
    String? title,
    Object? description = _Undefined,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SubjectDto(
      subjectId: subjectId ?? this.subjectId,
      courseId: courseId ?? this.courseId,
      code: code ?? this.code,
      title: title ?? this.title,
      description: description is String? ? description : this.description,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
