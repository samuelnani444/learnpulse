/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:learnpulse_server/src/generated/protocol.dart' as _i8cyh6qv;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import '../../assessments/models/assessment.dart' as _i746uw25;
import '../../concepts/models/concept.dart' as _iirfap5y;
import '../../dashboard/models/recommendation_priority.dart' as _ihapmond;
import '../../diagnosis/models/knowledge_gap.dart' as _iaxj0p9i;
import '../../documents/models/course_document.dart' as _i9xh86za;
import '../../documents/models/document_chunk.dart' as _iomkjcbc;
import '../../recovery/models/recovery_activity.dart' as _irxv285i;
import '../../recovery/models/recovery_activity_status.dart' as _irv1ez14;
import '../../recovery/models/recovery_activity_type.dart' as _izo3pbwb;
import '../../recovery/models/recovery_plan.dart' as _i8am23na;

/// Server-only ordered learning activity inside a [RecoveryPlan].
abstract class RecoveryActivity
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  RecoveryActivity._({
    this.id,
    required this.recoveryPlanId,
    this.recoveryPlan,
    this.knowledgeGapId,
    this.knowledgeGap,
    required this.conceptId,
    this.concept,
    required this.activityType,
    required this.title,
    required this.description,
    required this.instructions,
    required this.rationale,
    required this.activityOrder,
    required this.estimatedMinutes,
    required this.priority,
    _irv1ez14.RecoveryActivityStatus? status,
    this.relatedDocumentId,
    this.relatedDocument,
    this.relatedDocumentChunkId,
    this.relatedDocumentChunk,
    this.relatedAssessmentId,
    this.relatedAssessment,
    this.pageReference,
    bool? aiGeneratedGuidance,
    bool? isPinned,
    bool? isTeacherAssigned,
    this.assignedByTeacherAuthUserId,
    this.assignedByTeacherAuthUser,
    this.carriedFromActivityId,
    this.carriedFromActivity,
    this.teacherNote,
    this.teacherNoteUpdatedAt,
    this.preservationKey,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.completedAt,
  }) : status = status ?? _irv1ez14.RecoveryActivityStatus.pending,
       aiGeneratedGuidance = aiGeneratedGuidance ?? false,
       isPinned = isPinned ?? false,
       isTeacherAssigned = isTeacherAssigned ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory RecoveryActivity({
    _is.UuidValue? id,
    required _is.UuidValue recoveryPlanId,
    _i8am23na.RecoveryPlan? recoveryPlan,
    _is.UuidValue? knowledgeGapId,
    _iaxj0p9i.KnowledgeGap? knowledgeGap,
    required _is.UuidValue conceptId,
    _iirfap5y.Concept? concept,
    required _izo3pbwb.RecoveryActivityType activityType,
    required String title,
    required String description,
    required String instructions,
    required String rationale,
    required int activityOrder,
    required int estimatedMinutes,
    required _ihapmond.RecommendationPriority priority,
    _irv1ez14.RecoveryActivityStatus? status,
    _is.UuidValue? relatedDocumentId,
    _i9xh86za.CourseDocument? relatedDocument,
    _is.UuidValue? relatedDocumentChunkId,
    _iomkjcbc.DocumentChunk? relatedDocumentChunk,
    _is.UuidValue? relatedAssessmentId,
    _i746uw25.Assessment? relatedAssessment,
    int? pageReference,
    bool? aiGeneratedGuidance,
    bool? isPinned,
    bool? isTeacherAssigned,
    _is.UuidValue? assignedByTeacherAuthUserId,
    _iacs.AuthUser? assignedByTeacherAuthUser,
    _is.UuidValue? carriedFromActivityId,
    _irxv285i.RecoveryActivity? carriedFromActivity,
    String? teacherNote,
    DateTime? teacherNoteUpdatedAt,
    String? preservationKey,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? completedAt,
  }) = _RecoveryActivityImpl;

  factory RecoveryActivity.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecoveryActivity(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      recoveryPlanId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['recoveryPlanId'],
      ),
      recoveryPlan: jsonSerialization['recoveryPlan'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i8am23na.RecoveryPlan>(
              jsonSerialization['recoveryPlan'],
            ),
      knowledgeGapId: jsonSerialization['knowledgeGapId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['knowledgeGapId'],
            ),
      knowledgeGap: jsonSerialization['knowledgeGap'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iaxj0p9i.KnowledgeGap>(
              jsonSerialization['knowledgeGap'],
            ),
      conceptId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['conceptId'],
      ),
      concept: jsonSerialization['concept'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iirfap5y.Concept>(
              jsonSerialization['concept'],
            ),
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
      status: jsonSerialization['status'] == null
          ? null
          : _irv1ez14.RecoveryActivityStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      relatedDocumentId: jsonSerialization['relatedDocumentId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['relatedDocumentId'],
            ),
      relatedDocument: jsonSerialization['relatedDocument'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i9xh86za.CourseDocument>(
              jsonSerialization['relatedDocument'],
            ),
      relatedDocumentChunkId:
          jsonSerialization['relatedDocumentChunkId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['relatedDocumentChunkId'],
            ),
      relatedDocumentChunk: jsonSerialization['relatedDocumentChunk'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iomkjcbc.DocumentChunk>(
              jsonSerialization['relatedDocumentChunk'],
            ),
      relatedAssessmentId: jsonSerialization['relatedAssessmentId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['relatedAssessmentId'],
            ),
      relatedAssessment: jsonSerialization['relatedAssessment'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i746uw25.Assessment>(
              jsonSerialization['relatedAssessment'],
            ),
      pageReference: jsonSerialization['pageReference'] as int?,
      aiGeneratedGuidance: jsonSerialization['aiGeneratedGuidance'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['aiGeneratedGuidance'],
            ),
      isPinned: jsonSerialization['isPinned'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPinned']),
      isTeacherAssigned: jsonSerialization['isTeacherAssigned'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isTeacherAssigned'],
            ),
      assignedByTeacherAuthUserId:
          jsonSerialization['assignedByTeacherAuthUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['assignedByTeacherAuthUserId'],
            ),
      assignedByTeacherAuthUser:
          jsonSerialization['assignedByTeacherAuthUser'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['assignedByTeacherAuthUser'],
            ),
      carriedFromActivityId: jsonSerialization['carriedFromActivityId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['carriedFromActivityId'],
            ),
      carriedFromActivity: jsonSerialization['carriedFromActivity'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_irxv285i.RecoveryActivity>(
              jsonSerialization['carriedFromActivity'],
            ),
      teacherNote: jsonSerialization['teacherNote'] as String?,
      teacherNoteUpdatedAt: jsonSerialization['teacherNoteUpdatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['teacherNoteUpdatedAt'],
            ),
      preservationKey: jsonSerialization['preservationKey'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  static final t = RecoveryActivityTable();

  static const db = RecoveryActivityRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue recoveryPlanId;

  _i8am23na.RecoveryPlan? recoveryPlan;

  _is.UuidValue? knowledgeGapId;

  _iaxj0p9i.KnowledgeGap? knowledgeGap;

  _is.UuidValue conceptId;

  _iirfap5y.Concept? concept;

  _izo3pbwb.RecoveryActivityType activityType;

  String title;

  String description;

  String instructions;

  String rationale;

  int activityOrder;

  int estimatedMinutes;

  _ihapmond.RecommendationPriority priority;

  _irv1ez14.RecoveryActivityStatus status;

  _is.UuidValue? relatedDocumentId;

  _i9xh86za.CourseDocument? relatedDocument;

  _is.UuidValue? relatedDocumentChunkId;

  _iomkjcbc.DocumentChunk? relatedDocumentChunk;

  _is.UuidValue? relatedAssessmentId;

  _i746uw25.Assessment? relatedAssessment;

  int? pageReference;

  bool aiGeneratedGuidance;

  bool isPinned;

  bool isTeacherAssigned;

  _is.UuidValue? assignedByTeacherAuthUserId;

  _iacs.AuthUser? assignedByTeacherAuthUser;

  _is.UuidValue? carriedFromActivityId;

  _irxv285i.RecoveryActivity? carriedFromActivity;

  String? teacherNote;

  DateTime? teacherNoteUpdatedAt;

  String? preservationKey;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? completedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [RecoveryActivity]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RecoveryActivity copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? recoveryPlanId,
    _i8am23na.RecoveryPlan? recoveryPlan =
        const _UndefinedRecoveryActivity$recoveryPlan(),
    _is.UuidValue? knowledgeGapId = const _is.$UndefinedUuidValue(),
    _iaxj0p9i.KnowledgeGap? knowledgeGap =
        const _UndefinedRecoveryActivity$knowledgeGap(),
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept = const _UndefinedRecoveryActivity$concept(),
    _izo3pbwb.RecoveryActivityType? activityType,
    String? title,
    String? description,
    String? instructions,
    String? rationale,
    int? activityOrder,
    int? estimatedMinutes,
    _ihapmond.RecommendationPriority? priority,
    _irv1ez14.RecoveryActivityStatus? status,
    _is.UuidValue? relatedDocumentId = const _is.$UndefinedUuidValue(),
    _i9xh86za.CourseDocument? relatedDocument =
        const _UndefinedRecoveryActivity$relatedDocument(),
    _is.UuidValue? relatedDocumentChunkId = const _is.$UndefinedUuidValue(),
    _iomkjcbc.DocumentChunk? relatedDocumentChunk =
        const _UndefinedRecoveryActivity$relatedDocumentChunk(),
    _is.UuidValue? relatedAssessmentId = const _is.$UndefinedUuidValue(),
    _i746uw25.Assessment? relatedAssessment =
        const _UndefinedRecoveryActivity$relatedAssessment(),
    int? pageReference,
    bool? aiGeneratedGuidance,
    bool? isPinned,
    bool? isTeacherAssigned,
    _is.UuidValue? assignedByTeacherAuthUserId =
        const _is.$UndefinedUuidValue(),
    _iacs.AuthUser? assignedByTeacherAuthUser =
        const _UndefinedRecoveryActivity$assignedByTeacherAuthUser(),
    _is.UuidValue? carriedFromActivityId = const _is.$UndefinedUuidValue(),
    _irxv285i.RecoveryActivity? carriedFromActivity =
        const _UndefinedRecoveryActivity$carriedFromActivity(),
    String? teacherNote,
    DateTime? teacherNoteUpdatedAt = const _is.$UndefinedDateTime(),
    String? preservationKey,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? completedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecoveryActivity',
      if (id != null) 'id': id?.toJson(),
      'recoveryPlanId': recoveryPlanId.toJson(),
      if (recoveryPlan != null) 'recoveryPlan': recoveryPlan?.toJson(),
      if (knowledgeGapId != null) 'knowledgeGapId': knowledgeGapId?.toJson(),
      if (knowledgeGap != null) 'knowledgeGap': knowledgeGap?.toJson(),
      'conceptId': conceptId.toJson(),
      if (concept != null) 'concept': concept?.toJson(),
      'activityType': activityType.toJson(),
      'title': title,
      'description': description,
      'instructions': instructions,
      'rationale': rationale,
      'activityOrder': activityOrder,
      'estimatedMinutes': estimatedMinutes,
      'priority': priority.toJson(),
      'status': status.toJson(),
      if (relatedDocumentId != null)
        'relatedDocumentId': relatedDocumentId?.toJson(),
      if (relatedDocument != null) 'relatedDocument': relatedDocument?.toJson(),
      if (relatedDocumentChunkId != null)
        'relatedDocumentChunkId': relatedDocumentChunkId?.toJson(),
      if (relatedDocumentChunk != null)
        'relatedDocumentChunk': relatedDocumentChunk?.toJson(),
      if (relatedAssessmentId != null)
        'relatedAssessmentId': relatedAssessmentId?.toJson(),
      if (relatedAssessment != null)
        'relatedAssessment': relatedAssessment?.toJson(),
      if (pageReference != null) 'pageReference': pageReference,
      'aiGeneratedGuidance': aiGeneratedGuidance,
      'isPinned': isPinned,
      'isTeacherAssigned': isTeacherAssigned,
      if (assignedByTeacherAuthUserId != null)
        'assignedByTeacherAuthUserId': assignedByTeacherAuthUserId?.toJson(),
      if (assignedByTeacherAuthUser != null)
        'assignedByTeacherAuthUser': assignedByTeacherAuthUser?.toJson(),
      if (carriedFromActivityId != null)
        'carriedFromActivityId': carriedFromActivityId?.toJson(),
      if (carriedFromActivity != null)
        'carriedFromActivity': carriedFromActivity?.toJson(),
      if (teacherNote != null) 'teacherNote': teacherNote,
      if (teacherNoteUpdatedAt != null)
        'teacherNoteUpdatedAt': teacherNoteUpdatedAt?.toJson(),
      if (preservationKey != null) 'preservationKey': preservationKey,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static RecoveryActivityInclude include({
    _i8am23na.RecoveryPlanInclude? recoveryPlan,
    _iaxj0p9i.KnowledgeGapInclude? knowledgeGap,
    _iirfap5y.ConceptInclude? concept,
    _i9xh86za.CourseDocumentInclude? relatedDocument,
    _iomkjcbc.DocumentChunkInclude? relatedDocumentChunk,
    _i746uw25.AssessmentInclude? relatedAssessment,
    _iacs.AuthUserInclude? assignedByTeacherAuthUser,
    _irxv285i.RecoveryActivityInclude? carriedFromActivity,
  }) {
    return RecoveryActivityInclude._(
      recoveryPlan: recoveryPlan,
      knowledgeGap: knowledgeGap,
      concept: concept,
      relatedDocument: relatedDocument,
      relatedDocumentChunk: relatedDocumentChunk,
      relatedAssessment: relatedAssessment,
      assignedByTeacherAuthUser: assignedByTeacherAuthUser,
      carriedFromActivity: carriedFromActivity,
    );
  }

  static RecoveryActivityIncludeList includeList({
    _is.WhereExpressionBuilder<RecoveryActivityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryActivityTable>? orderBy,
    _is.OrderByListBuilder<RecoveryActivityTable>? orderByList,
    RecoveryActivityInclude? include,
  }) {
    return RecoveryActivityIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecoveryActivity.t),
      orderByList: orderByList?.call(RecoveryActivity.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedRecoveryActivity$recoveryPlan extends _is.UndefinedSentinel
    implements _i8am23na.RecoveryPlan {
  const _UndefinedRecoveryActivity$recoveryPlan();
}

class _UndefinedRecoveryActivity$knowledgeGap extends _is.UndefinedSentinel
    implements _iaxj0p9i.KnowledgeGap {
  const _UndefinedRecoveryActivity$knowledgeGap();
}

class _UndefinedRecoveryActivity$concept extends _is.UndefinedSentinel
    implements _iirfap5y.Concept {
  const _UndefinedRecoveryActivity$concept();
}

class _UndefinedRecoveryActivity$relatedDocument extends _is.UndefinedSentinel
    implements _i9xh86za.CourseDocument {
  const _UndefinedRecoveryActivity$relatedDocument();
}

class _UndefinedRecoveryActivity$relatedDocumentChunk
    extends _is.UndefinedSentinel
    implements _iomkjcbc.DocumentChunk {
  const _UndefinedRecoveryActivity$relatedDocumentChunk();
}

class _UndefinedRecoveryActivity$relatedAssessment extends _is.UndefinedSentinel
    implements _i746uw25.Assessment {
  const _UndefinedRecoveryActivity$relatedAssessment();
}

class _UndefinedRecoveryActivity$assignedByTeacherAuthUser
    extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedRecoveryActivity$assignedByTeacherAuthUser();
}

class _UndefinedRecoveryActivity$carriedFromActivity
    extends _is.UndefinedSentinel
    implements _irxv285i.RecoveryActivity {
  const _UndefinedRecoveryActivity$carriedFromActivity();
}

class _RecoveryActivityImpl extends RecoveryActivity {
  _RecoveryActivityImpl({
    _is.UuidValue? id,
    required _is.UuidValue recoveryPlanId,
    _i8am23na.RecoveryPlan? recoveryPlan,
    _is.UuidValue? knowledgeGapId,
    _iaxj0p9i.KnowledgeGap? knowledgeGap,
    required _is.UuidValue conceptId,
    _iirfap5y.Concept? concept,
    required _izo3pbwb.RecoveryActivityType activityType,
    required String title,
    required String description,
    required String instructions,
    required String rationale,
    required int activityOrder,
    required int estimatedMinutes,
    required _ihapmond.RecommendationPriority priority,
    _irv1ez14.RecoveryActivityStatus? status,
    _is.UuidValue? relatedDocumentId,
    _i9xh86za.CourseDocument? relatedDocument,
    _is.UuidValue? relatedDocumentChunkId,
    _iomkjcbc.DocumentChunk? relatedDocumentChunk,
    _is.UuidValue? relatedAssessmentId,
    _i746uw25.Assessment? relatedAssessment,
    int? pageReference,
    bool? aiGeneratedGuidance,
    bool? isPinned,
    bool? isTeacherAssigned,
    _is.UuidValue? assignedByTeacherAuthUserId,
    _iacs.AuthUser? assignedByTeacherAuthUser,
    _is.UuidValue? carriedFromActivityId,
    _irxv285i.RecoveryActivity? carriedFromActivity,
    String? teacherNote,
    DateTime? teacherNoteUpdatedAt,
    String? preservationKey,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? completedAt,
  }) : super._(
         id: id,
         recoveryPlanId: recoveryPlanId,
         recoveryPlan: recoveryPlan,
         knowledgeGapId: knowledgeGapId,
         knowledgeGap: knowledgeGap,
         conceptId: conceptId,
         concept: concept,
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
         relatedDocument: relatedDocument,
         relatedDocumentChunkId: relatedDocumentChunkId,
         relatedDocumentChunk: relatedDocumentChunk,
         relatedAssessmentId: relatedAssessmentId,
         relatedAssessment: relatedAssessment,
         pageReference: pageReference,
         aiGeneratedGuidance: aiGeneratedGuidance,
         isPinned: isPinned,
         isTeacherAssigned: isTeacherAssigned,
         assignedByTeacherAuthUserId: assignedByTeacherAuthUserId,
         assignedByTeacherAuthUser: assignedByTeacherAuthUser,
         carriedFromActivityId: carriedFromActivityId,
         carriedFromActivity: carriedFromActivity,
         teacherNote: teacherNote,
         teacherNoteUpdatedAt: teacherNoteUpdatedAt,
         preservationKey: preservationKey,
         createdAt: createdAt,
         updatedAt: updatedAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [RecoveryActivity]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RecoveryActivity copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? recoveryPlanId,
    _i8am23na.RecoveryPlan? recoveryPlan =
        const _UndefinedRecoveryActivity$recoveryPlan(),
    _is.UuidValue? knowledgeGapId = const _is.$UndefinedUuidValue(),
    _iaxj0p9i.KnowledgeGap? knowledgeGap =
        const _UndefinedRecoveryActivity$knowledgeGap(),
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept = const _UndefinedRecoveryActivity$concept(),
    _izo3pbwb.RecoveryActivityType? activityType,
    String? title,
    String? description,
    String? instructions,
    String? rationale,
    int? activityOrder,
    int? estimatedMinutes,
    _ihapmond.RecommendationPriority? priority,
    _irv1ez14.RecoveryActivityStatus? status,
    _is.UuidValue? relatedDocumentId = const _is.$UndefinedUuidValue(),
    _i9xh86za.CourseDocument? relatedDocument =
        const _UndefinedRecoveryActivity$relatedDocument(),
    _is.UuidValue? relatedDocumentChunkId = const _is.$UndefinedUuidValue(),
    _iomkjcbc.DocumentChunk? relatedDocumentChunk =
        const _UndefinedRecoveryActivity$relatedDocumentChunk(),
    _is.UuidValue? relatedAssessmentId = const _is.$UndefinedUuidValue(),
    _i746uw25.Assessment? relatedAssessment =
        const _UndefinedRecoveryActivity$relatedAssessment(),
    Object? pageReference = _Undefined,
    bool? aiGeneratedGuidance,
    bool? isPinned,
    bool? isTeacherAssigned,
    _is.UuidValue? assignedByTeacherAuthUserId =
        const _is.$UndefinedUuidValue(),
    _iacs.AuthUser? assignedByTeacherAuthUser =
        const _UndefinedRecoveryActivity$assignedByTeacherAuthUser(),
    _is.UuidValue? carriedFromActivityId = const _is.$UndefinedUuidValue(),
    _irxv285i.RecoveryActivity? carriedFromActivity =
        const _UndefinedRecoveryActivity$carriedFromActivity(),
    Object? teacherNote = _Undefined,
    DateTime? teacherNoteUpdatedAt = const _is.$UndefinedDateTime(),
    Object? preservationKey = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? completedAt = const _is.$UndefinedDateTime(),
  }) {
    return RecoveryActivity(
      id: id is _is.UndefinedSentinel ? this.id : id,
      recoveryPlanId: recoveryPlanId ?? this.recoveryPlanId,
      recoveryPlan: recoveryPlan is _is.UndefinedSentinel
          ? this.recoveryPlan?.copyWith()
          : recoveryPlan,
      knowledgeGapId: knowledgeGapId is _is.UndefinedSentinel
          ? this.knowledgeGapId
          : knowledgeGapId,
      knowledgeGap: knowledgeGap is _is.UndefinedSentinel
          ? this.knowledgeGap?.copyWith()
          : knowledgeGap,
      conceptId: conceptId ?? this.conceptId,
      concept: concept is _is.UndefinedSentinel
          ? this.concept?.copyWith()
          : concept,
      activityType: activityType ?? this.activityType,
      title: title ?? this.title,
      description: description ?? this.description,
      instructions: instructions ?? this.instructions,
      rationale: rationale ?? this.rationale,
      activityOrder: activityOrder ?? this.activityOrder,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      relatedDocumentId: relatedDocumentId is _is.UndefinedSentinel
          ? this.relatedDocumentId
          : relatedDocumentId,
      relatedDocument: relatedDocument is _is.UndefinedSentinel
          ? this.relatedDocument?.copyWith()
          : relatedDocument,
      relatedDocumentChunkId: relatedDocumentChunkId is _is.UndefinedSentinel
          ? this.relatedDocumentChunkId
          : relatedDocumentChunkId,
      relatedDocumentChunk: relatedDocumentChunk is _is.UndefinedSentinel
          ? this.relatedDocumentChunk?.copyWith()
          : relatedDocumentChunk,
      relatedAssessmentId: relatedAssessmentId is _is.UndefinedSentinel
          ? this.relatedAssessmentId
          : relatedAssessmentId,
      relatedAssessment: relatedAssessment is _is.UndefinedSentinel
          ? this.relatedAssessment?.copyWith()
          : relatedAssessment,
      pageReference: pageReference is int? ? pageReference : this.pageReference,
      aiGeneratedGuidance: aiGeneratedGuidance ?? this.aiGeneratedGuidance,
      isPinned: isPinned ?? this.isPinned,
      isTeacherAssigned: isTeacherAssigned ?? this.isTeacherAssigned,
      assignedByTeacherAuthUserId:
          assignedByTeacherAuthUserId is _is.UndefinedSentinel
          ? this.assignedByTeacherAuthUserId
          : assignedByTeacherAuthUserId,
      assignedByTeacherAuthUser:
          assignedByTeacherAuthUser is _is.UndefinedSentinel
          ? this.assignedByTeacherAuthUser?.copyWith()
          : assignedByTeacherAuthUser,
      carriedFromActivityId: carriedFromActivityId is _is.UndefinedSentinel
          ? this.carriedFromActivityId
          : carriedFromActivityId,
      carriedFromActivity: carriedFromActivity is _is.UndefinedSentinel
          ? this.carriedFromActivity?.copyWith()
          : carriedFromActivity,
      teacherNote: teacherNote is String? ? teacherNote : this.teacherNote,
      teacherNoteUpdatedAt: teacherNoteUpdatedAt is _is.UndefinedSentinel
          ? this.teacherNoteUpdatedAt
          : teacherNoteUpdatedAt,
      preservationKey: preservationKey is String?
          ? preservationKey
          : this.preservationKey,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      completedAt: completedAt is _is.UndefinedSentinel
          ? this.completedAt
          : completedAt,
    );
  }
}

class RecoveryActivityUpdateTable
    extends _is.UpdateTable<RecoveryActivityTable> {
  RecoveryActivityUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> recoveryPlanId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.recoveryPlanId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> knowledgeGapId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.knowledgeGapId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> conceptId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.conceptId,
    value,
  );

  _is.ColumnValue<
    _izo3pbwb.RecoveryActivityType,
    _izo3pbwb.RecoveryActivityType
  >
  activityType(_izo3pbwb.RecoveryActivityType value) => _is.ColumnValue(
    table.activityType,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> instructions(String value) => _is.ColumnValue(
    table.instructions,
    value,
  );

  _is.ColumnValue<String, String> rationale(String value) => _is.ColumnValue(
    table.rationale,
    value,
  );

  _is.ColumnValue<int, int> activityOrder(int value) => _is.ColumnValue(
    table.activityOrder,
    value,
  );

  _is.ColumnValue<int, int> estimatedMinutes(int value) => _is.ColumnValue(
    table.estimatedMinutes,
    value,
  );

  _is.ColumnValue<
    _ihapmond.RecommendationPriority,
    _ihapmond.RecommendationPriority
  >
  priority(_ihapmond.RecommendationPriority value) => _is.ColumnValue(
    table.priority,
    value,
  );

  _is.ColumnValue<
    _irv1ez14.RecoveryActivityStatus,
    _irv1ez14.RecoveryActivityStatus
  >
  status(_irv1ez14.RecoveryActivityStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> relatedDocumentId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.relatedDocumentId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> relatedDocumentChunkId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.relatedDocumentChunkId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> relatedAssessmentId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.relatedAssessmentId,
    value,
  );

  _is.ColumnValue<int, int> pageReference(int? value) => _is.ColumnValue(
    table.pageReference,
    value,
  );

  _is.ColumnValue<bool, bool> aiGeneratedGuidance(bool value) =>
      _is.ColumnValue(
        table.aiGeneratedGuidance,
        value,
      );

  _is.ColumnValue<bool, bool> isPinned(bool value) => _is.ColumnValue(
    table.isPinned,
    value,
  );

  _is.ColumnValue<bool, bool> isTeacherAssigned(bool value) => _is.ColumnValue(
    table.isTeacherAssigned,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> assignedByTeacherAuthUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.assignedByTeacherAuthUserId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> carriedFromActivityId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.carriedFromActivityId,
    value,
  );

  _is.ColumnValue<String, String> teacherNote(String? value) => _is.ColumnValue(
    table.teacherNote,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> teacherNoteUpdatedAt(DateTime? value) =>
      _is.ColumnValue(
        table.teacherNoteUpdatedAt,
        value,
      );

  _is.ColumnValue<String, String> preservationKey(String? value) =>
      _is.ColumnValue(
        table.preservationKey,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _is.ColumnValue(
        table.completedAt,
        value,
      );
}

class RecoveryActivityTable extends _is.Table<_is.UuidValue?> {
  RecoveryActivityTable({super.tableRelation})
    : super(tableName: 'recovery_activity') {
    updateTable = RecoveryActivityUpdateTable(this);
    recoveryPlanId = _is.ColumnUuid(
      'recoveryPlanId',
      this,
    );
    knowledgeGapId = _is.ColumnUuid(
      'knowledgeGapId',
      this,
    );
    conceptId = _is.ColumnUuid(
      'conceptId',
      this,
    );
    activityType = _is.ColumnEnum(
      'activityType',
      this,
      _is.EnumSerialization.byName,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    instructions = _is.ColumnString(
      'instructions',
      this,
    );
    rationale = _is.ColumnString(
      'rationale',
      this,
    );
    activityOrder = _is.ColumnInt(
      'activityOrder',
      this,
    );
    estimatedMinutes = _is.ColumnInt(
      'estimatedMinutes',
      this,
    );
    priority = _is.ColumnEnum(
      'priority',
      this,
      _is.EnumSerialization.byName,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    relatedDocumentId = _is.ColumnUuid(
      'relatedDocumentId',
      this,
    );
    relatedDocumentChunkId = _is.ColumnUuid(
      'relatedDocumentChunkId',
      this,
    );
    relatedAssessmentId = _is.ColumnUuid(
      'relatedAssessmentId',
      this,
    );
    pageReference = _is.ColumnInt(
      'pageReference',
      this,
    );
    aiGeneratedGuidance = _is.ColumnBool(
      'aiGeneratedGuidance',
      this,
      hasDefault: true,
    );
    isPinned = _is.ColumnBool(
      'isPinned',
      this,
      hasDefault: true,
    );
    isTeacherAssigned = _is.ColumnBool(
      'isTeacherAssigned',
      this,
      hasDefault: true,
    );
    assignedByTeacherAuthUserId = _is.ColumnUuid(
      'assignedByTeacherAuthUserId',
      this,
    );
    carriedFromActivityId = _is.ColumnUuid(
      'carriedFromActivityId',
      this,
    );
    teacherNote = _is.ColumnString(
      'teacherNote',
      this,
    );
    teacherNoteUpdatedAt = _is.ColumnDateTime(
      'teacherNoteUpdatedAt',
      this,
    );
    preservationKey = _is.ColumnString(
      'preservationKey',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
      this,
    );
  }

  late final RecoveryActivityUpdateTable updateTable;

  late final _is.ColumnUuid recoveryPlanId;

  _i8am23na.RecoveryPlanTable? _recoveryPlan;

  late final _is.ColumnUuid knowledgeGapId;

  _iaxj0p9i.KnowledgeGapTable? _knowledgeGap;

  late final _is.ColumnUuid conceptId;

  _iirfap5y.ConceptTable? _concept;

  late final _is.ColumnEnum<_izo3pbwb.RecoveryActivityType> activityType;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString instructions;

  late final _is.ColumnString rationale;

  late final _is.ColumnInt activityOrder;

  late final _is.ColumnInt estimatedMinutes;

  late final _is.ColumnEnum<_ihapmond.RecommendationPriority> priority;

  late final _is.ColumnEnum<_irv1ez14.RecoveryActivityStatus> status;

  late final _is.ColumnUuid relatedDocumentId;

  _i9xh86za.CourseDocumentTable? _relatedDocument;

  late final _is.ColumnUuid relatedDocumentChunkId;

  _iomkjcbc.DocumentChunkTable? _relatedDocumentChunk;

  late final _is.ColumnUuid relatedAssessmentId;

  _i746uw25.AssessmentTable? _relatedAssessment;

  late final _is.ColumnInt pageReference;

  late final _is.ColumnBool aiGeneratedGuidance;

  late final _is.ColumnBool isPinned;

  late final _is.ColumnBool isTeacherAssigned;

  late final _is.ColumnUuid assignedByTeacherAuthUserId;

  _iacs.AuthUserTable? _assignedByTeacherAuthUser;

  late final _is.ColumnUuid carriedFromActivityId;

  _irxv285i.RecoveryActivityTable? _carriedFromActivity;

  late final _is.ColumnString teacherNote;

  late final _is.ColumnDateTime teacherNoteUpdatedAt;

  late final _is.ColumnString preservationKey;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  late final _is.ColumnDateTime completedAt;

  _i8am23na.RecoveryPlanTable get recoveryPlan {
    if (_recoveryPlan != null) return _recoveryPlan!;
    _recoveryPlan = _is.createRelationTable(
      relationFieldName: 'recoveryPlan',
      field: RecoveryActivity.t.recoveryPlanId,
      foreignField: _i8am23na.RecoveryPlan.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i8am23na.RecoveryPlanTable(tableRelation: foreignTableRelation),
    );
    return _recoveryPlan!;
  }

  _iaxj0p9i.KnowledgeGapTable get knowledgeGap {
    if (_knowledgeGap != null) return _knowledgeGap!;
    _knowledgeGap = _is.createRelationTable(
      relationFieldName: 'knowledgeGap',
      field: RecoveryActivity.t.knowledgeGapId,
      foreignField: _iaxj0p9i.KnowledgeGap.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iaxj0p9i.KnowledgeGapTable(tableRelation: foreignTableRelation),
    );
    return _knowledgeGap!;
  }

  _iirfap5y.ConceptTable get concept {
    if (_concept != null) return _concept!;
    _concept = _is.createRelationTable(
      relationFieldName: 'concept',
      field: RecoveryActivity.t.conceptId,
      foreignField: _iirfap5y.Concept.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iirfap5y.ConceptTable(tableRelation: foreignTableRelation),
    );
    return _concept!;
  }

  _i9xh86za.CourseDocumentTable get relatedDocument {
    if (_relatedDocument != null) return _relatedDocument!;
    _relatedDocument = _is.createRelationTable(
      relationFieldName: 'relatedDocument',
      field: RecoveryActivity.t.relatedDocumentId,
      foreignField: _i9xh86za.CourseDocument.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i9xh86za.CourseDocumentTable(tableRelation: foreignTableRelation),
    );
    return _relatedDocument!;
  }

  _iomkjcbc.DocumentChunkTable get relatedDocumentChunk {
    if (_relatedDocumentChunk != null) return _relatedDocumentChunk!;
    _relatedDocumentChunk = _is.createRelationTable(
      relationFieldName: 'relatedDocumentChunk',
      field: RecoveryActivity.t.relatedDocumentChunkId,
      foreignField: _iomkjcbc.DocumentChunk.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iomkjcbc.DocumentChunkTable(tableRelation: foreignTableRelation),
    );
    return _relatedDocumentChunk!;
  }

  _i746uw25.AssessmentTable get relatedAssessment {
    if (_relatedAssessment != null) return _relatedAssessment!;
    _relatedAssessment = _is.createRelationTable(
      relationFieldName: 'relatedAssessment',
      field: RecoveryActivity.t.relatedAssessmentId,
      foreignField: _i746uw25.Assessment.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i746uw25.AssessmentTable(tableRelation: foreignTableRelation),
    );
    return _relatedAssessment!;
  }

  _iacs.AuthUserTable get assignedByTeacherAuthUser {
    if (_assignedByTeacherAuthUser != null) return _assignedByTeacherAuthUser!;
    _assignedByTeacherAuthUser = _is.createRelationTable(
      relationFieldName: 'assignedByTeacherAuthUser',
      field: RecoveryActivity.t.assignedByTeacherAuthUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _assignedByTeacherAuthUser!;
  }

  _irxv285i.RecoveryActivityTable get carriedFromActivity {
    if (_carriedFromActivity != null) return _carriedFromActivity!;
    _carriedFromActivity = _is.createRelationTable(
      relationFieldName: 'carriedFromActivity',
      field: RecoveryActivity.t.carriedFromActivityId,
      foreignField: _irxv285i.RecoveryActivity.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _irxv285i.RecoveryActivityTable(tableRelation: foreignTableRelation),
    );
    return _carriedFromActivity!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    recoveryPlanId,
    knowledgeGapId,
    conceptId,
    activityType,
    title,
    description,
    instructions,
    rationale,
    activityOrder,
    estimatedMinutes,
    priority,
    status,
    relatedDocumentId,
    relatedDocumentChunkId,
    relatedAssessmentId,
    pageReference,
    aiGeneratedGuidance,
    isPinned,
    isTeacherAssigned,
    assignedByTeacherAuthUserId,
    carriedFromActivityId,
    teacherNote,
    teacherNoteUpdatedAt,
    preservationKey,
    createdAt,
    updatedAt,
    completedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'recoveryPlan') {
      return recoveryPlan;
    }
    if (relationField == 'knowledgeGap') {
      return knowledgeGap;
    }
    if (relationField == 'concept') {
      return concept;
    }
    if (relationField == 'relatedDocument') {
      return relatedDocument;
    }
    if (relationField == 'relatedDocumentChunk') {
      return relatedDocumentChunk;
    }
    if (relationField == 'relatedAssessment') {
      return relatedAssessment;
    }
    if (relationField == 'assignedByTeacherAuthUser') {
      return assignedByTeacherAuthUser;
    }
    if (relationField == 'carriedFromActivity') {
      return carriedFromActivity;
    }
    return null;
  }
}

class RecoveryActivityInclude extends _is.IncludeObject {
  RecoveryActivityInclude._({
    _i8am23na.RecoveryPlanInclude? recoveryPlan,
    _iaxj0p9i.KnowledgeGapInclude? knowledgeGap,
    _iirfap5y.ConceptInclude? concept,
    _i9xh86za.CourseDocumentInclude? relatedDocument,
    _iomkjcbc.DocumentChunkInclude? relatedDocumentChunk,
    _i746uw25.AssessmentInclude? relatedAssessment,
    _iacs.AuthUserInclude? assignedByTeacherAuthUser,
    _irxv285i.RecoveryActivityInclude? carriedFromActivity,
  }) {
    _recoveryPlan = recoveryPlan;
    _knowledgeGap = knowledgeGap;
    _concept = concept;
    _relatedDocument = relatedDocument;
    _relatedDocumentChunk = relatedDocumentChunk;
    _relatedAssessment = relatedAssessment;
    _assignedByTeacherAuthUser = assignedByTeacherAuthUser;
    _carriedFromActivity = carriedFromActivity;
  }

  _i8am23na.RecoveryPlanInclude? _recoveryPlan;

  _iaxj0p9i.KnowledgeGapInclude? _knowledgeGap;

  _iirfap5y.ConceptInclude? _concept;

  _i9xh86za.CourseDocumentInclude? _relatedDocument;

  _iomkjcbc.DocumentChunkInclude? _relatedDocumentChunk;

  _i746uw25.AssessmentInclude? _relatedAssessment;

  _iacs.AuthUserInclude? _assignedByTeacherAuthUser;

  _irxv285i.RecoveryActivityInclude? _carriedFromActivity;

  @override
  Map<String, _is.Include?> get includes => {
    'recoveryPlan': _recoveryPlan,
    'knowledgeGap': _knowledgeGap,
    'concept': _concept,
    'relatedDocument': _relatedDocument,
    'relatedDocumentChunk': _relatedDocumentChunk,
    'relatedAssessment': _relatedAssessment,
    'assignedByTeacherAuthUser': _assignedByTeacherAuthUser,
    'carriedFromActivity': _carriedFromActivity,
  };

  @override
  _is.Table<_is.UuidValue?> get table => RecoveryActivity.t;
}

class RecoveryActivityIncludeList extends _is.IncludeList {
  RecoveryActivityIncludeList._({
    _is.WhereExpressionBuilder<RecoveryActivityTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RecoveryActivity.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => RecoveryActivity.t;
}

class RecoveryActivityRepository {
  const RecoveryActivityRepository._();

  final attachRow = const RecoveryActivityAttachRowRepository._();

  final detachRow = const RecoveryActivityDetachRowRepository._();

  /// Returns a list of [RecoveryActivity]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<RecoveryActivity>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryActivityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryActivityTable>? orderBy,
    _is.OrderByListBuilder<RecoveryActivityTable>? orderByList,
    _is.Transaction? transaction,
    RecoveryActivityInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RecoveryActivity>(
      where: where?.call(RecoveryActivity.t),
      orderBy: orderBy?.call(RecoveryActivity.t),
      orderByList: orderByList?.call(RecoveryActivity.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RecoveryActivity]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `RecoveryActivity.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<RecoveryActivity>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryActivityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryActivityTable>? orderBy,
    _is.OrderByListBuilder<RecoveryActivityTable>? orderByList,
    RecoveryActivityInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RecoveryActivity>(
      where: where?.call(RecoveryActivity.t),
      orderBy: orderBy?.call(RecoveryActivity.t),
      orderByList: orderByList?.call(RecoveryActivity.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RecoveryActivity] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<RecoveryActivity?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryActivityTable>? where,
    int? offset,
    _is.OrderByBuilder<RecoveryActivityTable>? orderBy,
    _is.OrderByListBuilder<RecoveryActivityTable>? orderByList,
    _is.Transaction? transaction,
    RecoveryActivityInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RecoveryActivity>(
      where: where?.call(RecoveryActivity.t),
      orderBy: orderBy?.call(RecoveryActivity.t),
      orderByList: orderByList?.call(RecoveryActivity.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RecoveryActivity] by its [id] or null if no such row exists.
  Future<RecoveryActivity?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    RecoveryActivityInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RecoveryActivity>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RecoveryActivity]s in the list and returns the inserted rows.
  ///
  /// The returned [RecoveryActivity]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryActivity>> insert(
    _is.DatabaseSession session,
    List<RecoveryActivity> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RecoveryActivity>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RecoveryActivity] and returns the inserted row.
  ///
  /// The returned [RecoveryActivity] will have its `id` field set.
  Future<RecoveryActivity> insertRow(
    _is.DatabaseSession session,
    RecoveryActivity row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RecoveryActivity>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RecoveryActivity]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [RecoveryActivity]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryActivity>> upsert(
    _is.DatabaseSession session,
    List<RecoveryActivity> rows, {
    required _is.ColumnSelections<RecoveryActivityTable> conflictColumns,
    _is.ColumnSelections<RecoveryActivityTable>? updateColumns,
    _is.WhereExpressionBuilder<RecoveryActivityTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RecoveryActivity>(
      rows,
      conflictColumns: conflictColumns(RecoveryActivity.t),
      updateColumns: updateColumns?.call(RecoveryActivity.t),
      updateWhere: updateWhere?.call(RecoveryActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RecoveryActivity] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [RecoveryActivity] will have its `id` field set.
  Future<RecoveryActivity?> upsertRow(
    _is.DatabaseSession session,
    RecoveryActivity row, {
    required _is.ColumnSelections<RecoveryActivityTable> conflictColumns,
    _is.ColumnSelections<RecoveryActivityTable>? updateColumns,
    _is.WhereExpressionBuilder<RecoveryActivityTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RecoveryActivity>(
      row,
      conflictColumns: conflictColumns(RecoveryActivity.t),
      updateColumns: updateColumns?.call(RecoveryActivity.t),
      updateWhere: updateWhere?.call(RecoveryActivity.t),
      transaction: transaction,
    );
  }

  /// Updates all [RecoveryActivity]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryActivity>> update(
    _is.DatabaseSession session,
    List<RecoveryActivity> rows, {
    _is.ColumnSelections<RecoveryActivityTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RecoveryActivity>(
      rows,
      columns: columns?.call(RecoveryActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RecoveryActivity]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RecoveryActivity> updateRow(
    _is.DatabaseSession session,
    RecoveryActivity row, {
    _is.ColumnSelections<RecoveryActivityTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RecoveryActivity>(
      row,
      columns: columns?.call(RecoveryActivity.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RecoveryActivity] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RecoveryActivity?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<RecoveryActivityUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RecoveryActivity>(
      id,
      columnValues: columnValues(RecoveryActivity.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RecoveryActivity]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryActivity>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RecoveryActivityUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RecoveryActivityTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryActivityTable>? orderBy,
    _is.OrderByListBuilder<RecoveryActivityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RecoveryActivity>(
      columnValues: columnValues(RecoveryActivity.t.updateTable),
      where: where(RecoveryActivity.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecoveryActivity.t),
      orderByList: orderByList?.call(RecoveryActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RecoveryActivity]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryActivity>> delete(
    _is.DatabaseSession session,
    List<RecoveryActivity> rows, {
    _is.OrderByBuilder<RecoveryActivityTable>? orderBy,
    _is.OrderByListBuilder<RecoveryActivityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RecoveryActivity>(
      rows,
      orderBy: orderBy?.call(RecoveryActivity.t),
      orderByList: orderByList?.call(RecoveryActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RecoveryActivity].
  Future<RecoveryActivity> deleteRow(
    _is.DatabaseSession session,
    RecoveryActivity row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RecoveryActivity>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryActivity>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecoveryActivityTable> where,
    _is.OrderByBuilder<RecoveryActivityTable>? orderBy,
    _is.OrderByListBuilder<RecoveryActivityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RecoveryActivity>(
      where: where(RecoveryActivity.t),
      orderBy: orderBy?.call(RecoveryActivity.t),
      orderByList: orderByList?.call(RecoveryActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryActivityTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RecoveryActivity>(
      where: where?.call(RecoveryActivity.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RecoveryActivity] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecoveryActivityTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RecoveryActivity>(
      where: where(RecoveryActivity.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class RecoveryActivityAttachRowRepository {
  const RecoveryActivityAttachRowRepository._();

  /// Creates a relation between the given [RecoveryActivity] and [RecoveryPlan]
  /// by setting the [RecoveryActivity]'s foreign key `recoveryPlanId` to refer to the [RecoveryPlan].
  Future<void> recoveryPlan(
    _is.DatabaseSession session,
    RecoveryActivity recoveryActivity,
    _i8am23na.RecoveryPlan recoveryPlan, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivity.id == null) {
      throw ArgumentError.notNull('recoveryActivity.id');
    }
    if (recoveryPlan.id == null) {
      throw ArgumentError.notNull('recoveryPlan.id');
    }

    var $recoveryActivity = recoveryActivity.copyWith(
      recoveryPlanId: recoveryPlan.id,
    );
    await session.db.updateRow<RecoveryActivity>(
      $recoveryActivity,
      columns: [RecoveryActivity.t.recoveryPlanId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RecoveryActivity] and [KnowledgeGap]
  /// by setting the [RecoveryActivity]'s foreign key `knowledgeGapId` to refer to the [KnowledgeGap].
  Future<void> knowledgeGap(
    _is.DatabaseSession session,
    RecoveryActivity recoveryActivity,
    _iaxj0p9i.KnowledgeGap knowledgeGap, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivity.id == null) {
      throw ArgumentError.notNull('recoveryActivity.id');
    }
    if (knowledgeGap.id == null) {
      throw ArgumentError.notNull('knowledgeGap.id');
    }

    var $recoveryActivity = recoveryActivity.copyWith(
      knowledgeGapId: knowledgeGap.id,
    );
    await session.db.updateRow<RecoveryActivity>(
      $recoveryActivity,
      columns: [RecoveryActivity.t.knowledgeGapId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RecoveryActivity] and [Concept]
  /// by setting the [RecoveryActivity]'s foreign key `conceptId` to refer to the [Concept].
  Future<void> concept(
    _is.DatabaseSession session,
    RecoveryActivity recoveryActivity,
    _iirfap5y.Concept concept, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivity.id == null) {
      throw ArgumentError.notNull('recoveryActivity.id');
    }
    if (concept.id == null) {
      throw ArgumentError.notNull('concept.id');
    }

    var $recoveryActivity = recoveryActivity.copyWith(conceptId: concept.id);
    await session.db.updateRow<RecoveryActivity>(
      $recoveryActivity,
      columns: [RecoveryActivity.t.conceptId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RecoveryActivity] and [CourseDocument]
  /// by setting the [RecoveryActivity]'s foreign key `relatedDocumentId` to refer to the [CourseDocument].
  Future<void> relatedDocument(
    _is.DatabaseSession session,
    RecoveryActivity recoveryActivity,
    _i9xh86za.CourseDocument relatedDocument, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivity.id == null) {
      throw ArgumentError.notNull('recoveryActivity.id');
    }
    if (relatedDocument.id == null) {
      throw ArgumentError.notNull('relatedDocument.id');
    }

    var $recoveryActivity = recoveryActivity.copyWith(
      relatedDocumentId: relatedDocument.id,
    );
    await session.db.updateRow<RecoveryActivity>(
      $recoveryActivity,
      columns: [RecoveryActivity.t.relatedDocumentId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RecoveryActivity] and [DocumentChunk]
  /// by setting the [RecoveryActivity]'s foreign key `relatedDocumentChunkId` to refer to the [DocumentChunk].
  Future<void> relatedDocumentChunk(
    _is.DatabaseSession session,
    RecoveryActivity recoveryActivity,
    _iomkjcbc.DocumentChunk relatedDocumentChunk, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivity.id == null) {
      throw ArgumentError.notNull('recoveryActivity.id');
    }
    if (relatedDocumentChunk.id == null) {
      throw ArgumentError.notNull('relatedDocumentChunk.id');
    }

    var $recoveryActivity = recoveryActivity.copyWith(
      relatedDocumentChunkId: relatedDocumentChunk.id,
    );
    await session.db.updateRow<RecoveryActivity>(
      $recoveryActivity,
      columns: [RecoveryActivity.t.relatedDocumentChunkId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RecoveryActivity] and [Assessment]
  /// by setting the [RecoveryActivity]'s foreign key `relatedAssessmentId` to refer to the [Assessment].
  Future<void> relatedAssessment(
    _is.DatabaseSession session,
    RecoveryActivity recoveryActivity,
    _i746uw25.Assessment relatedAssessment, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivity.id == null) {
      throw ArgumentError.notNull('recoveryActivity.id');
    }
    if (relatedAssessment.id == null) {
      throw ArgumentError.notNull('relatedAssessment.id');
    }

    var $recoveryActivity = recoveryActivity.copyWith(
      relatedAssessmentId: relatedAssessment.id,
    );
    await session.db.updateRow<RecoveryActivity>(
      $recoveryActivity,
      columns: [RecoveryActivity.t.relatedAssessmentId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RecoveryActivity] and [AuthUser]
  /// by setting the [RecoveryActivity]'s foreign key `assignedByTeacherAuthUserId` to refer to the [AuthUser].
  Future<void> assignedByTeacherAuthUser(
    _is.DatabaseSession session,
    RecoveryActivity recoveryActivity,
    _iacs.AuthUser assignedByTeacherAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivity.id == null) {
      throw ArgumentError.notNull('recoveryActivity.id');
    }
    if (assignedByTeacherAuthUser.id == null) {
      throw ArgumentError.notNull('assignedByTeacherAuthUser.id');
    }

    var $recoveryActivity = recoveryActivity.copyWith(
      assignedByTeacherAuthUserId: assignedByTeacherAuthUser.id,
    );
    await session.db.updateRow<RecoveryActivity>(
      $recoveryActivity,
      columns: [RecoveryActivity.t.assignedByTeacherAuthUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RecoveryActivity] and [RecoveryActivity]
  /// by setting the [RecoveryActivity]'s foreign key `carriedFromActivityId` to refer to the [RecoveryActivity].
  Future<void> carriedFromActivity(
    _is.DatabaseSession session,
    RecoveryActivity recoveryActivity,
    _irxv285i.RecoveryActivity carriedFromActivity, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivity.id == null) {
      throw ArgumentError.notNull('recoveryActivity.id');
    }
    if (carriedFromActivity.id == null) {
      throw ArgumentError.notNull('carriedFromActivity.id');
    }

    var $recoveryActivity = recoveryActivity.copyWith(
      carriedFromActivityId: carriedFromActivity.id,
    );
    await session.db.updateRow<RecoveryActivity>(
      $recoveryActivity,
      columns: [RecoveryActivity.t.carriedFromActivityId],
      transaction: transaction,
    );
  }
}

class RecoveryActivityDetachRowRepository {
  const RecoveryActivityDetachRowRepository._();

  /// Detaches the relation between this [RecoveryActivity] and the [KnowledgeGap] set in `knowledgeGap`
  /// by setting the [RecoveryActivity]'s foreign key `knowledgeGapId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> knowledgeGap(
    _is.DatabaseSession session,
    RecoveryActivity recoveryActivity, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivity.id == null) {
      throw ArgumentError.notNull('recoveryActivity.id');
    }

    var $recoveryActivity = recoveryActivity.copyWith(knowledgeGapId: null);
    await session.db.updateRow<RecoveryActivity>(
      $recoveryActivity,
      columns: [RecoveryActivity.t.knowledgeGapId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [RecoveryActivity] and the [CourseDocument] set in `relatedDocument`
  /// by setting the [RecoveryActivity]'s foreign key `relatedDocumentId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> relatedDocument(
    _is.DatabaseSession session,
    RecoveryActivity recoveryActivity, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivity.id == null) {
      throw ArgumentError.notNull('recoveryActivity.id');
    }

    var $recoveryActivity = recoveryActivity.copyWith(relatedDocumentId: null);
    await session.db.updateRow<RecoveryActivity>(
      $recoveryActivity,
      columns: [RecoveryActivity.t.relatedDocumentId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [RecoveryActivity] and the [DocumentChunk] set in `relatedDocumentChunk`
  /// by setting the [RecoveryActivity]'s foreign key `relatedDocumentChunkId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> relatedDocumentChunk(
    _is.DatabaseSession session,
    RecoveryActivity recoveryActivity, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivity.id == null) {
      throw ArgumentError.notNull('recoveryActivity.id');
    }

    var $recoveryActivity = recoveryActivity.copyWith(
      relatedDocumentChunkId: null,
    );
    await session.db.updateRow<RecoveryActivity>(
      $recoveryActivity,
      columns: [RecoveryActivity.t.relatedDocumentChunkId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [RecoveryActivity] and the [Assessment] set in `relatedAssessment`
  /// by setting the [RecoveryActivity]'s foreign key `relatedAssessmentId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> relatedAssessment(
    _is.DatabaseSession session,
    RecoveryActivity recoveryActivity, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivity.id == null) {
      throw ArgumentError.notNull('recoveryActivity.id');
    }

    var $recoveryActivity = recoveryActivity.copyWith(
      relatedAssessmentId: null,
    );
    await session.db.updateRow<RecoveryActivity>(
      $recoveryActivity,
      columns: [RecoveryActivity.t.relatedAssessmentId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [RecoveryActivity] and the [AuthUser] set in `assignedByTeacherAuthUser`
  /// by setting the [RecoveryActivity]'s foreign key `assignedByTeacherAuthUserId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> assignedByTeacherAuthUser(
    _is.DatabaseSession session,
    RecoveryActivity recoveryActivity, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivity.id == null) {
      throw ArgumentError.notNull('recoveryActivity.id');
    }

    var $recoveryActivity = recoveryActivity.copyWith(
      assignedByTeacherAuthUserId: null,
    );
    await session.db.updateRow<RecoveryActivity>(
      $recoveryActivity,
      columns: [RecoveryActivity.t.assignedByTeacherAuthUserId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [RecoveryActivity] and the [RecoveryActivity] set in `carriedFromActivity`
  /// by setting the [RecoveryActivity]'s foreign key `carriedFromActivityId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> carriedFromActivity(
    _is.DatabaseSession session,
    RecoveryActivity recoveryActivity, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryActivity.id == null) {
      throw ArgumentError.notNull('recoveryActivity.id');
    }

    var $recoveryActivity = recoveryActivity.copyWith(
      carriedFromActivityId: null,
    );
    await session.db.updateRow<RecoveryActivity>(
      $recoveryActivity,
      columns: [RecoveryActivity.t.carriedFromActivityId],
      transaction: transaction,
    );
  }
}
