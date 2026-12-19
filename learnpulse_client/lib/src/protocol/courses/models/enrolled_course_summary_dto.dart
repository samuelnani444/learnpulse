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
import '../../mastery/models/mastery_band.dart' as _idnk340j;

/// Enrolled course summary aligned with the Student Dashboard frontend contract.
///
/// Progress and concept fields return truthful zero / `unassessed` defaults
/// until later milestones populate real assessment and mastery evidence.
abstract class EnrolledCourseSummaryDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EnrolledCourseSummaryDto._({
    required this.courseId,
    required this.code,
    required this.title,
    required this.instructorName,
    required this.completionPercent,
    required this.averageMasteryPercent,
    required this.masteryBand,
    required this.totalConcepts,
    required this.masteredConcepts,
    required this.upcomingAssessmentCount,
  });

  factory EnrolledCourseSummaryDto({
    required String courseId,
    required String code,
    required String title,
    required String instructorName,
    required double completionPercent,
    required double averageMasteryPercent,
    required _idnk340j.MasteryBand masteryBand,
    required int totalConcepts,
    required int masteredConcepts,
    required int upcomingAssessmentCount,
  }) = _EnrolledCourseSummaryDtoImpl;

  factory EnrolledCourseSummaryDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return EnrolledCourseSummaryDto(
      courseId: jsonSerialization['courseId'] as String,
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      instructorName: jsonSerialization['instructorName'] as String,
      completionPercent: (jsonSerialization['completionPercent'] as num)
          .toDouble(),
      averageMasteryPercent: (jsonSerialization['averageMasteryPercent'] as num)
          .toDouble(),
      masteryBand: _idnk340j.MasteryBand.fromJson(
        (jsonSerialization['masteryBand'] as String),
      ),
      totalConcepts: jsonSerialization['totalConcepts'] as int,
      masteredConcepts: jsonSerialization['masteredConcepts'] as int,
      upcomingAssessmentCount:
          jsonSerialization['upcomingAssessmentCount'] as int,
    );
  }

  String courseId;

  String code;

  String title;

  String instructorName;

  double completionPercent;

  double averageMasteryPercent;

  _idnk340j.MasteryBand masteryBand;

  int totalConcepts;

  int masteredConcepts;

  int upcomingAssessmentCount;

  /// Returns a shallow copy of this [EnrolledCourseSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EnrolledCourseSummaryDto copyWith({
    String? courseId,
    String? code,
    String? title,
    String? instructorName,
    double? completionPercent,
    double? averageMasteryPercent,
    _idnk340j.MasteryBand? masteryBand,
    int? totalConcepts,
    int? masteredConcepts,
    int? upcomingAssessmentCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EnrolledCourseSummaryDto',
      'courseId': courseId,
      'code': code,
      'title': title,
      'instructorName': instructorName,
      'completionPercent': completionPercent,
      'averageMasteryPercent': averageMasteryPercent,
      'masteryBand': masteryBand.toJson(),
      'totalConcepts': totalConcepts,
      'masteredConcepts': masteredConcepts,
      'upcomingAssessmentCount': upcomingAssessmentCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EnrolledCourseSummaryDto',
      'courseId': courseId,
      'code': code,
      'title': title,
      'instructorName': instructorName,
      'completionPercent': completionPercent,
      'averageMasteryPercent': averageMasteryPercent,
      'masteryBand': masteryBand.toJson(),
      'totalConcepts': totalConcepts,
      'masteredConcepts': masteredConcepts,
      'upcomingAssessmentCount': upcomingAssessmentCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _EnrolledCourseSummaryDtoImpl extends EnrolledCourseSummaryDto {
  _EnrolledCourseSummaryDtoImpl({
    required String courseId,
    required String code,
    required String title,
    required String instructorName,
    required double completionPercent,
    required double averageMasteryPercent,
    required _idnk340j.MasteryBand masteryBand,
    required int totalConcepts,
    required int masteredConcepts,
    required int upcomingAssessmentCount,
  }) : super._(
         courseId: courseId,
         code: code,
         title: title,
         instructorName: instructorName,
         completionPercent: completionPercent,
         averageMasteryPercent: averageMasteryPercent,
         masteryBand: masteryBand,
         totalConcepts: totalConcepts,
         masteredConcepts: masteredConcepts,
         upcomingAssessmentCount: upcomingAssessmentCount,
       );

  /// Returns a shallow copy of this [EnrolledCourseSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EnrolledCourseSummaryDto copyWith({
    String? courseId,
    String? code,
    String? title,
    String? instructorName,
    double? completionPercent,
    double? averageMasteryPercent,
    _idnk340j.MasteryBand? masteryBand,
    int? totalConcepts,
    int? masteredConcepts,
    int? upcomingAssessmentCount,
  }) {
    return EnrolledCourseSummaryDto(
      courseId: courseId ?? this.courseId,
      code: code ?? this.code,
      title: title ?? this.title,
      instructorName: instructorName ?? this.instructorName,
      completionPercent: completionPercent ?? this.completionPercent,
      averageMasteryPercent:
          averageMasteryPercent ?? this.averageMasteryPercent,
      masteryBand: masteryBand ?? this.masteryBand,
      totalConcepts: totalConcepts ?? this.totalConcepts,
      masteredConcepts: masteredConcepts ?? this.masteredConcepts,
      upcomingAssessmentCount:
          upcomingAssessmentCount ?? this.upcomingAssessmentCount,
    );
  }
}
