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
import '../../reassessment/models/reassessment_status.dart' as _ilz15dj9;

/// Client-safe summary of a student's reassessment session.
///
/// Intentionally omits `studentAuthUserId` and internal fingerprints.
abstract class ReassessmentSummaryDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReassessmentSummaryDto._({
    required this.reassessmentId,
    required this.courseId,
    required this.courseCode,
    this.assessmentId,
    this.attemptId,
    required this.title,
    required this.status,
    required this.targetConceptCount,
    required this.questionCount,
    required this.planningVersion,
    required this.createdAt,
    required this.updatedAt,
    this.submittedAt,
    this.evaluatedAt,
  });

  factory ReassessmentSummaryDto({
    required String reassessmentId,
    required String courseId,
    required String courseCode,
    String? assessmentId,
    String? attemptId,
    required String title,
    required _ilz15dj9.ReassessmentStatus status,
    required int targetConceptCount,
    required int questionCount,
    required String planningVersion,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? submittedAt,
    DateTime? evaluatedAt,
  }) = _ReassessmentSummaryDtoImpl;

  factory ReassessmentSummaryDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ReassessmentSummaryDto(
      reassessmentId: jsonSerialization['reassessmentId'] as String,
      courseId: jsonSerialization['courseId'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      assessmentId: jsonSerialization['assessmentId'] as String?,
      attemptId: jsonSerialization['attemptId'] as String?,
      title: jsonSerialization['title'] as String,
      status: _ilz15dj9.ReassessmentStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      targetConceptCount: jsonSerialization['targetConceptCount'] as int,
      questionCount: jsonSerialization['questionCount'] as int,
      planningVersion: jsonSerialization['planningVersion'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      submittedAt: jsonSerialization['submittedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
      evaluatedAt: jsonSerialization['evaluatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['evaluatedAt'],
            ),
    );
  }

  String reassessmentId;

  String courseId;

  String courseCode;

  String? assessmentId;

  String? attemptId;

  String title;

  _ilz15dj9.ReassessmentStatus status;

  int targetConceptCount;

  int questionCount;

  String planningVersion;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? submittedAt;

  DateTime? evaluatedAt;

  /// Returns a shallow copy of this [ReassessmentSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReassessmentSummaryDto copyWith({
    String? reassessmentId,
    String? courseId,
    String? courseCode,
    String? assessmentId,
    String? attemptId,
    String? title,
    _ilz15dj9.ReassessmentStatus? status,
    int? targetConceptCount,
    int? questionCount,
    String? planningVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? submittedAt = const _isc.$UndefinedDateTime(),
    DateTime? evaluatedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReassessmentSummaryDto',
      'reassessmentId': reassessmentId,
      'courseId': courseId,
      'courseCode': courseCode,
      if (assessmentId != null) 'assessmentId': assessmentId,
      if (attemptId != null) 'attemptId': attemptId,
      'title': title,
      'status': status.toJson(),
      'targetConceptCount': targetConceptCount,
      'questionCount': questionCount,
      'planningVersion': planningVersion,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (submittedAt != null) 'submittedAt': submittedAt?.toJson(),
      if (evaluatedAt != null) 'evaluatedAt': evaluatedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReassessmentSummaryDto',
      'reassessmentId': reassessmentId,
      'courseId': courseId,
      'courseCode': courseCode,
      if (assessmentId != null) 'assessmentId': assessmentId,
      if (attemptId != null) 'attemptId': attemptId,
      'title': title,
      'status': status.toJson(),
      'targetConceptCount': targetConceptCount,
      'questionCount': questionCount,
      'planningVersion': planningVersion,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (submittedAt != null) 'submittedAt': submittedAt?.toJson(),
      if (evaluatedAt != null) 'evaluatedAt': evaluatedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReassessmentSummaryDtoImpl extends ReassessmentSummaryDto {
  _ReassessmentSummaryDtoImpl({
    required String reassessmentId,
    required String courseId,
    required String courseCode,
    String? assessmentId,
    String? attemptId,
    required String title,
    required _ilz15dj9.ReassessmentStatus status,
    required int targetConceptCount,
    required int questionCount,
    required String planningVersion,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? submittedAt,
    DateTime? evaluatedAt,
  }) : super._(
         reassessmentId: reassessmentId,
         courseId: courseId,
         courseCode: courseCode,
         assessmentId: assessmentId,
         attemptId: attemptId,
         title: title,
         status: status,
         targetConceptCount: targetConceptCount,
         questionCount: questionCount,
         planningVersion: planningVersion,
         createdAt: createdAt,
         updatedAt: updatedAt,
         submittedAt: submittedAt,
         evaluatedAt: evaluatedAt,
       );

  /// Returns a shallow copy of this [ReassessmentSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReassessmentSummaryDto copyWith({
    String? reassessmentId,
    String? courseId,
    String? courseCode,
    Object? assessmentId = _Undefined,
    Object? attemptId = _Undefined,
    String? title,
    _ilz15dj9.ReassessmentStatus? status,
    int? targetConceptCount,
    int? questionCount,
    String? planningVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? submittedAt = const _isc.$UndefinedDateTime(),
    DateTime? evaluatedAt = const _isc.$UndefinedDateTime(),
  }) {
    return ReassessmentSummaryDto(
      reassessmentId: reassessmentId ?? this.reassessmentId,
      courseId: courseId ?? this.courseId,
      courseCode: courseCode ?? this.courseCode,
      assessmentId: assessmentId is String? ? assessmentId : this.assessmentId,
      attemptId: attemptId is String? ? attemptId : this.attemptId,
      title: title ?? this.title,
      status: status ?? this.status,
      targetConceptCount: targetConceptCount ?? this.targetConceptCount,
      questionCount: questionCount ?? this.questionCount,
      planningVersion: planningVersion ?? this.planningVersion,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      submittedAt: submittedAt is _isc.UndefinedSentinel
          ? this.submittedAt
          : submittedAt,
      evaluatedAt: evaluatedAt is _isc.UndefinedSentinel
          ? this.evaluatedAt
          : evaluatedAt,
    );
  }
}
