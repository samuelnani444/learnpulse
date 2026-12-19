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
import '../../courses/models/course.dart' as _ihz1wd4b;
import '../../recovery/models/recovery_plan_status.dart' as _i0eythf0;

/// Server-only personalized recovery plan derived deterministically from active
/// [KnowledgeGap] records and the verified prerequisite concept DAG.
abstract class RecoveryPlan
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  RecoveryPlan._({
    this.id,
    required this.studentAuthUserId,
    this.studentAuthUser,
    required this.courseId,
    this.course,
    required this.title,
    required this.description,
    _i0eythf0.RecoveryPlanStatus? status,
    required this.diagnosisVersion,
    required this.diagnosisFingerprint,
    required this.planGenerationVersion,
    bool? aiEnriched,
    this.aiModelName,
    this.aiPromptVersion,
    int? totalActivityCount,
    int? completedActivityCount,
    this.teacherNote,
    this.teacherNoteUpdatedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.startedAt,
    this.completedAt,
  }) : status = status ?? _i0eythf0.RecoveryPlanStatus.active,
       aiEnriched = aiEnriched ?? false,
       totalActivityCount = totalActivityCount ?? 0,
       completedActivityCount = completedActivityCount ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory RecoveryPlan({
    _is.UuidValue? id,
    required _is.UuidValue studentAuthUserId,
    _iacs.AuthUser? studentAuthUser,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    required String title,
    required String description,
    _i0eythf0.RecoveryPlanStatus? status,
    required String diagnosisVersion,
    required String diagnosisFingerprint,
    required String planGenerationVersion,
    bool? aiEnriched,
    String? aiModelName,
    String? aiPromptVersion,
    int? totalActivityCount,
    int? completedActivityCount,
    String? teacherNote,
    DateTime? teacherNoteUpdatedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? startedAt,
    DateTime? completedAt,
  }) = _RecoveryPlanImpl;

  factory RecoveryPlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecoveryPlan(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      studentAuthUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['studentAuthUserId'],
      ),
      studentAuthUser: jsonSerialization['studentAuthUser'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['studentAuthUser'],
            ),
      courseId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['courseId'],
      ),
      course: jsonSerialization['course'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ihz1wd4b.Course>(
              jsonSerialization['course'],
            ),
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      status: jsonSerialization['status'] == null
          ? null
          : _i0eythf0.RecoveryPlanStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      diagnosisVersion: jsonSerialization['diagnosisVersion'] as String,
      diagnosisFingerprint: jsonSerialization['diagnosisFingerprint'] as String,
      planGenerationVersion:
          jsonSerialization['planGenerationVersion'] as String,
      aiEnriched: jsonSerialization['aiEnriched'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['aiEnriched']),
      aiModelName: jsonSerialization['aiModelName'] as String?,
      aiPromptVersion: jsonSerialization['aiPromptVersion'] as String?,
      totalActivityCount: jsonSerialization['totalActivityCount'] as int?,
      completedActivityCount:
          jsonSerialization['completedActivityCount'] as int?,
      teacherNote: jsonSerialization['teacherNote'] as String?,
      teacherNoteUpdatedAt: jsonSerialization['teacherNoteUpdatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['teacherNoteUpdatedAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  static final t = RecoveryPlanTable();

  static const db = RecoveryPlanRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue studentAuthUserId;

  _iacs.AuthUser? studentAuthUser;

  _is.UuidValue courseId;

  _ihz1wd4b.Course? course;

  String title;

  String description;

  _i0eythf0.RecoveryPlanStatus status;

  String diagnosisVersion;

  String diagnosisFingerprint;

  String planGenerationVersion;

  bool aiEnriched;

  String? aiModelName;

  String? aiPromptVersion;

  int totalActivityCount;

  int completedActivityCount;

  String? teacherNote;

  DateTime? teacherNoteUpdatedAt;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? startedAt;

  DateTime? completedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [RecoveryPlan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RecoveryPlan copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? studentAuthUserId,
    _iacs.AuthUser? studentAuthUser =
        const _UndefinedRecoveryPlan$studentAuthUser(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedRecoveryPlan$course(),
    String? title,
    String? description,
    _i0eythf0.RecoveryPlanStatus? status,
    String? diagnosisVersion,
    String? diagnosisFingerprint,
    String? planGenerationVersion,
    bool? aiEnriched,
    String? aiModelName,
    String? aiPromptVersion,
    int? totalActivityCount,
    int? completedActivityCount,
    String? teacherNote,
    DateTime? teacherNoteUpdatedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? startedAt = const _is.$UndefinedDateTime(),
    DateTime? completedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecoveryPlan',
      if (id != null) 'id': id?.toJson(),
      'studentAuthUserId': studentAuthUserId.toJson(),
      if (studentAuthUser != null) 'studentAuthUser': studentAuthUser?.toJson(),
      'courseId': courseId.toJson(),
      if (course != null) 'course': course?.toJson(),
      'title': title,
      'description': description,
      'status': status.toJson(),
      'diagnosisVersion': diagnosisVersion,
      'diagnosisFingerprint': diagnosisFingerprint,
      'planGenerationVersion': planGenerationVersion,
      'aiEnriched': aiEnriched,
      if (aiModelName != null) 'aiModelName': aiModelName,
      if (aiPromptVersion != null) 'aiPromptVersion': aiPromptVersion,
      'totalActivityCount': totalActivityCount,
      'completedActivityCount': completedActivityCount,
      if (teacherNote != null) 'teacherNote': teacherNote,
      if (teacherNoteUpdatedAt != null)
        'teacherNoteUpdatedAt': teacherNoteUpdatedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static RecoveryPlanInclude include({
    _iacs.AuthUserInclude? studentAuthUser,
    _ihz1wd4b.CourseInclude? course,
  }) {
    return RecoveryPlanInclude._(
      studentAuthUser: studentAuthUser,
      course: course,
    );
  }

  static RecoveryPlanIncludeList includeList({
    _is.WhereExpressionBuilder<RecoveryPlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryPlanTable>? orderBy,
    _is.OrderByListBuilder<RecoveryPlanTable>? orderByList,
    RecoveryPlanInclude? include,
  }) {
    return RecoveryPlanIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecoveryPlan.t),
      orderByList: orderByList?.call(RecoveryPlan.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedRecoveryPlan$studentAuthUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedRecoveryPlan$studentAuthUser();
}

class _UndefinedRecoveryPlan$course extends _is.UndefinedSentinel
    implements _ihz1wd4b.Course {
  const _UndefinedRecoveryPlan$course();
}

class _RecoveryPlanImpl extends RecoveryPlan {
  _RecoveryPlanImpl({
    _is.UuidValue? id,
    required _is.UuidValue studentAuthUserId,
    _iacs.AuthUser? studentAuthUser,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    required String title,
    required String description,
    _i0eythf0.RecoveryPlanStatus? status,
    required String diagnosisVersion,
    required String diagnosisFingerprint,
    required String planGenerationVersion,
    bool? aiEnriched,
    String? aiModelName,
    String? aiPromptVersion,
    int? totalActivityCount,
    int? completedActivityCount,
    String? teacherNote,
    DateTime? teacherNoteUpdatedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? startedAt,
    DateTime? completedAt,
  }) : super._(
         id: id,
         studentAuthUserId: studentAuthUserId,
         studentAuthUser: studentAuthUser,
         courseId: courseId,
         course: course,
         title: title,
         description: description,
         status: status,
         diagnosisVersion: diagnosisVersion,
         diagnosisFingerprint: diagnosisFingerprint,
         planGenerationVersion: planGenerationVersion,
         aiEnriched: aiEnriched,
         aiModelName: aiModelName,
         aiPromptVersion: aiPromptVersion,
         totalActivityCount: totalActivityCount,
         completedActivityCount: completedActivityCount,
         teacherNote: teacherNote,
         teacherNoteUpdatedAt: teacherNoteUpdatedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
         startedAt: startedAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [RecoveryPlan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RecoveryPlan copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? studentAuthUserId,
    _iacs.AuthUser? studentAuthUser =
        const _UndefinedRecoveryPlan$studentAuthUser(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedRecoveryPlan$course(),
    String? title,
    String? description,
    _i0eythf0.RecoveryPlanStatus? status,
    String? diagnosisVersion,
    String? diagnosisFingerprint,
    String? planGenerationVersion,
    bool? aiEnriched,
    Object? aiModelName = _Undefined,
    Object? aiPromptVersion = _Undefined,
    int? totalActivityCount,
    int? completedActivityCount,
    Object? teacherNote = _Undefined,
    DateTime? teacherNoteUpdatedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? startedAt = const _is.$UndefinedDateTime(),
    DateTime? completedAt = const _is.$UndefinedDateTime(),
  }) {
    return RecoveryPlan(
      id: id is _is.UndefinedSentinel ? this.id : id,
      studentAuthUserId: studentAuthUserId ?? this.studentAuthUserId,
      studentAuthUser: studentAuthUser is _is.UndefinedSentinel
          ? this.studentAuthUser?.copyWith()
          : studentAuthUser,
      courseId: courseId ?? this.courseId,
      course: course is _is.UndefinedSentinel
          ? this.course?.copyWith()
          : course,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      diagnosisVersion: diagnosisVersion ?? this.diagnosisVersion,
      diagnosisFingerprint: diagnosisFingerprint ?? this.diagnosisFingerprint,
      planGenerationVersion:
          planGenerationVersion ?? this.planGenerationVersion,
      aiEnriched: aiEnriched ?? this.aiEnriched,
      aiModelName: aiModelName is String? ? aiModelName : this.aiModelName,
      aiPromptVersion: aiPromptVersion is String?
          ? aiPromptVersion
          : this.aiPromptVersion,
      totalActivityCount: totalActivityCount ?? this.totalActivityCount,
      completedActivityCount:
          completedActivityCount ?? this.completedActivityCount,
      teacherNote: teacherNote is String? ? teacherNote : this.teacherNote,
      teacherNoteUpdatedAt: teacherNoteUpdatedAt is _is.UndefinedSentinel
          ? this.teacherNoteUpdatedAt
          : teacherNoteUpdatedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      startedAt: startedAt is _is.UndefinedSentinel
          ? this.startedAt
          : startedAt,
      completedAt: completedAt is _is.UndefinedSentinel
          ? this.completedAt
          : completedAt,
    );
  }
}

class RecoveryPlanUpdateTable extends _is.UpdateTable<RecoveryPlanTable> {
  RecoveryPlanUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> studentAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.studentAuthUserId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> courseId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.courseId,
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

  _is.ColumnValue<_i0eythf0.RecoveryPlanStatus, _i0eythf0.RecoveryPlanStatus>
  status(_i0eythf0.RecoveryPlanStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> diagnosisVersion(String value) =>
      _is.ColumnValue(
        table.diagnosisVersion,
        value,
      );

  _is.ColumnValue<String, String> diagnosisFingerprint(String value) =>
      _is.ColumnValue(
        table.diagnosisFingerprint,
        value,
      );

  _is.ColumnValue<String, String> planGenerationVersion(String value) =>
      _is.ColumnValue(
        table.planGenerationVersion,
        value,
      );

  _is.ColumnValue<bool, bool> aiEnriched(bool value) => _is.ColumnValue(
    table.aiEnriched,
    value,
  );

  _is.ColumnValue<String, String> aiModelName(String? value) => _is.ColumnValue(
    table.aiModelName,
    value,
  );

  _is.ColumnValue<String, String> aiPromptVersion(String? value) =>
      _is.ColumnValue(
        table.aiPromptVersion,
        value,
      );

  _is.ColumnValue<int, int> totalActivityCount(int value) => _is.ColumnValue(
    table.totalActivityCount,
    value,
  );

  _is.ColumnValue<int, int> completedActivityCount(int value) =>
      _is.ColumnValue(
        table.completedActivityCount,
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

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime? value) =>
      _is.ColumnValue(
        table.startedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _is.ColumnValue(
        table.completedAt,
        value,
      );
}

class RecoveryPlanTable extends _is.Table<_is.UuidValue?> {
  RecoveryPlanTable({super.tableRelation}) : super(tableName: 'recovery_plan') {
    updateTable = RecoveryPlanUpdateTable(this);
    studentAuthUserId = _is.ColumnUuid(
      'studentAuthUserId',
      this,
    );
    courseId = _is.ColumnUuid(
      'courseId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    diagnosisVersion = _is.ColumnString(
      'diagnosisVersion',
      this,
    );
    diagnosisFingerprint = _is.ColumnString(
      'diagnosisFingerprint',
      this,
    );
    planGenerationVersion = _is.ColumnString(
      'planGenerationVersion',
      this,
    );
    aiEnriched = _is.ColumnBool(
      'aiEnriched',
      this,
      hasDefault: true,
    );
    aiModelName = _is.ColumnString(
      'aiModelName',
      this,
    );
    aiPromptVersion = _is.ColumnString(
      'aiPromptVersion',
      this,
    );
    totalActivityCount = _is.ColumnInt(
      'totalActivityCount',
      this,
      hasDefault: true,
    );
    completedActivityCount = _is.ColumnInt(
      'completedActivityCount',
      this,
      hasDefault: true,
    );
    teacherNote = _is.ColumnString(
      'teacherNote',
      this,
    );
    teacherNoteUpdatedAt = _is.ColumnDateTime(
      'teacherNoteUpdatedAt',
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
    startedAt = _is.ColumnDateTime(
      'startedAt',
      this,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
      this,
    );
  }

  late final RecoveryPlanUpdateTable updateTable;

  late final _is.ColumnUuid studentAuthUserId;

  _iacs.AuthUserTable? _studentAuthUser;

  late final _is.ColumnUuid courseId;

  _ihz1wd4b.CourseTable? _course;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnEnum<_i0eythf0.RecoveryPlanStatus> status;

  late final _is.ColumnString diagnosisVersion;

  late final _is.ColumnString diagnosisFingerprint;

  late final _is.ColumnString planGenerationVersion;

  late final _is.ColumnBool aiEnriched;

  late final _is.ColumnString aiModelName;

  late final _is.ColumnString aiPromptVersion;

  late final _is.ColumnInt totalActivityCount;

  late final _is.ColumnInt completedActivityCount;

  late final _is.ColumnString teacherNote;

  late final _is.ColumnDateTime teacherNoteUpdatedAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime completedAt;

  _iacs.AuthUserTable get studentAuthUser {
    if (_studentAuthUser != null) return _studentAuthUser!;
    _studentAuthUser = _is.createRelationTable(
      relationFieldName: 'studentAuthUser',
      field: RecoveryPlan.t.studentAuthUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _studentAuthUser!;
  }

  _ihz1wd4b.CourseTable get course {
    if (_course != null) return _course!;
    _course = _is.createRelationTable(
      relationFieldName: 'course',
      field: RecoveryPlan.t.courseId,
      foreignField: _ihz1wd4b.Course.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ihz1wd4b.CourseTable(tableRelation: foreignTableRelation),
    );
    return _course!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    studentAuthUserId,
    courseId,
    title,
    description,
    status,
    diagnosisVersion,
    diagnosisFingerprint,
    planGenerationVersion,
    aiEnriched,
    aiModelName,
    aiPromptVersion,
    totalActivityCount,
    completedActivityCount,
    teacherNote,
    teacherNoteUpdatedAt,
    createdAt,
    updatedAt,
    startedAt,
    completedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'studentAuthUser') {
      return studentAuthUser;
    }
    if (relationField == 'course') {
      return course;
    }
    return null;
  }
}

class RecoveryPlanInclude extends _is.IncludeObject {
  RecoveryPlanInclude._({
    _iacs.AuthUserInclude? studentAuthUser,
    _ihz1wd4b.CourseInclude? course,
  }) {
    _studentAuthUser = studentAuthUser;
    _course = course;
  }

  _iacs.AuthUserInclude? _studentAuthUser;

  _ihz1wd4b.CourseInclude? _course;

  @override
  Map<String, _is.Include?> get includes => {
    'studentAuthUser': _studentAuthUser,
    'course': _course,
  };

  @override
  _is.Table<_is.UuidValue?> get table => RecoveryPlan.t;
}

class RecoveryPlanIncludeList extends _is.IncludeList {
  RecoveryPlanIncludeList._({
    _is.WhereExpressionBuilder<RecoveryPlanTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RecoveryPlan.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => RecoveryPlan.t;
}

class RecoveryPlanRepository {
  const RecoveryPlanRepository._();

  final attachRow = const RecoveryPlanAttachRowRepository._();

  /// Returns a list of [RecoveryPlan]s matching the given query parameters.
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
  Future<List<RecoveryPlan>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryPlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryPlanTable>? orderBy,
    _is.OrderByListBuilder<RecoveryPlanTable>? orderByList,
    _is.Transaction? transaction,
    RecoveryPlanInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RecoveryPlan>(
      where: where?.call(RecoveryPlan.t),
      orderBy: orderBy?.call(RecoveryPlan.t),
      orderByList: orderByList?.call(RecoveryPlan.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RecoveryPlan]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RecoveryPlan.t`.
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
  _ida.Stream<List<RecoveryPlan>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryPlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryPlanTable>? orderBy,
    _is.OrderByListBuilder<RecoveryPlanTable>? orderByList,
    RecoveryPlanInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RecoveryPlan>(
      where: where?.call(RecoveryPlan.t),
      orderBy: orderBy?.call(RecoveryPlan.t),
      orderByList: orderByList?.call(RecoveryPlan.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RecoveryPlan] matching the given query parameters.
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
  Future<RecoveryPlan?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryPlanTable>? where,
    int? offset,
    _is.OrderByBuilder<RecoveryPlanTable>? orderBy,
    _is.OrderByListBuilder<RecoveryPlanTable>? orderByList,
    _is.Transaction? transaction,
    RecoveryPlanInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RecoveryPlan>(
      where: where?.call(RecoveryPlan.t),
      orderBy: orderBy?.call(RecoveryPlan.t),
      orderByList: orderByList?.call(RecoveryPlan.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RecoveryPlan] by its [id] or null if no such row exists.
  Future<RecoveryPlan?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    RecoveryPlanInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RecoveryPlan>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RecoveryPlan]s in the list and returns the inserted rows.
  ///
  /// The returned [RecoveryPlan]s will have their `id` fields set.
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
  Future<List<RecoveryPlan>> insert(
    _is.DatabaseSession session,
    List<RecoveryPlan> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RecoveryPlan>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RecoveryPlan] and returns the inserted row.
  ///
  /// The returned [RecoveryPlan] will have its `id` field set.
  Future<RecoveryPlan> insertRow(
    _is.DatabaseSession session,
    RecoveryPlan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RecoveryPlan>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RecoveryPlan]s in the list and returns the resulting rows.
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
  /// The returned [RecoveryPlan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryPlan>> upsert(
    _is.DatabaseSession session,
    List<RecoveryPlan> rows, {
    required _is.ColumnSelections<RecoveryPlanTable> conflictColumns,
    _is.ColumnSelections<RecoveryPlanTable>? updateColumns,
    _is.WhereExpressionBuilder<RecoveryPlanTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RecoveryPlan>(
      rows,
      conflictColumns: conflictColumns(RecoveryPlan.t),
      updateColumns: updateColumns?.call(RecoveryPlan.t),
      updateWhere: updateWhere?.call(RecoveryPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RecoveryPlan] and returns the resulting row.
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
  /// The returned [RecoveryPlan] will have its `id` field set.
  Future<RecoveryPlan?> upsertRow(
    _is.DatabaseSession session,
    RecoveryPlan row, {
    required _is.ColumnSelections<RecoveryPlanTable> conflictColumns,
    _is.ColumnSelections<RecoveryPlanTable>? updateColumns,
    _is.WhereExpressionBuilder<RecoveryPlanTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RecoveryPlan>(
      row,
      conflictColumns: conflictColumns(RecoveryPlan.t),
      updateColumns: updateColumns?.call(RecoveryPlan.t),
      updateWhere: updateWhere?.call(RecoveryPlan.t),
      transaction: transaction,
    );
  }

  /// Updates all [RecoveryPlan]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryPlan>> update(
    _is.DatabaseSession session,
    List<RecoveryPlan> rows, {
    _is.ColumnSelections<RecoveryPlanTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RecoveryPlan>(
      rows,
      columns: columns?.call(RecoveryPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RecoveryPlan]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RecoveryPlan> updateRow(
    _is.DatabaseSession session,
    RecoveryPlan row, {
    _is.ColumnSelections<RecoveryPlanTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RecoveryPlan>(
      row,
      columns: columns?.call(RecoveryPlan.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RecoveryPlan] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RecoveryPlan?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<RecoveryPlanUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RecoveryPlan>(
      id,
      columnValues: columnValues(RecoveryPlan.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RecoveryPlan]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecoveryPlan>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RecoveryPlanUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RecoveryPlanTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecoveryPlanTable>? orderBy,
    _is.OrderByListBuilder<RecoveryPlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RecoveryPlan>(
      columnValues: columnValues(RecoveryPlan.t.updateTable),
      where: where(RecoveryPlan.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecoveryPlan.t),
      orderByList: orderByList?.call(RecoveryPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RecoveryPlan]s in the list and returns the deleted rows.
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
  Future<List<RecoveryPlan>> delete(
    _is.DatabaseSession session,
    List<RecoveryPlan> rows, {
    _is.OrderByBuilder<RecoveryPlanTable>? orderBy,
    _is.OrderByListBuilder<RecoveryPlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RecoveryPlan>(
      rows,
      orderBy: orderBy?.call(RecoveryPlan.t),
      orderByList: orderByList?.call(RecoveryPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RecoveryPlan].
  Future<RecoveryPlan> deleteRow(
    _is.DatabaseSession session,
    RecoveryPlan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RecoveryPlan>(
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
  Future<List<RecoveryPlan>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecoveryPlanTable> where,
    _is.OrderByBuilder<RecoveryPlanTable>? orderBy,
    _is.OrderByListBuilder<RecoveryPlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RecoveryPlan>(
      where: where(RecoveryPlan.t),
      orderBy: orderBy?.call(RecoveryPlan.t),
      orderByList: orderByList?.call(RecoveryPlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecoveryPlanTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RecoveryPlan>(
      where: where?.call(RecoveryPlan.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RecoveryPlan] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecoveryPlanTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RecoveryPlan>(
      where: where(RecoveryPlan.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class RecoveryPlanAttachRowRepository {
  const RecoveryPlanAttachRowRepository._();

  /// Creates a relation between the given [RecoveryPlan] and [AuthUser]
  /// by setting the [RecoveryPlan]'s foreign key `studentAuthUserId` to refer to the [AuthUser].
  Future<void> studentAuthUser(
    _is.DatabaseSession session,
    RecoveryPlan recoveryPlan,
    _iacs.AuthUser studentAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryPlan.id == null) {
      throw ArgumentError.notNull('recoveryPlan.id');
    }
    if (studentAuthUser.id == null) {
      throw ArgumentError.notNull('studentAuthUser.id');
    }

    var $recoveryPlan = recoveryPlan.copyWith(
      studentAuthUserId: studentAuthUser.id,
    );
    await session.db.updateRow<RecoveryPlan>(
      $recoveryPlan,
      columns: [RecoveryPlan.t.studentAuthUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [RecoveryPlan] and [Course]
  /// by setting the [RecoveryPlan]'s foreign key `courseId` to refer to the [Course].
  Future<void> course(
    _is.DatabaseSession session,
    RecoveryPlan recoveryPlan,
    _ihz1wd4b.Course course, {
    _is.Transaction? transaction,
  }) async {
    if (recoveryPlan.id == null) {
      throw ArgumentError.notNull('recoveryPlan.id');
    }
    if (course.id == null) {
      throw ArgumentError.notNull('course.id');
    }

    var $recoveryPlan = recoveryPlan.copyWith(courseId: course.id);
    await session.db.updateRow<RecoveryPlan>(
      $recoveryPlan,
      columns: [RecoveryPlan.t.courseId],
      transaction: transaction,
    );
  }
}
