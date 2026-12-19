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
import '../../recovery/models/recovery_activity_status.dart' as _irv1ez14;
import '../../recovery/models/recovery_activity_type.dart' as _izo3pbwb;

/// Client-safe representation of a single personalized recovery activity.
///
/// Intentionally omits internal storage paths, raw chunk payloads, and auth IDs.
abstract class RecoveryActivityDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RecoveryActivityDto._({
    required this.activityId,
    required this.recoveryPlanId,
    this.knowledgeGapId,
    required this.conceptId,
    required this.conceptName,
    required this.activityType,
    required this.title,
    required this.description,
    required this.instructions,
    required this.rationale,
    required this.activityOrder,
    required this.estimatedMinutes,
    required this.priority,
    required this.status,
    this.relatedDocumentId,
    this.relatedDocumentName,
    this.pageReference,
    this.relatedAssessmentId,
    this.relatedAssessmentTitle,
    required this.aiGeneratedGuidance,
    bool? isPinned,
    bool? isTeacherAssigned,
    this.teacherNote,
    this.teacherNoteUpdatedAt,
    this.completedAt,
  }) : isPinned = isPinned ?? false,
       isTeacherAssigned = isTeacherAssigned ?? false;

  factory RecoveryActivityDto({
    required String activityId,
    required String recoveryPlanId,
    String? knowledgeGapId,
    required String conceptId,
    required String conceptName,
    required _izo3pbwb.RecoveryActivityType activityType,
    required String title,
    required String description,
    required String instructions,
    required String rationale,
    required int activityOrder,
    required int estimatedMinutes,
    required _ihapmond.RecommendationPriority priority,
    required _irv1ez14.RecoveryActivityStatus status,
    String? relatedDocumentId,
    String? relatedDocumentName,
    int? pageReference,
    String? relatedAssessmentId,
    String? relatedAssessmentTitle,
    required bool aiGeneratedGuidance,
    bool? isPinned,
    bool? isTeacherAssigned,
    String? teacherNote,
    DateTime? teacherNoteUpdatedAt,
    DateTime? completedAt,
  }) = _RecoveryActivityDtoImpl;

  factory RecoveryActivityDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecoveryActivityDto(
      activityId: jsonSerialization['activityId'] as String,
      recoveryPlanId: jsonSerialization['recoveryPlanId'] as String,
      knowledgeGapId: jsonSerialization['knowledgeGapId'] as String?,
      conceptId: jsonSerialization['conceptId'] as String,
      conceptName: jsonSerialization['conceptName'] as String,
      activityType: _izo3pbwb.RecoveryActivityType.fromJson(
        (jsonSerialization['activityType'] as String),
      ),
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      instructions: jsonSerialization['instructions'] as String,
      rationale: jsonSerialization['rationale'] as String,
      activityOrder: jsonSerialization['activityOrder'] as int,
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int,
      priority: _ihapmond.RecommendationPriority.fromJson(
        (jsonSerialization['priority'] as String),
      ),
      status: _irv1ez14.RecoveryActivityStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      relatedDocumentId: jsonSerialization['relatedDocumentId'] as String?,
      relatedDocumentName: jsonSerialization['relatedDocumentName'] as String?,
      pageReference: jsonSerialization['pageReference'] as int?,
      relatedAssessmentId: jsonSerialization['relatedAssessmentId'] as String?,
      relatedAssessmentTitle:
          jsonSerialization['relatedAssessmentTitle'] as String?,
      aiGeneratedGuidance: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['aiGeneratedGuidance'],
      ),
      isPinned: jsonSerialization['isPinned'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPinned']),
      isTeacherAssigned: jsonSerialization['isTeacherAssigned'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isTeacherAssigned'],
            ),
      teacherNote: jsonSerialization['teacherNote'] as String?,
      teacherNoteUpdatedAt: jsonSerialization['teacherNoteUpdatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['teacherNoteUpdatedAt'],
            ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  String activityId;

  String recoveryPlanId;

  String? knowledgeGapId;

  String conceptId;

  String conceptName;

  _izo3pbwb.RecoveryActivityType activityType;

  String title;

  String description;

  String instructions;

  String rationale;

  int activityOrder;

  int estimatedMinutes;

  _ihapmond.RecommendationPriority priority;

  _irv1ez14.RecoveryActivityStatus status;

  String? relatedDocumentId;

  String? relatedDocumentName;

  int? pageReference;

  String? relatedAssessmentId;

  String? relatedAssessmentTitle;

  bool aiGeneratedGuidance;

  bool isPinned;

  bool isTeacherAssigned;

  String? teacherNote;

  DateTime? teacherNoteUpdatedAt;

  DateTime? completedAt;

  /// Returns a shallow copy of this [RecoveryActivityDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecoveryActivityDto copyWith({
    String? activityId,
    String? recoveryPlanId,
    String? knowledgeGapId,
    String? conceptId,
    String? conceptName,
    _izo3pbwb.RecoveryActivityType? activityType,
    String? title,
    String? description,
    String? instructions,
    String? rationale,
    int? activityOrder,
    int? estimatedMinutes,
    _ihapmond.RecommendationPriority? priority,
    _irv1ez14.RecoveryActivityStatus? status,
    String? relatedDocumentId,
    String? relatedDocumentName,
    int? pageReference,
    String? relatedAssessmentId,
    String? relatedAssessmentTitle,
    bool? aiGeneratedGuidance,
    bool? isPinned,
    bool? isTeacherAssigned,
    String? teacherNote,
    DateTime? teacherNoteUpdatedAt = const _isc.$UndefinedDateTime(),
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecoveryActivityDto',
      'activityId': activityId,
      'recoveryPlanId': recoveryPlanId,
      if (knowledgeGapId != null) 'knowledgeGapId': knowledgeGapId,
      'conceptId': conceptId,
      'conceptName': conceptName,
      'activityType': activityType.toJson(),
      'title': title,
      'description': description,
      'instructions': instructions,
      'rationale': rationale,
      'activityOrder': activityOrder,
      'estimatedMinutes': estimatedMinutes,
      'priority': priority.toJson(),
      'status': status.toJson(),
      if (relatedDocumentId != null) 'relatedDocumentId': relatedDocumentId,
      if (relatedDocumentName != null)
        'relatedDocumentName': relatedDocumentName,
      if (pageReference != null) 'pageReference': pageReference,
      if (relatedAssessmentId != null)
        'relatedAssessmentId': relatedAssessmentId,
      if (relatedAssessmentTitle != null)
        'relatedAssessmentTitle': relatedAssessmentTitle,
      'aiGeneratedGuidance': aiGeneratedGuidance,
      'isPinned': isPinned,
      'isTeacherAssigned': isTeacherAssigned,
      if (teacherNote != null) 'teacherNote': teacherNote,
      if (teacherNoteUpdatedAt != null)
        'teacherNoteUpdatedAt': teacherNoteUpdatedAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecoveryActivityDto',
      'activityId': activityId,
      'recoveryPlanId': recoveryPlanId,
      if (knowledgeGapId != null) 'knowledgeGapId': knowledgeGapId,
      'conceptId': conceptId,
      'conceptName': conceptName,
      'activityType': activityType.toJson(),
      'title': title,
      'description': description,
      'instructions': instructions,
      'rationale': rationale,
      'activityOrder': activityOrder,
      'estimatedMinutes': estimatedMinutes,
      'priority': priority.toJson(),
      'status': status.toJson(),
      if (relatedDocumentId != null) 'relatedDocumentId': relatedDocumentId,
      if (relatedDocumentName != null)
        'relatedDocumentName': relatedDocumentName,
      if (pageReference != null) 'pageReference': pageReference,
      if (relatedAssessmentId != null)
        'relatedAssessmentId': relatedAssessmentId,
      if (relatedAssessmentTitle != null)
        'relatedAssessmentTitle': relatedAssessmentTitle,
      'aiGeneratedGuidance': aiGeneratedGuidance,
      'isPinned': isPinned,
      'isTeacherAssigned': isTeacherAssigned,
      if (teacherNote != null) 'teacherNote': teacherNote,
      if (teacherNoteUpdatedAt != null)
        'teacherNoteUpdatedAt': teacherNoteUpdatedAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecoveryActivityDtoImpl extends RecoveryActivityDto {
  _RecoveryActivityDtoImpl({
    required String activityId,
    required String recoveryPlanId,
    String? knowledgeGapId,
    required String conceptId,
    required String conceptName,
    required _izo3pbwb.RecoveryActivityType activityType,
    required String title,
    required String description,
    required String instructions,
    required String rationale,
    required int activityOrder,
    required int estimatedMinutes,
    required _ihapmond.RecommendationPriority priority,
    required _irv1ez14.RecoveryActivityStatus status,
    String? relatedDocumentId,
    String? relatedDocumentName,
    int? pageReference,
    String? relatedAssessmentId,
    String? relatedAssessmentTitle,
    required bool aiGeneratedGuidance,
    bool? isPinned,
    bool? isTeacherAssigned,
    String? teacherNote,
    DateTime? teacherNoteUpdatedAt,
    DateTime? completedAt,
  }) : super._(
         activityId: activityId,
         recoveryPlanId: recoveryPlanId,
         knowledgeGapId: knowledgeGapId,
         conceptId: conceptId,
         conceptName: conceptName,
         activityType: activityType,
         title: title,
         description: description,
         instructions: instructions,
         rationale: rationale,
         activityOrder: activityOrder,
         estimatedMinutes: estimatedMinutes,
         priority: priority,
         status: status,
         relatedDocumentId: relatedDocumentId,
         relatedDocumentName: relatedDocumentName,
         pageReference: pageReference,
         relatedAssessmentId: relatedAssessmentId,
         relatedAssessmentTitle: relatedAssessmentTitle,
         aiGeneratedGuidance: aiGeneratedGuidance,
         isPinned: isPinned,
         isTeacherAssigned: isTeacherAssigned,
         teacherNote: teacherNote,
         teacherNoteUpdatedAt: teacherNoteUpdatedAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [RecoveryActivityDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecoveryActivityDto copyWith({
    String? activityId,
    String? recoveryPlanId,
    Object? knowledgeGapId = _Undefined,
    String? conceptId,
    String? conceptName,
    _izo3pbwb.RecoveryActivityType? activityType,
    String? title,
    String? description,
    String? instructions,
    String? rationale,
    int? activityOrder,
    int? estimatedMinutes,
    _ihapmond.RecommendationPriority? priority,
    _irv1ez14.RecoveryActivityStatus? status,
    Object? relatedDocumentId = _Undefined,
    Object? relatedDocumentName = _Undefined,
    Object? pageReference = _Undefined,
    Object? relatedAssessmentId = _Undefined,
    Object? relatedAssessmentTitle = _Undefined,
    bool? aiGeneratedGuidance,
    bool? isPinned,
    bool? isTeacherAssigned,
    Object? teacherNote = _Undefined,
    DateTime? teacherNoteUpdatedAt = const _isc.$UndefinedDateTime(),
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  }) {
    return RecoveryActivityDto(
      activityId: activityId ?? this.activityId,
      recoveryPlanId: recoveryPlanId ?? this.recoveryPlanId,
      knowledgeGapId: knowledgeGapId is String?
          ? knowledgeGapId
          : this.knowledgeGapId,
      conceptId: conceptId ?? this.conceptId,
      conceptName: conceptName ?? this.conceptName,
      activityType: activityType ?? this.activityType,
      title: title ?? this.title,
      description: description ?? this.description,
      instructions: instructions ?? this.instructions,
      rationale: rationale ?? this.rationale,
      activityOrder: activityOrder ?? this.activityOrder,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      relatedDocumentId: relatedDocumentId is String?
          ? relatedDocumentId
          : this.relatedDocumentId,
      relatedDocumentName: relatedDocumentName is String?
          ? relatedDocumentName
          : this.relatedDocumentName,
      pageReference: pageReference is int? ? pageReference : this.pageReference,
      relatedAssessmentId: relatedAssessmentId is String?
          ? relatedAssessmentId
          : this.relatedAssessmentId,
      relatedAssessmentTitle: relatedAssessmentTitle is String?
          ? relatedAssessmentTitle
          : this.relatedAssessmentTitle,
      aiGeneratedGuidance: aiGeneratedGuidance ?? this.aiGeneratedGuidance,
      isPinned: isPinned ?? this.isPinned,
      isTeacherAssigned: isTeacherAssigned ?? this.isTeacherAssigned,
      teacherNote: teacherNote is String? ? teacherNote : this.teacherNote,
      teacherNoteUpdatedAt: teacherNoteUpdatedAt is _isc.UndefinedSentinel
          ? this.teacherNoteUpdatedAt
          : teacherNoteUpdatedAt,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
    );
  }
}
