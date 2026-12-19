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
import '../../dashboard/models/recommendation_priority.dart' as _ihapmond;
import '../../dashboard/models/recommended_activity_kind.dart' as _ilpu9k1x;

/// Recommended next learning action surfaced on the Student Dashboard.
abstract class RecommendedActivityDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RecommendedActivityDto._({
    required this.id,
    required this.title,
    required this.conceptName,
    required this.courseCode,
    required this.kind,
    required this.priority,
    required this.estimatedMinutes,
    required this.rationale,
    required this.actionLabel,
  });

  factory RecommendedActivityDto({
    required String id,
    required String title,
    required String conceptName,
    required String courseCode,
    required _ilpu9k1x.RecommendedActivityKind kind,
    required _ihapmond.RecommendationPriority priority,
    required int estimatedMinutes,
    required String rationale,
    required String actionLabel,
  }) = _RecommendedActivityDtoImpl;

  factory RecommendedActivityDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return RecommendedActivityDto(
      id: jsonSerialization['id'] as String,
      title: jsonSerialization['title'] as String,
      conceptName: jsonSerialization['conceptName'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      kind: _ilpu9k1x.RecommendedActivityKind.fromJson(
        (jsonSerialization['kind'] as String),
      ),
      priority: _ihapmond.RecommendationPriority.fromJson(
        (jsonSerialization['priority'] as String),
      ),
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int,
      rationale: jsonSerialization['rationale'] as String,
      actionLabel: jsonSerialization['actionLabel'] as String,
    );
  }

  String id;

  String title;

  String conceptName;

  String courseCode;

  _ilpu9k1x.RecommendedActivityKind kind;

  _ihapmond.RecommendationPriority priority;

  int estimatedMinutes;

  String rationale;

  String actionLabel;

  /// Returns a shallow copy of this [RecommendedActivityDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecommendedActivityDto copyWith({
    String? id,
    String? title,
    String? conceptName,
    String? courseCode,
    _ilpu9k1x.RecommendedActivityKind? kind,
    _ihapmond.RecommendationPriority? priority,
    int? estimatedMinutes,
    String? rationale,
    String? actionLabel,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecommendedActivityDto',
      'id': id,
      'title': title,
      'conceptName': conceptName,
      'courseCode': courseCode,
      'kind': kind.toJson(),
      'priority': priority.toJson(),
      'estimatedMinutes': estimatedMinutes,
      'rationale': rationale,
      'actionLabel': actionLabel,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecommendedActivityDto',
      'id': id,
      'title': title,
      'conceptName': conceptName,
      'courseCode': courseCode,
      'kind': kind.toJson(),
      'priority': priority.toJson(),
      'estimatedMinutes': estimatedMinutes,
      'rationale': rationale,
      'actionLabel': actionLabel,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RecommendedActivityDtoImpl extends RecommendedActivityDto {
  _RecommendedActivityDtoImpl({
    required String id,
    required String title,
    required String conceptName,
    required String courseCode,
    required _ilpu9k1x.RecommendedActivityKind kind,
    required _ihapmond.RecommendationPriority priority,
    required int estimatedMinutes,
    required String rationale,
    required String actionLabel,
  }) : super._(
         id: id,
         title: title,
         conceptName: conceptName,
         courseCode: courseCode,
         kind: kind,
         priority: priority,
         estimatedMinutes: estimatedMinutes,
         rationale: rationale,
         actionLabel: actionLabel,
       );

  /// Returns a shallow copy of this [RecommendedActivityDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecommendedActivityDto copyWith({
    String? id,
    String? title,
    String? conceptName,
    String? courseCode,
    _ilpu9k1x.RecommendedActivityKind? kind,
    _ihapmond.RecommendationPriority? priority,
    int? estimatedMinutes,
    String? rationale,
    String? actionLabel,
  }) {
    return RecommendedActivityDto(
      id: id ?? this.id,
      title: title ?? this.title,
      conceptName: conceptName ?? this.conceptName,
      courseCode: courseCode ?? this.courseCode,
      kind: kind ?? this.kind,
      priority: priority ?? this.priority,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      rationale: rationale ?? this.rationale,
      actionLabel: actionLabel ?? this.actionLabel,
    );
  }
}
