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
import 'package:serverpod/serverpod.dart' as _is;
import '../../assessments/models/assessment_status.dart' as _i3bnixtn;
import '../../assessments/models/assessment_type.dart' as _ig4wdebl;

/// Client-safe assessment summary metadata.
abstract class AssessmentSummaryDto
    implements _is.SerializableModel, _is.ProtocolSerialization {
  AssessmentSummaryDto._({
    required this.assessmentId,
    required this.courseId,
    this.subjectId,
    required this.title,
    this.description,
    required this.type,
    required this.status,
    required this.totalMarks,
    this.timeLimitMinutes,
    this.dueAt,
    required this.questionCount,
    required this.createdAt,
    this.publishedAt,
  });

  factory AssessmentSummaryDto({
    required String assessmentId,
    required String courseId,
    String? subjectId,
    required String title,
    String? description,
    required _ig4wdebl.AssessmentType type,
    required _i3bnixtn.AssessmentStatus status,
    required double totalMarks,
    int? timeLimitMinutes,
    DateTime? dueAt,
    required int questionCount,
    required DateTime createdAt,
    DateTime? publishedAt,
  }) = _AssessmentSummaryDtoImpl;

  factory AssessmentSummaryDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AssessmentSummaryDto(
      assessmentId: jsonSerialization['assessmentId'] as String,
      courseId: jsonSerialization['courseId'] as String,
      subjectId: jsonSerialization['subjectId'] as String?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String?,
      type: _ig4wdebl.AssessmentType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      status: _i3bnixtn.AssessmentStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      totalMarks: (jsonSerialization['totalMarks'] as num).toDouble(),
      timeLimitMinutes: jsonSerialization['timeLimitMinutes'] as int?,
      dueAt: jsonSerialization['dueAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['dueAt']),
      questionCount: jsonSerialization['questionCount'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      publishedAt: jsonSerialization['publishedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['publishedAt'],
            ),
    );
  }

  String assessmentId;

  String courseId;

  String? subjectId;

  String title;

  String? description;

  _ig4wdebl.AssessmentType type;

  _i3bnixtn.AssessmentStatus status;

  double totalMarks;

  int? timeLimitMinutes;

  DateTime? dueAt;

  int questionCount;

  DateTime createdAt;

  DateTime? publishedAt;

  /// Returns a shallow copy of this [AssessmentSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AssessmentSummaryDto copyWith({
    String? assessmentId,
    String? courseId,
    String? subjectId,
    String? title,
    String? description,
    _ig4wdebl.AssessmentType? type,
    _i3bnixtn.AssessmentStatus? status,
    double? totalMarks,
    int? timeLimitMinutes,
    DateTime? dueAt = const _is.$UndefinedDateTime(),
    int? questionCount,
    DateTime? createdAt,
    DateTime? publishedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssessmentSummaryDto',
      'assessmentId': assessmentId,
      'courseId': courseId,
      if (subjectId != null) 'subjectId': subjectId,
      'title': title,
      if (description != null) 'description': description,
      'type': type.toJson(),
      'status': status.toJson(),
      'totalMarks': totalMarks,
      if (timeLimitMinutes != null) 'timeLimitMinutes': timeLimitMinutes,
      if (dueAt != null) 'dueAt': dueAt?.toJson(),
      'questionCount': questionCount,
      'createdAt': createdAt.toJson(),
      if (publishedAt != null) 'publishedAt': publishedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AssessmentSummaryDto',
      'assessmentId': assessmentId,
      'courseId': courseId,
      if (subjectId != null) 'subjectId': subjectId,
      'title': title,
      if (description != null) 'description': description,
      'type': type.toJson(),
      'status': status.toJson(),
      'totalMarks': totalMarks,
      if (timeLimitMinutes != null) 'timeLimitMinutes': timeLimitMinutes,
      if (dueAt != null) 'dueAt': dueAt?.toJson(),
      'questionCount': questionCount,
      'createdAt': createdAt.toJson(),
      if (publishedAt != null) 'publishedAt': publishedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssessmentSummaryDtoImpl extends AssessmentSummaryDto {
  _AssessmentSummaryDtoImpl({
    required String assessmentId,
    required String courseId,
    String? subjectId,
    required String title,
    String? description,
    required _ig4wdebl.AssessmentType type,
    required _i3bnixtn.AssessmentStatus status,
    required double totalMarks,
    int? timeLimitMinutes,
    DateTime? dueAt,
    required int questionCount,
    required DateTime createdAt,
    DateTime? publishedAt,
  }) : super._(
         assessmentId: assessmentId,
         courseId: courseId,
         subjectId: subjectId,
         title: title,
         description: description,
         type: type,
         status: status,
         totalMarks: totalMarks,
         timeLimitMinutes: timeLimitMinutes,
         dueAt: dueAt,
         questionCount: questionCount,
         createdAt: createdAt,
         publishedAt: publishedAt,
       );

  /// Returns a shallow copy of this [AssessmentSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AssessmentSummaryDto copyWith({
    String? assessmentId,
    String? courseId,
    Object? subjectId = _Undefined,
    String? title,
    Object? description = _Undefined,
    _ig4wdebl.AssessmentType? type,
    _i3bnixtn.AssessmentStatus? status,
    double? totalMarks,
    Object? timeLimitMinutes = _Undefined,
    DateTime? dueAt = const _is.$UndefinedDateTime(),
    int? questionCount,
    DateTime? createdAt,
    DateTime? publishedAt = const _is.$UndefinedDateTime(),
  }) {
    return AssessmentSummaryDto(
      assessmentId: assessmentId ?? this.assessmentId,
      courseId: courseId ?? this.courseId,
      subjectId: subjectId is String? ? subjectId : this.subjectId,
      title: title ?? this.title,
      description: description is String? ? description : this.description,
      type: type ?? this.type,
      status: status ?? this.status,
      totalMarks: totalMarks ?? this.totalMarks,
      timeLimitMinutes: timeLimitMinutes is int?
          ? timeLimitMinutes
          : this.timeLimitMinutes,
      dueAt: dueAt is _is.UndefinedSentinel ? this.dueAt : dueAt,
      questionCount: questionCount ?? this.questionCount,
      createdAt: createdAt ?? this.createdAt,
      publishedAt: publishedAt is _is.UndefinedSentinel
          ? this.publishedAt
          : publishedAt,
    );
  }
}
