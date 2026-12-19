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
import '../../dashboard/models/learning_activity_type.dart' as _i4pmxyvv;

/// Server-only chronological log of real student learning events.
abstract class LearningActivity
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  LearningActivity._({
    this.id,
    required this.studentAuthUserId,
    this.studentAuthUser,
    this.courseId,
    this.course,
    required this.type,
    required this.title,
    required this.courseCode,
    required this.outcomeSummary,
    DateTime? occurredAt,
    this.sourceEntityType,
    this.sourceEntityId,
  }) : occurredAt = occurredAt ?? DateTime.now();

  factory LearningActivity({
    _is.UuidValue? id,
    required _is.UuidValue studentAuthUserId,
    _iacs.AuthUser? studentAuthUser,
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course,
    required _i4pmxyvv.LearningActivityType type,
    required String title,
    required String courseCode,
    required String outcomeSummary,
    DateTime? occurredAt,
    String? sourceEntityType,
    String? sourceEntityId,
  }) = _LearningActivityImpl;

  factory LearningActivity.fromJson(Map<String, dynamic> jsonSerialization) {
    return LearningActivity(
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
      courseId: jsonSerialization['courseId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['courseId']),
      course: jsonSerialization['course'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ihz1wd4b.Course>(
              jsonSerialization['course'],
            ),
      type: _i4pmxyvv.LearningActivityType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      title: jsonSerialization['title'] as String,
      courseCode: jsonSerialization['courseCode'] as String,
      outcomeSummary: jsonSerialization['outcomeSummary'] as String,
      occurredAt: jsonSerialization['occurredAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['occurredAt']),
      sourceEntityType: jsonSerialization['sourceEntityType'] as String?,
      sourceEntityId: jsonSerialization['sourceEntityId'] as String?,
    );
  }

  static final t = LearningActivityTable();

  static const db = LearningActivityRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue studentAuthUserId;

  _iacs.AuthUser? studentAuthUser;

  _is.UuidValue? courseId;

  _ihz1wd4b.Course? course;

  _i4pmxyvv.LearningActivityType type;

  String title;

  String courseCode;

  String outcomeSummary;

  DateTime occurredAt;

  String? sourceEntityType;

  String? sourceEntityId;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [LearningActivity]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LearningActivity copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? studentAuthUserId,
    _iacs.AuthUser? studentAuthUser =
        const _UndefinedLearningActivity$studentAuthUser(),
    _is.UuidValue? courseId = const _is.$UndefinedUuidValue(),
    _ihz1wd4b.Course? course = const _UndefinedLearningActivity$course(),
    _i4pmxyvv.LearningActivityType? type,
    String? title,
    String? courseCode,
    String? outcomeSummary,
    DateTime? occurredAt,
    String? sourceEntityType,
    String? sourceEntityId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearningActivity',
      if (id != null) 'id': id?.toJson(),
      'studentAuthUserId': studentAuthUserId.toJson(),
      if (studentAuthUser != null) 'studentAuthUser': studentAuthUser?.toJson(),
      if (courseId != null) 'courseId': courseId?.toJson(),
      if (course != null) 'course': course?.toJson(),
      'type': type.toJson(),
      'title': title,
      'courseCode': courseCode,
      'outcomeSummary': outcomeSummary,
      'occurredAt': occurredAt.toJson(),
      if (sourceEntityType != null) 'sourceEntityType': sourceEntityType,
      if (sourceEntityId != null) 'sourceEntityId': sourceEntityId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static LearningActivityInclude include({
    _iacs.AuthUserInclude? studentAuthUser,
    _ihz1wd4b.CourseInclude? course,
  }) {
    return LearningActivityInclude._(
      studentAuthUser: studentAuthUser,
      course: course,
    );
  }

  static LearningActivityIncludeList includeList({
    _is.WhereExpressionBuilder<LearningActivityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningActivityTable>? orderBy,
    _is.OrderByListBuilder<LearningActivityTable>? orderByList,
    LearningActivityInclude? include,
  }) {
    return LearningActivityIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LearningActivity.t),
      orderByList: orderByList?.call(LearningActivity.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedLearningActivity$studentAuthUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedLearningActivity$studentAuthUser();
}

class _UndefinedLearningActivity$course extends _is.UndefinedSentinel
    implements _ihz1wd4b.Course {
  const _UndefinedLearningActivity$course();
}

class _LearningActivityImpl extends LearningActivity {
  _LearningActivityImpl({
    _is.UuidValue? id,
    required _is.UuidValue studentAuthUserId,
    _iacs.AuthUser? studentAuthUser,
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course,
    required _i4pmxyvv.LearningActivityType type,
    required String title,
    required String courseCode,
    required String outcomeSummary,
    DateTime? occurredAt,
    String? sourceEntityType,
    String? sourceEntityId,
  }) : super._(
         id: id,
         studentAuthUserId: studentAuthUserId,
         studentAuthUser: studentAuthUser,
         courseId: courseId,
         course: course,
         type: type,
         title: title,
         courseCode: courseCode,
         outcomeSummary: outcomeSummary,
         occurredAt: occurredAt,
         sourceEntityType: sourceEntityType,
         sourceEntityId: sourceEntityId,
       );

  /// Returns a shallow copy of this [LearningActivity]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LearningActivity copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? studentAuthUserId,
    _iacs.AuthUser? studentAuthUser =
        const _UndefinedLearningActivity$studentAuthUser(),
    _is.UuidValue? courseId = const _is.$UndefinedUuidValue(),
    _ihz1wd4b.Course? course = const _UndefinedLearningActivity$course(),
    _i4pmxyvv.LearningActivityType? type,
    String? title,
    String? courseCode,
    String? outcomeSummary,
    DateTime? occurredAt,
    Object? sourceEntityType = _Undefined,
    Object? sourceEntityId = _Undefined,
  }) {
    return LearningActivity(
      id: id is _is.UndefinedSentinel ? this.id : id,
      studentAuthUserId: studentAuthUserId ?? this.studentAuthUserId,
      studentAuthUser: studentAuthUser is _is.UndefinedSentinel
          ? this.studentAuthUser?.copyWith()
          : studentAuthUser,
      courseId: courseId is _is.UndefinedSentinel ? this.courseId : courseId,
      course: course is _is.UndefinedSentinel
          ? this.course?.copyWith()
          : course,
      type: type ?? this.type,
      title: title ?? this.title,
      courseCode: courseCode ?? this.courseCode,
      outcomeSummary: outcomeSummary ?? this.outcomeSummary,
      occurredAt: occurredAt ?? this.occurredAt,
      sourceEntityType: sourceEntityType is String?
          ? sourceEntityType
          : this.sourceEntityType,
      sourceEntityId: sourceEntityId is String?
          ? sourceEntityId
          : this.sourceEntityId,
    );
  }
}

class LearningActivityUpdateTable
    extends _is.UpdateTable<LearningActivityTable> {
  LearningActivityUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> studentAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.studentAuthUserId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> courseId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.courseId,
    value,
  );

  _is.ColumnValue<
    _i4pmxyvv.LearningActivityType,
    _i4pmxyvv.LearningActivityType
  >
  type(_i4pmxyvv.LearningActivityType value) => _is.ColumnValue(
    table.type,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> courseCode(String value) => _is.ColumnValue(
    table.courseCode,
    value,
  );

  _is.ColumnValue<String, String> outcomeSummary(String value) =>
      _is.ColumnValue(
        table.outcomeSummary,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> occurredAt(DateTime value) =>
      _is.ColumnValue(
        table.occurredAt,
        value,
      );

  _is.ColumnValue<String, String> sourceEntityType(String? value) =>
      _is.ColumnValue(
        table.sourceEntityType,
        value,
      );

  _is.ColumnValue<String, String> sourceEntityId(String? value) =>
      _is.ColumnValue(
        table.sourceEntityId,
        value,
      );
}

class LearningActivityTable extends _is.Table<_is.UuidValue?> {
  LearningActivityTable({super.tableRelation})
    : super(tableName: 'learning_activity') {
    updateTable = LearningActivityUpdateTable(this);
    studentAuthUserId = _is.ColumnUuid(
      'studentAuthUserId',
      this,
    );
    courseId = _is.ColumnUuid(
      'courseId',
      this,
    );
    type = _is.ColumnEnum(
      'type',
      this,
      _is.EnumSerialization.byName,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    courseCode = _is.ColumnString(
      'courseCode',
      this,
    );
    outcomeSummary = _is.ColumnString(
      'outcomeSummary',
      this,
    );
    occurredAt = _is.ColumnDateTime(
      'occurredAt',
      this,
      hasDefault: true,
    );
    sourceEntityType = _is.ColumnString(
      'sourceEntityType',
      this,
    );
    sourceEntityId = _is.ColumnString(
      'sourceEntityId',
      this,
    );
  }

  late final LearningActivityUpdateTable updateTable;

  late final _is.ColumnUuid studentAuthUserId;

  _iacs.AuthUserTable? _studentAuthUser;

  late final _is.ColumnUuid courseId;

  _ihz1wd4b.CourseTable? _course;

  late final _is.ColumnEnum<_i4pmxyvv.LearningActivityType> type;

  late final _is.ColumnString title;

  late final _is.ColumnString courseCode;

  late final _is.ColumnString outcomeSummary;

  late final _is.ColumnDateTime occurredAt;

  late final _is.ColumnString sourceEntityType;

  late final _is.ColumnString sourceEntityId;

  _iacs.AuthUserTable get studentAuthUser {
    if (_studentAuthUser != null) return _studentAuthUser!;
    _studentAuthUser = _is.createRelationTable(
      relationFieldName: 'studentAuthUser',
      field: LearningActivity.t.studentAuthUserId,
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
      field: LearningActivity.t.courseId,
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
    type,
    title,
    courseCode,
    outcomeSummary,
    occurredAt,
    sourceEntityType,
    sourceEntityId,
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

class LearningActivityInclude extends _is.IncludeObject {
  LearningActivityInclude._({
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
  _is.Table<_is.UuidValue?> get table => LearningActivity.t;
}

class LearningActivityIncludeList extends _is.IncludeList {
  LearningActivityIncludeList._({
    _is.WhereExpressionBuilder<LearningActivityTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LearningActivity.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => LearningActivity.t;
}

class LearningActivityRepository {
  const LearningActivityRepository._();

  final attachRow = const LearningActivityAttachRowRepository._();

  final detachRow = const LearningActivityDetachRowRepository._();

  /// Returns a list of [LearningActivity]s matching the given query parameters.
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
  Future<List<LearningActivity>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningActivityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningActivityTable>? orderBy,
    _is.OrderByListBuilder<LearningActivityTable>? orderByList,
    _is.Transaction? transaction,
    LearningActivityInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LearningActivity>(
      where: where?.call(LearningActivity.t),
      orderBy: orderBy?.call(LearningActivity.t),
      orderByList: orderByList?.call(LearningActivity.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LearningActivity]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `LearningActivity.t`.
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
  _ida.Stream<List<LearningActivity>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningActivityTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningActivityTable>? orderBy,
    _is.OrderByListBuilder<LearningActivityTable>? orderByList,
    LearningActivityInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LearningActivity>(
      where: where?.call(LearningActivity.t),
      orderBy: orderBy?.call(LearningActivity.t),
      orderByList: orderByList?.call(LearningActivity.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LearningActivity] matching the given query parameters.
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
  Future<LearningActivity?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningActivityTable>? where,
    int? offset,
    _is.OrderByBuilder<LearningActivityTable>? orderBy,
    _is.OrderByListBuilder<LearningActivityTable>? orderByList,
    _is.Transaction? transaction,
    LearningActivityInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LearningActivity>(
      where: where?.call(LearningActivity.t),
      orderBy: orderBy?.call(LearningActivity.t),
      orderByList: orderByList?.call(LearningActivity.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LearningActivity] by its [id] or null if no such row exists.
  Future<LearningActivity?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    LearningActivityInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LearningActivity>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LearningActivity]s in the list and returns the inserted rows.
  ///
  /// The returned [LearningActivity]s will have their `id` fields set.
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
  Future<List<LearningActivity>> insert(
    _is.DatabaseSession session,
    List<LearningActivity> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LearningActivity>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LearningActivity] and returns the inserted row.
  ///
  /// The returned [LearningActivity] will have its `id` field set.
  Future<LearningActivity> insertRow(
    _is.DatabaseSession session,
    LearningActivity row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LearningActivity>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LearningActivity]s in the list and returns the resulting rows.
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
  /// The returned [LearningActivity]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningActivity>> upsert(
    _is.DatabaseSession session,
    List<LearningActivity> rows, {
    required _is.ColumnSelections<LearningActivityTable> conflictColumns,
    _is.ColumnSelections<LearningActivityTable>? updateColumns,
    _is.WhereExpressionBuilder<LearningActivityTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LearningActivity>(
      rows,
      conflictColumns: conflictColumns(LearningActivity.t),
      updateColumns: updateColumns?.call(LearningActivity.t),
      updateWhere: updateWhere?.call(LearningActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LearningActivity] and returns the resulting row.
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
  /// The returned [LearningActivity] will have its `id` field set.
  Future<LearningActivity?> upsertRow(
    _is.DatabaseSession session,
    LearningActivity row, {
    required _is.ColumnSelections<LearningActivityTable> conflictColumns,
    _is.ColumnSelections<LearningActivityTable>? updateColumns,
    _is.WhereExpressionBuilder<LearningActivityTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LearningActivity>(
      row,
      conflictColumns: conflictColumns(LearningActivity.t),
      updateColumns: updateColumns?.call(LearningActivity.t),
      updateWhere: updateWhere?.call(LearningActivity.t),
      transaction: transaction,
    );
  }

  /// Updates all [LearningActivity]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningActivity>> update(
    _is.DatabaseSession session,
    List<LearningActivity> rows, {
    _is.ColumnSelections<LearningActivityTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LearningActivity>(
      rows,
      columns: columns?.call(LearningActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LearningActivity]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LearningActivity> updateRow(
    _is.DatabaseSession session,
    LearningActivity row, {
    _is.ColumnSelections<LearningActivityTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LearningActivity>(
      row,
      columns: columns?.call(LearningActivity.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LearningActivity] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LearningActivity?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<LearningActivityUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LearningActivity>(
      id,
      columnValues: columnValues(LearningActivity.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LearningActivity]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LearningActivity>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LearningActivityUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<LearningActivityTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LearningActivityTable>? orderBy,
    _is.OrderByListBuilder<LearningActivityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LearningActivity>(
      columnValues: columnValues(LearningActivity.t.updateTable),
      where: where(LearningActivity.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LearningActivity.t),
      orderByList: orderByList?.call(LearningActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LearningActivity]s in the list and returns the deleted rows.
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
  Future<List<LearningActivity>> delete(
    _is.DatabaseSession session,
    List<LearningActivity> rows, {
    _is.OrderByBuilder<LearningActivityTable>? orderBy,
    _is.OrderByListBuilder<LearningActivityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LearningActivity>(
      rows,
      orderBy: orderBy?.call(LearningActivity.t),
      orderByList: orderByList?.call(LearningActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LearningActivity].
  Future<LearningActivity> deleteRow(
    _is.DatabaseSession session,
    LearningActivity row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LearningActivity>(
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
  Future<List<LearningActivity>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LearningActivityTable> where,
    _is.OrderByBuilder<LearningActivityTable>? orderBy,
    _is.OrderByListBuilder<LearningActivityTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LearningActivity>(
      where: where(LearningActivity.t),
      orderBy: orderBy?.call(LearningActivity.t),
      orderByList: orderByList?.call(LearningActivity.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LearningActivityTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LearningActivity>(
      where: where?.call(LearningActivity.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LearningActivity] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LearningActivityTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LearningActivity>(
      where: where(LearningActivity.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class LearningActivityAttachRowRepository {
  const LearningActivityAttachRowRepository._();

  /// Creates a relation between the given [LearningActivity] and [AuthUser]
  /// by setting the [LearningActivity]'s foreign key `studentAuthUserId` to refer to the [AuthUser].
  Future<void> studentAuthUser(
    _is.DatabaseSession session,
    LearningActivity learningActivity,
    _iacs.AuthUser studentAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (learningActivity.id == null) {
      throw ArgumentError.notNull('learningActivity.id');
    }
    if (studentAuthUser.id == null) {
      throw ArgumentError.notNull('studentAuthUser.id');
    }

    var $learningActivity = learningActivity.copyWith(
      studentAuthUserId: studentAuthUser.id,
    );
    await session.db.updateRow<LearningActivity>(
      $learningActivity,
      columns: [LearningActivity.t.studentAuthUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [LearningActivity] and [Course]
  /// by setting the [LearningActivity]'s foreign key `courseId` to refer to the [Course].
  Future<void> course(
    _is.DatabaseSession session,
    LearningActivity learningActivity,
    _ihz1wd4b.Course course, {
    _is.Transaction? transaction,
  }) async {
    if (learningActivity.id == null) {
      throw ArgumentError.notNull('learningActivity.id');
    }
    if (course.id == null) {
      throw ArgumentError.notNull('course.id');
    }

    var $learningActivity = learningActivity.copyWith(courseId: course.id);
    await session.db.updateRow<LearningActivity>(
      $learningActivity,
      columns: [LearningActivity.t.courseId],
      transaction: transaction,
    );
  }
}

class LearningActivityDetachRowRepository {
  const LearningActivityDetachRowRepository._();

  /// Detaches the relation between this [LearningActivity] and the [Course] set in `course`
  /// by setting the [LearningActivity]'s foreign key `courseId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> course(
    _is.DatabaseSession session,
    LearningActivity learningActivity, {
    _is.Transaction? transaction,
  }) async {
    if (learningActivity.id == null) {
      throw ArgumentError.notNull('learningActivity.id');
    }

    var $learningActivity = learningActivity.copyWith(courseId: null);
    await session.db.updateRow<LearningActivity>(
      $learningActivity,
      columns: [LearningActivity.t.courseId],
      transaction: transaction,
    );
  }
}
