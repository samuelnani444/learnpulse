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
import '../../recovery/models/recovery_activity_type.dart' as _izo3pbwb;

/// Request for an owning teacher to assign an intervention task onto a
/// student's active recovery plan.
abstract class AssignInterventionRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AssignInterventionRequest._({
    required this.conceptId,
    required this.activityType,
    required this.title,
    required this.description,
    required this.instructions,
    required this.priority,
    required this.estimatedMinutes,
    bool? isPinned,
    this.teacherNote,
    this.relatedDocumentId,
    this.relatedAssessmentId,
  }) : isPinned = isPinned ?? true;

  factory AssignInterventionRequest({
    required String conceptId,
    required _izo3pbwb.RecoveryActivityType activityType,
    required String title,
    required String description,
    required String instructions,
    required _ihapmond.RecommendationPriority priority,
    required int estimatedMinutes,
    bool? isPinned,
    String? teacherNote,
    String? relatedDocumentId,
    String? relatedAssessmentId,
  }) = _AssignInterventionRequestImpl;

  factory AssignInterventionRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AssignInterventionRequest(
      conceptId: jsonSerialization['conceptId'] as String,
      activityType: _izo3pbwb.RecoveryActivityType.fromJson(
        (jsonSerialization['activityType'] as String),
      ),
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      instructions: jsonSerialization['instructions'] as String,
      priority: _ihapmond.RecommendationPriority.fromJson(
        (jsonSerialization['priority'] as String),
      ),
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int,
      isPinned: jsonSerialization['isPinned'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPinned']),
      teacherNote: jsonSerialization['teacherNote'] as String?,
      relatedDocumentId: jsonSerialization['relatedDocumentId'] as String?,
      relatedAssessmentId: jsonSerialization['relatedAssessmentId'] as String?,
    );
  }

  String conceptId;

  _izo3pbwb.RecoveryActivityType activityType;

  String title;

  String description;

  String instructions;

  _ihapmond.RecommendationPriority priority;

  int estimatedMinutes;

  bool isPinned;

  String? teacherNote;

  String? relatedDocumentId;

  String? relatedAssessmentId;

  /// Returns a shallow copy of this [AssignInterventionRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AssignInterventionRequest copyWith({
    String? conceptId,
    _izo3pbwb.RecoveryActivityType? activityType,
    String? title,
    String? description,
    String? instructions,
    _ihapmond.RecommendationPriority? priority,
    int? estimatedMinutes,
    bool? isPinned,
    String? teacherNote,
    String? relatedDocumentId,
    String? relatedAssessmentId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssignInterventionRequest',
      'conceptId': conceptId,
      'activityType': activityType.toJson(),
      'title': title,
      'description': description,
      'instructions': instructions,
      'priority': priority.toJson(),
      'estimatedMinutes': estimatedMinutes,
      'isPinned': isPinned,
      if (teacherNote != null) 'teacherNote': teacherNote,
      if (relatedDocumentId != null) 'relatedDocumentId': relatedDocumentId,
      if (relatedAssessmentId != null)
        'relatedAssessmentId': relatedAssessmentId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AssignInterventionRequest',
      'conceptId': conceptId,
      'activityType': activityType.toJson(),
      'title': title,
      'description': description,
      'instructions': instructions,
      'priority': priority.toJson(),
      'estimatedMinutes': estimatedMinutes,
      'isPinned': isPinned,
      if (teacherNote != null) 'teacherNote': teacherNote,
      if (relatedDocumentId != null) 'relatedDocumentId': relatedDocumentId,
      if (relatedAssessmentId != null)
        'relatedAssessmentId': relatedAssessmentId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssignInterventionRequestImpl extends AssignInterventionRequest {
  _AssignInterventionRequestImpl({
    required String conceptId,
    required _izo3pbwb.RecoveryActivityType activityType,
    required String title,
    required String description,
    required String instructions,
    required _ihapmond.RecommendationPriority priority,
    required int estimatedMinutes,
    bool? isPinned,
    String? teacherNote,
    String? relatedDocumentId,
    String? relatedAssessmentId,
  }) : super._(
         conceptId: conceptId,
         activityType: activityType,
         title: title,
         description: description,
         instructions: instructions,
         priority: priority,
         estimatedMinutes: estimatedMinutes,
         isPinned: isPinned,
         teacherNote: teacherNote,
         relatedDocumentId: relatedDocumentId,
         relatedAssessmentId: relatedAssessmentId,
       );

  /// Returns a shallow copy of this [AssignInterventionRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AssignInterventionRequest copyWith({
    String? conceptId,
    _izo3pbwb.RecoveryActivityType? activityType,
    String? title,
    String? description,
    String? instructions,
    _ihapmond.RecommendationPriority? priority,
    int? estimatedMinutes,
    bool? isPinned,
    Object? teacherNote = _Undefined,
    Object? relatedDocumentId = _Undefined,
    Object? relatedAssessmentId = _Undefined,
  }) {
    return AssignInterventionRequest(
      conceptId: conceptId ?? this.conceptId,
      activityType: activityType ?? this.activityType,
      title: title ?? this.title,
      description: description ?? this.description,
      instructions: instructions ?? this.instructions,
      priority: priority ?? this.priority,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      isPinned: isPinned ?? this.isPinned,
      teacherNote: teacherNote is String? ? teacherNote : this.teacherNote,
      relatedDocumentId: relatedDocumentId is String?
          ? relatedDocumentId
          : this.relatedDocumentId,
      relatedAssessmentId: relatedAssessmentId is String?
          ? relatedAssessmentId
          : this.relatedAssessmentId,
    );
  }
}
