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
import '../../assessments/models/assessment_type.dart' as _ig4wdebl;
import '../../assessments/models/attempt_status.dart' as _i5ymsah1;
import '../../assessments/models/grading_status.dart' as _i5svbepi;

/// Summary of a student's assessment attempt omitting internal auth IDs.
abstract class AttemptSummaryDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AttemptSummaryDto._({
    required this.attemptId,
    required this.assessmentId,
    required this.assessmentTitle,
    required this.assessmentType,
    required this.courseId,
    required this.status,
    required this.gradingStatus,
    required this.startedAt,
    this.submittedAt,
    this.totalEarnedMarks,
    this.totalMaxMarks,
    this.percentageScore,
  });

  factory AttemptSummaryDto({
    required String attemptId,
    required String assessmentId,
    required String assessmentTitle,
    required _ig4wdebl.AssessmentType assessmentType,
    required String courseId,
    required _i5ymsah1.AttemptStatus status,
    required _i5svbepi.GradingStatus gradingStatus,
    required DateTime startedAt,
    DateTime? submittedAt,
    double? totalEarnedMarks,
    double? totalMaxMarks,
    double? percentageScore,
  }) = _AttemptSummaryDtoImpl;

  factory AttemptSummaryDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return AttemptSummaryDto(
      attemptId: jsonSerialization['attemptId'] as String,
      assessmentId: jsonSerialization['assessmentId'] as String,
      assessmentTitle: jsonSerialization['assessmentTitle'] as String,
      assessmentType: _ig4wdebl.AssessmentType.fromJson(
        (jsonSerialization['assessmentType'] as String),
      ),
      courseId: jsonSerialization['courseId'] as String,
      status: _i5ymsah1.AttemptStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      gradingStatus: _i5svbepi.GradingStatus.fromJson(
        (jsonSerialization['gradingStatus'] as String),
      ),
      startedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startedAt'],
      ),
      submittedAt: jsonSerialization['submittedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
      totalEarnedMarks: (jsonSerialization['totalEarnedMarks'] as num?)
          ?.toDouble(),
      totalMaxMarks: (jsonSerialization['totalMaxMarks'] as num?)?.toDouble(),
      percentageScore: (jsonSerialization['percentageScore'] as num?)
          ?.toDouble(),
    );
  }

  String attemptId;

  String assessmentId;

  String assessmentTitle;

  _ig4wdebl.AssessmentType assessmentType;

  String courseId;

  _i5ymsah1.AttemptStatus status;

  _i5svbepi.GradingStatus gradingStatus;

  DateTime startedAt;

  DateTime? submittedAt;

  double? totalEarnedMarks;

  double? totalMaxMarks;

  double? percentageScore;

  /// Returns a shallow copy of this [AttemptSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AttemptSummaryDto copyWith({
    String? attemptId,
    String? assessmentId,
    String? assessmentTitle,
    _ig4wdebl.AssessmentType? assessmentType,
    String? courseId,
    _i5ymsah1.AttemptStatus? status,
    _i5svbepi.GradingStatus? gradingStatus,
    DateTime? startedAt,
    DateTime? submittedAt = const _isc.$UndefinedDateTime(),
    double? totalEarnedMarks,
    double? totalMaxMarks,
    double? percentageScore,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AttemptSummaryDto',
      'attemptId': attemptId,
      'assessmentId': assessmentId,
      'assessmentTitle': assessmentTitle,
      'assessmentType': assessmentType.toJson(),
      'courseId': courseId,
      'status': status.toJson(),
      'gradingStatus': gradingStatus.toJson(),
      'startedAt': startedAt.toJson(),
      if (submittedAt != null) 'submittedAt': submittedAt?.toJson(),
      if (totalEarnedMarks != null) 'totalEarnedMarks': totalEarnedMarks,
      if (totalMaxMarks != null) 'totalMaxMarks': totalMaxMarks,
      if (percentageScore != null) 'percentageScore': percentageScore,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AttemptSummaryDto',
      'attemptId': attemptId,
      'assessmentId': assessmentId,
      'assessmentTitle': assessmentTitle,
      'assessmentType': assessmentType.toJson(),
      'courseId': courseId,
      'status': status.toJson(),
      'gradingStatus': gradingStatus.toJson(),
      'startedAt': startedAt.toJson(),
      if (submittedAt != null) 'submittedAt': submittedAt?.toJson(),
      if (totalEarnedMarks != null) 'totalEarnedMarks': totalEarnedMarks,
      if (totalMaxMarks != null) 'totalMaxMarks': totalMaxMarks,
      if (percentageScore != null) 'percentageScore': percentageScore,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AttemptSummaryDtoImpl extends AttemptSummaryDto {
  _AttemptSummaryDtoImpl({
    required String attemptId,
    required String assessmentId,
    required String assessmentTitle,
    required _ig4wdebl.AssessmentType assessmentType,
    required String courseId,
    required _i5ymsah1.AttemptStatus status,
    required _i5svbepi.GradingStatus gradingStatus,
    required DateTime startedAt,
    DateTime? submittedAt,
    double? totalEarnedMarks,
    double? totalMaxMarks,
    double? percentageScore,
  }) : super._(
         attemptId: attemptId,
         assessmentId: assessmentId,
         assessmentTitle: assessmentTitle,
         assessmentType: assessmentType,
         courseId: courseId,
         status: status,
         gradingStatus: gradingStatus,
         startedAt: startedAt,
         submittedAt: submittedAt,
         totalEarnedMarks: totalEarnedMarks,
         totalMaxMarks: totalMaxMarks,
         percentageScore: percentageScore,
       );

  /// Returns a shallow copy of this [AttemptSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AttemptSummaryDto copyWith({
    String? attemptId,
    String? assessmentId,
    String? assessmentTitle,
    _ig4wdebl.AssessmentType? assessmentType,
    String? courseId,
    _i5ymsah1.AttemptStatus? status,
    _i5svbepi.GradingStatus? gradingStatus,
    DateTime? startedAt,
    DateTime? submittedAt = const _isc.$UndefinedDateTime(),
    Object? totalEarnedMarks = _Undefined,
    Object? totalMaxMarks = _Undefined,
    Object? percentageScore = _Undefined,
  }) {
    return AttemptSummaryDto(
      attemptId: attemptId ?? this.attemptId,
      assessmentId: assessmentId ?? this.assessmentId,
      assessmentTitle: assessmentTitle ?? this.assessmentTitle,
      assessmentType: assessmentType ?? this.assessmentType,
      courseId: courseId ?? this.courseId,
      status: status ?? this.status,
      gradingStatus: gradingStatus ?? this.gradingStatus,
      startedAt: startedAt ?? this.startedAt,
      submittedAt: submittedAt is _isc.UndefinedSentinel
          ? this.submittedAt
          : submittedAt,
      totalEarnedMarks: totalEarnedMarks is double?
          ? totalEarnedMarks
          : this.totalEarnedMarks,
      totalMaxMarks: totalMaxMarks is double?
          ? totalMaxMarks
          : this.totalMaxMarks,
      percentageScore: percentageScore is double?
          ? percentageScore
          : this.percentageScore,
    );
  }
}
