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

/// Published course catalog entry returned by `course.listAvailableCourses`.
abstract class CourseCatalogItemDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CourseCatalogItemDto._({
    required this.courseId,
    required this.code,
    required this.title,
    this.description,
    required this.instructorName,
    required this.subjectCount,
    required this.isEnrolled,
  });

  factory CourseCatalogItemDto({
    required String courseId,
    required String code,
    required String title,
    String? description,
    required String instructorName,
    required int subjectCount,
    required bool isEnrolled,
  }) = _CourseCatalogItemDtoImpl;

  factory CourseCatalogItemDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CourseCatalogItemDto(
      courseId: jsonSerialization['courseId'] as String,
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String?,
      instructorName: jsonSerialization['instructorName'] as String,
      subjectCount: jsonSerialization['subjectCount'] as int,
      isEnrolled: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isEnrolled'],
      ),
    );
  }

  String courseId;

  String code;

  String title;

  String? description;

  String instructorName;

  int subjectCount;

  bool isEnrolled;

  /// Returns a shallow copy of this [CourseCatalogItemDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CourseCatalogItemDto copyWith({
    String? courseId,
    String? code,
    String? title,
    String? description,
    String? instructorName,
    int? subjectCount,
    bool? isEnrolled,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CourseCatalogItemDto',
      'courseId': courseId,
      'code': code,
      'title': title,
      if (description != null) 'description': description,
      'instructorName': instructorName,
      'subjectCount': subjectCount,
      'isEnrolled': isEnrolled,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CourseCatalogItemDto',
      'courseId': courseId,
      'code': code,
      'title': title,
      if (description != null) 'description': description,
      'instructorName': instructorName,
      'subjectCount': subjectCount,
      'isEnrolled': isEnrolled,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CourseCatalogItemDtoImpl extends CourseCatalogItemDto {
  _CourseCatalogItemDtoImpl({
    required String courseId,
    required String code,
    required String title,
    String? description,
    required String instructorName,
    required int subjectCount,
    required bool isEnrolled,
  }) : super._(
         courseId: courseId,
         code: code,
         title: title,
         description: description,
         instructorName: instructorName,
         subjectCount: subjectCount,
         isEnrolled: isEnrolled,
       );

  /// Returns a shallow copy of this [CourseCatalogItemDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CourseCatalogItemDto copyWith({
    String? courseId,
    String? code,
    String? title,
    Object? description = _Undefined,
    String? instructorName,
    int? subjectCount,
    bool? isEnrolled,
  }) {
    return CourseCatalogItemDto(
      courseId: courseId ?? this.courseId,
      code: code ?? this.code,
      title: title ?? this.title,
      description: description is String? ? description : this.description,
      instructorName: instructorName ?? this.instructorName,
      subjectCount: subjectCount ?? this.subjectCount,
      isEnrolled: isEnrolled ?? this.isEnrolled,
    );
  }
}
