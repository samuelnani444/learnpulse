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

/// Teacher-facing summary for a course owned by the authenticated teacher.
abstract class TeacherCourseSummaryDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TeacherCourseSummaryDto._({
    required this.courseId,
    required this.code,
    required this.title,
    this.description,
    required this.instructorName,
    required this.isPublished,
    required this.subjectCount,
    required this.activeEnrollmentCount,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TeacherCourseSummaryDto({
    required String courseId,
    required String code,
    required String title,
    String? description,
    required String instructorName,
    required bool isPublished,
    required int subjectCount,
    required int activeEnrollmentCount,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _TeacherCourseSummaryDtoImpl;

  factory TeacherCourseSummaryDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TeacherCourseSummaryDto(
      courseId: jsonSerialization['courseId'] as String,
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String?,
      instructorName: jsonSerialization['instructorName'] as String,
      isPublished: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isPublished'],
      ),
      subjectCount: jsonSerialization['subjectCount'] as int,
      activeEnrollmentCount: jsonSerialization['activeEnrollmentCount'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  String courseId;

  String code;

  String title;

  String? description;

  String instructorName;

  bool isPublished;

  int subjectCount;

  int activeEnrollmentCount;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [TeacherCourseSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TeacherCourseSummaryDto copyWith({
    String? courseId,
    String? code,
    String? title,
    String? description,
    String? instructorName,
    bool? isPublished,
    int? subjectCount,
    int? activeEnrollmentCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherCourseSummaryDto',
      'courseId': courseId,
      'code': code,
      'title': title,
      if (description != null) 'description': description,
      'instructorName': instructorName,
      'isPublished': isPublished,
      'subjectCount': subjectCount,
      'activeEnrollmentCount': activeEnrollmentCount,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TeacherCourseSummaryDto',
      'courseId': courseId,
      'code': code,
      'title': title,
      if (description != null) 'description': description,
      'instructorName': instructorName,
      'isPublished': isPublished,
      'subjectCount': subjectCount,
      'activeEnrollmentCount': activeEnrollmentCount,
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

class _TeacherCourseSummaryDtoImpl extends TeacherCourseSummaryDto {
  _TeacherCourseSummaryDtoImpl({
    required String courseId,
    required String code,
    required String title,
    String? description,
    required String instructorName,
    required bool isPublished,
    required int subjectCount,
    required int activeEnrollmentCount,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         courseId: courseId,
         code: code,
         title: title,
         description: description,
         instructorName: instructorName,
         isPublished: isPublished,
         subjectCount: subjectCount,
         activeEnrollmentCount: activeEnrollmentCount,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [TeacherCourseSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TeacherCourseSummaryDto copyWith({
    String? courseId,
    String? code,
    String? title,
    Object? description = _Undefined,
    String? instructorName,
    bool? isPublished,
    int? subjectCount,
    int? activeEnrollmentCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TeacherCourseSummaryDto(
      courseId: courseId ?? this.courseId,
      code: code ?? this.code,
      title: title ?? this.title,
      description: description is String? ? description : this.description,
      instructorName: instructorName ?? this.instructorName,
      isPublished: isPublished ?? this.isPublished,
      subjectCount: subjectCount ?? this.subjectCount,
      activeEnrollmentCount:
          activeEnrollmentCount ?? this.activeEnrollmentCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
