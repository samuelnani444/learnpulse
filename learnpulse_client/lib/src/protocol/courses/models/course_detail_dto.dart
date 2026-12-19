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
import 'package:learnpulse_client/src/protocol/protocol.dart' as _ii81frjq;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../courses/models/enrolled_course_summary_dto.dart' as _ifh484qj;

/// Detailed course overview aligned with the Student Dashboard frontend contract.
abstract class CourseDetailDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CourseDetailDto._({
    required this.course,
    required this.description,
    required this.conceptHighlights,
    required this.recentMilestone,
    required this.activeRecoveryTaskCount,
  });

  factory CourseDetailDto({
    required _ifh484qj.EnrolledCourseSummaryDto course,
    required String description,
    required List<String> conceptHighlights,
    required String recentMilestone,
    required int activeRecoveryTaskCount,
  }) = _CourseDetailDtoImpl;

  factory CourseDetailDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return CourseDetailDto(
      course: _ii81frjq.Protocol()
          .deserialize<_ifh484qj.EnrolledCourseSummaryDto>(
            jsonSerialization['course'],
          ),
      description: jsonSerialization['description'] as String,
      conceptHighlights: _ii81frjq.Protocol().deserialize<List<String>>(
        jsonSerialization['conceptHighlights'],
      ),
      recentMilestone: jsonSerialization['recentMilestone'] as String,
      activeRecoveryTaskCount:
          jsonSerialization['activeRecoveryTaskCount'] as int,
    );
  }

  _ifh484qj.EnrolledCourseSummaryDto course;

  String description;

  List<String> conceptHighlights;

  String recentMilestone;

  int activeRecoveryTaskCount;

  /// Returns a shallow copy of this [CourseDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CourseDetailDto copyWith({
    _ifh484qj.EnrolledCourseSummaryDto? course,
    String? description,
    List<String>? conceptHighlights,
    String? recentMilestone,
    int? activeRecoveryTaskCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CourseDetailDto',
      'course': course.toJson(),
      'description': description,
      'conceptHighlights': conceptHighlights.toJson(),
      'recentMilestone': recentMilestone,
      'activeRecoveryTaskCount': activeRecoveryTaskCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CourseDetailDto',
      'course': course.toJsonForProtocol(),
      'description': description,
      'conceptHighlights': conceptHighlights.toJson(),
      'recentMilestone': recentMilestone,
      'activeRecoveryTaskCount': activeRecoveryTaskCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CourseDetailDtoImpl extends CourseDetailDto {
  _CourseDetailDtoImpl({
    required _ifh484qj.EnrolledCourseSummaryDto course,
    required String description,
    required List<String> conceptHighlights,
    required String recentMilestone,
    required int activeRecoveryTaskCount,
  }) : super._(
         course: course,
         description: description,
         conceptHighlights: conceptHighlights,
         recentMilestone: recentMilestone,
         activeRecoveryTaskCount: activeRecoveryTaskCount,
       );

  /// Returns a shallow copy of this [CourseDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CourseDetailDto copyWith({
    _ifh484qj.EnrolledCourseSummaryDto? course,
    String? description,
    List<String>? conceptHighlights,
    String? recentMilestone,
    int? activeRecoveryTaskCount,
  }) {
    return CourseDetailDto(
      course: course ?? this.course.copyWith(),
      description: description ?? this.description,
      conceptHighlights:
          conceptHighlights ?? this.conceptHighlights.map((e0) => e0).toList(),
      recentMilestone: recentMilestone ?? this.recentMilestone,
      activeRecoveryTaskCount:
          activeRecoveryTaskCount ?? this.activeRecoveryTaskCount,
    );
  }
}
