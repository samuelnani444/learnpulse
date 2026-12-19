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
import '../../dashboard/models/assessment_schedule_status.dart' as _ix035niv;

/// Upcoming or active assessment preview shown on the Student Dashboard.
abstract class UpcomingAssessmentDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UpcomingAssessmentDto._({
    required this.assessmentId,
    required this.title,
    required this.courseId,
    required this.courseCode,
    required this.courseTitle,
    required this.dueAt,
    required this.status,
    required this.questionCount,
    required this.estimatedMinutes,
  });

  factory UpcomingAssessmentDto({
    required String assessmentId,
    required String title,
    required String courseId,
    required String courseCode,
    required String courseTitle,
    required DateTime dueAt,
    required _ix035niv.AssessmentScheduleStatus status,
    required int questionCount,
    required int estimatedMinutes,
  }) = _UpcomingAssessmentDtoImpl;

  factory UpcomingAssessmentDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return UpcomingAssessmentDto(
      assessmentId: jsonSerialization['assessmentId'] as String,
      title: jsonSerialization['title'] as String,
      courseId: jsonSerialization['courseId'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      courseTitle: jsonSerialization['courseTitle'] as String,
      dueAt: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['dueAt']),
      status: _ix035niv.AssessmentScheduleStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      questionCount: jsonSerialization['questionCount'] as int,
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int,
    );
  }

  String assessmentId;

  String title;

  String courseId;

  String courseCode;

  String courseTitle;

  DateTime dueAt;

  _ix035niv.AssessmentScheduleStatus status;

  int questionCount;

  int estimatedMinutes;

  /// Returns a shallow copy of this [UpcomingAssessmentDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UpcomingAssessmentDto copyWith({
    String? assessmentId,
    String? title,
    String? courseId,
    String? courseCode,
    String? courseTitle,
    DateTime? dueAt,
    _ix035niv.AssessmentScheduleStatus? status,
    int? questionCount,
    int? estimatedMinutes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UpcomingAssessmentDto',
      'assessmentId': assessmentId,
      'title': title,
      'courseId': courseId,
      'courseCode': courseCode,
      'courseTitle': courseTitle,
      'dueAt': dueAt.toJson(),
      'status': status.toJson(),
      'questionCount': questionCount,
      'estimatedMinutes': estimatedMinutes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UpcomingAssessmentDto',
      'assessmentId': assessmentId,
      'title': title,
      'courseId': courseId,
      'courseCode': courseCode,
      'courseTitle': courseTitle,
      'dueAt': dueAt.toJson(),
      'status': status.toJson(),
      'questionCount': questionCount,
      'estimatedMinutes': estimatedMinutes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UpcomingAssessmentDtoImpl extends UpcomingAssessmentDto {
  _UpcomingAssessmentDtoImpl({
    required String assessmentId,
    required String title,
    required String courseId,
    required String courseCode,
    required String courseTitle,
    required DateTime dueAt,
    required _ix035niv.AssessmentScheduleStatus status,
    required int questionCount,
    required int estimatedMinutes,
  }) : super._(
         assessmentId: assessmentId,
         title: title,
         courseId: courseId,
         courseCode: courseCode,
         courseTitle: courseTitle,
         dueAt: dueAt,
         status: status,
         questionCount: questionCount,
         estimatedMinutes: estimatedMinutes,
       );

  /// Returns a shallow copy of this [UpcomingAssessmentDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UpcomingAssessmentDto copyWith({
    String? assessmentId,
    String? title,
    String? courseId,
    String? courseCode,
    String? courseTitle,
    DateTime? dueAt,
    _ix035niv.AssessmentScheduleStatus? status,
    int? questionCount,
    int? estimatedMinutes,
  }) {
    return UpcomingAssessmentDto(
      assessmentId: assessmentId ?? this.assessmentId,
      title: title ?? this.title,
      courseId: courseId ?? this.courseId,
      courseCode: courseCode ?? this.courseCode,
      courseTitle: courseTitle ?? this.courseTitle,
      dueAt: dueAt ?? this.dueAt,
      status: status ?? this.status,
      questionCount: questionCount ?? this.questionCount,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
    );
  }
}
