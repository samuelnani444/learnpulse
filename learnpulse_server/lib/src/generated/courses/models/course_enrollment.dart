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
import '../../courses/models/enrollment_status.dart' as _idksk2kv;

/// Server-only enrollment link between a student [AuthUser] and a [Course].
abstract class CourseEnrollment
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  CourseEnrollment._({
    this.id,
    required this.courseId,
    this.course,
    required this.studentAuthUserId,
    this.studentAuthUser,
    _idksk2kv.EnrollmentStatus? status,
    DateTime? enrolledAt,
    DateTime? updatedAt,
  }) : status = status ?? _idksk2kv.EnrollmentStatus.active,
       enrolledAt = enrolledAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory CourseEnrollment({
    _is.UuidValue? id,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    required _is.UuidValue studentAuthUserId,
    _iacs.AuthUser? studentAuthUser,
    _idksk2kv.EnrollmentStatus? status,
    DateTime? enrolledAt,
    DateTime? updatedAt,
  }) = _CourseEnrollmentImpl;

  factory CourseEnrollment.fromJson(Map<String, dynamic> jsonSerialization) {
    return CourseEnrollment(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      courseId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['courseId'],
      ),
      course: jsonSerialization['course'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ihz1wd4b.Course>(
              jsonSerialization['course'],
            ),
      studentAuthUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['studentAuthUserId'],
      ),
      studentAuthUser: jsonSerialization['studentAuthUser'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['studentAuthUser'],
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _idksk2kv.EnrollmentStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      enrolledAt: jsonSerialization['enrolledAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['enrolledAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = CourseEnrollmentTable();

  static const db = CourseEnrollmentRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue courseId;

  _ihz1wd4b.Course? course;

  _is.UuidValue studentAuthUserId;

  _iacs.AuthUser? studentAuthUser;

  _idksk2kv.EnrollmentStatus status;

  DateTime enrolledAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [CourseEnrollment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CourseEnrollment copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedCourseEnrollment$course(),
    _is.UuidValue? studentAuthUserId,
    _iacs.AuthUser? studentAuthUser =
        const _UndefinedCourseEnrollment$studentAuthUser(),
    _idksk2kv.EnrollmentStatus? status,
    DateTime? enrolledAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CourseEnrollment',
      if (id != null) 'id': id?.toJson(),
      'courseId': courseId.toJson(),
      if (course != null) 'course': course?.toJson(),
      'studentAuthUserId': studentAuthUserId.toJson(),
      if (studentAuthUser != null) 'studentAuthUser': studentAuthUser?.toJson(),
      'status': status.toJson(),
      'enrolledAt': enrolledAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CourseEnrollmentInclude include({
    _ihz1wd4b.CourseInclude? course,
    _iacs.AuthUserInclude? studentAuthUser,
  }) {
    return CourseEnrollmentInclude._(
      course: course,
      studentAuthUser: studentAuthUser,
    );
  }

  static CourseEnrollmentIncludeList includeList({
    _is.WhereExpressionBuilder<CourseEnrollmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CourseEnrollmentTable>? orderBy,
    _is.OrderByListBuilder<CourseEnrollmentTable>? orderByList,
    CourseEnrollmentInclude? include,
  }) {
    return CourseEnrollmentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CourseEnrollment.t),
      orderByList: orderByList?.call(CourseEnrollment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedCourseEnrollment$course extends _is.UndefinedSentinel
    implements _ihz1wd4b.Course {
  const _UndefinedCourseEnrollment$course();
}

class _UndefinedCourseEnrollment$studentAuthUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedCourseEnrollment$studentAuthUser();
}

class _CourseEnrollmentImpl extends CourseEnrollment {
  _CourseEnrollmentImpl({
    _is.UuidValue? id,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    required _is.UuidValue studentAuthUserId,
    _iacs.AuthUser? studentAuthUser,
    _idksk2kv.EnrollmentStatus? status,
    DateTime? enrolledAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         courseId: courseId,
         course: course,
         studentAuthUserId: studentAuthUserId,
         studentAuthUser: studentAuthUser,
         status: status,
         enrolledAt: enrolledAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CourseEnrollment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CourseEnrollment copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedCourseEnrollment$course(),
    _is.UuidValue? studentAuthUserId,
    _iacs.AuthUser? studentAuthUser =
        const _UndefinedCourseEnrollment$studentAuthUser(),
    _idksk2kv.EnrollmentStatus? status,
    DateTime? enrolledAt,
    DateTime? updatedAt,
  }) {
    return CourseEnrollment(
      id: id is _is.UndefinedSentinel ? this.id : id,
      courseId: courseId ?? this.courseId,
      course: course is _is.UndefinedSentinel
          ? this.course?.copyWith()
          : course,
      studentAuthUserId: studentAuthUserId ?? this.studentAuthUserId,
      studentAuthUser: studentAuthUser is _is.UndefinedSentinel
          ? this.studentAuthUser?.copyWith()
          : studentAuthUser,
      status: status ?? this.status,
      enrolledAt: enrolledAt ?? this.enrolledAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class CourseEnrollmentUpdateTable
    extends _is.UpdateTable<CourseEnrollmentTable> {
  CourseEnrollmentUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> courseId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.courseId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> studentAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.studentAuthUserId,
    value,
  );

  _is.ColumnValue<_idksk2kv.EnrollmentStatus, _idksk2kv.EnrollmentStatus>
  status(_idksk2kv.EnrollmentStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> enrolledAt(DateTime value) =>
      _is.ColumnValue(
        table.enrolledAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class CourseEnrollmentTable extends _is.Table<_is.UuidValue?> {
  CourseEnrollmentTable({super.tableRelation})
    : super(tableName: 'course_enrollment') {
    updateTable = CourseEnrollmentUpdateTable(this);
    courseId = _is.ColumnUuid(
      'courseId',
      this,
    );
    studentAuthUserId = _is.ColumnUuid(
      'studentAuthUserId',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    enrolledAt = _is.ColumnDateTime(
      'enrolledAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final CourseEnrollmentUpdateTable updateTable;

  late final _is.ColumnUuid courseId;

  _ihz1wd4b.CourseTable? _course;

  late final _is.ColumnUuid studentAuthUserId;

  _iacs.AuthUserTable? _studentAuthUser;

  late final _is.ColumnEnum<_idksk2kv.EnrollmentStatus> status;

  late final _is.ColumnDateTime enrolledAt;

  late final _is.ColumnDateTime updatedAt;

  _ihz1wd4b.CourseTable get course {
    if (_course != null) return _course!;
    _course = _is.createRelationTable(
      relationFieldName: 'course',
      field: CourseEnrollment.t.courseId,
      foreignField: _ihz1wd4b.Course.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ihz1wd4b.CourseTable(tableRelation: foreignTableRelation),
    );
    return _course!;
  }

  _iacs.AuthUserTable get studentAuthUser {
    if (_studentAuthUser != null) return _studentAuthUser!;
    _studentAuthUser = _is.createRelationTable(
      relationFieldName: 'studentAuthUser',
      field: CourseEnrollment.t.studentAuthUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _studentAuthUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    courseId,
    studentAuthUserId,
    status,
    enrolledAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'course') {
      return course;
    }
    if (relationField == 'studentAuthUser') {
      return studentAuthUser;
    }
    return null;
  }
}

class CourseEnrollmentInclude extends _is.IncludeObject {
  CourseEnrollmentInclude._({
    _ihz1wd4b.CourseInclude? course,
    _iacs.AuthUserInclude? studentAuthUser,
  }) {
    _course = course;
    _studentAuthUser = studentAuthUser;
  }

  _ihz1wd4b.CourseInclude? _course;

  _iacs.AuthUserInclude? _studentAuthUser;

  @override
  Map<String, _is.Include?> get includes => {
    'course': _course,
    'studentAuthUser': _studentAuthUser,
  };

  @override
  _is.Table<_is.UuidValue?> get table => CourseEnrollment.t;
}

class CourseEnrollmentIncludeList extends _is.IncludeList {
  CourseEnrollmentIncludeList._({
    _is.WhereExpressionBuilder<CourseEnrollmentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CourseEnrollment.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => CourseEnrollment.t;
}

class CourseEnrollmentRepository {
  const CourseEnrollmentRepository._();

  final attachRow = const CourseEnrollmentAttachRowRepository._();

  /// Returns a list of [CourseEnrollment]s matching the given query parameters.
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
  Future<List<CourseEnrollment>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CourseEnrollmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CourseEnrollmentTable>? orderBy,
    _is.OrderByListBuilder<CourseEnrollmentTable>? orderByList,
    _is.Transaction? transaction,
    CourseEnrollmentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CourseEnrollment>(
      where: where?.call(CourseEnrollment.t),
      orderBy: orderBy?.call(CourseEnrollment.t),
      orderByList: orderByList?.call(CourseEnrollment.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CourseEnrollment]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CourseEnrollment.t`.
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
  _ida.Stream<List<CourseEnrollment>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CourseEnrollmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CourseEnrollmentTable>? orderBy,
    _is.OrderByListBuilder<CourseEnrollmentTable>? orderByList,
    CourseEnrollmentInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CourseEnrollment>(
      where: where?.call(CourseEnrollment.t),
      orderBy: orderBy?.call(CourseEnrollment.t),
      orderByList: orderByList?.call(CourseEnrollment.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CourseEnrollment] matching the given query parameters.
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
  Future<CourseEnrollment?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CourseEnrollmentTable>? where,
    int? offset,
    _is.OrderByBuilder<CourseEnrollmentTable>? orderBy,
    _is.OrderByListBuilder<CourseEnrollmentTable>? orderByList,
    _is.Transaction? transaction,
    CourseEnrollmentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CourseEnrollment>(
      where: where?.call(CourseEnrollment.t),
      orderBy: orderBy?.call(CourseEnrollment.t),
      orderByList: orderByList?.call(CourseEnrollment.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CourseEnrollment] by its [id] or null if no such row exists.
  Future<CourseEnrollment?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    CourseEnrollmentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CourseEnrollment>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CourseEnrollment]s in the list and returns the inserted rows.
  ///
  /// The returned [CourseEnrollment]s will have their `id` fields set.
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
  Future<List<CourseEnrollment>> insert(
    _is.DatabaseSession session,
    List<CourseEnrollment> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CourseEnrollment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CourseEnrollment] and returns the inserted row.
  ///
  /// The returned [CourseEnrollment] will have its `id` field set.
  Future<CourseEnrollment> insertRow(
    _is.DatabaseSession session,
    CourseEnrollment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CourseEnrollment>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CourseEnrollment]s in the list and returns the resulting rows.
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
  /// The returned [CourseEnrollment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CourseEnrollment>> upsert(
    _is.DatabaseSession session,
    List<CourseEnrollment> rows, {
    required _is.ColumnSelections<CourseEnrollmentTable> conflictColumns,
    _is.ColumnSelections<CourseEnrollmentTable>? updateColumns,
    _is.WhereExpressionBuilder<CourseEnrollmentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CourseEnrollment>(
      rows,
      conflictColumns: conflictColumns(CourseEnrollment.t),
      updateColumns: updateColumns?.call(CourseEnrollment.t),
      updateWhere: updateWhere?.call(CourseEnrollment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CourseEnrollment] and returns the resulting row.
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
  /// The returned [CourseEnrollment] will have its `id` field set.
  Future<CourseEnrollment?> upsertRow(
    _is.DatabaseSession session,
    CourseEnrollment row, {
    required _is.ColumnSelections<CourseEnrollmentTable> conflictColumns,
    _is.ColumnSelections<CourseEnrollmentTable>? updateColumns,
    _is.WhereExpressionBuilder<CourseEnrollmentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CourseEnrollment>(
      row,
      conflictColumns: conflictColumns(CourseEnrollment.t),
      updateColumns: updateColumns?.call(CourseEnrollment.t),
      updateWhere: updateWhere?.call(CourseEnrollment.t),
      transaction: transaction,
    );
  }

  /// Updates all [CourseEnrollment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CourseEnrollment>> update(
    _is.DatabaseSession session,
    List<CourseEnrollment> rows, {
    _is.ColumnSelections<CourseEnrollmentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CourseEnrollment>(
      rows,
      columns: columns?.call(CourseEnrollment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CourseEnrollment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CourseEnrollment> updateRow(
    _is.DatabaseSession session,
    CourseEnrollment row, {
    _is.ColumnSelections<CourseEnrollmentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CourseEnrollment>(
      row,
      columns: columns?.call(CourseEnrollment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CourseEnrollment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CourseEnrollment?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<CourseEnrollmentUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CourseEnrollment>(
      id,
      columnValues: columnValues(CourseEnrollment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CourseEnrollment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CourseEnrollment>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CourseEnrollmentUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CourseEnrollmentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CourseEnrollmentTable>? orderBy,
    _is.OrderByListBuilder<CourseEnrollmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CourseEnrollment>(
      columnValues: columnValues(CourseEnrollment.t.updateTable),
      where: where(CourseEnrollment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CourseEnrollment.t),
      orderByList: orderByList?.call(CourseEnrollment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CourseEnrollment]s in the list and returns the deleted rows.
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
  Future<List<CourseEnrollment>> delete(
    _is.DatabaseSession session,
    List<CourseEnrollment> rows, {
    _is.OrderByBuilder<CourseEnrollmentTable>? orderBy,
    _is.OrderByListBuilder<CourseEnrollmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CourseEnrollment>(
      rows,
      orderBy: orderBy?.call(CourseEnrollment.t),
      orderByList: orderByList?.call(CourseEnrollment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CourseEnrollment].
  Future<CourseEnrollment> deleteRow(
    _is.DatabaseSession session,
    CourseEnrollment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CourseEnrollment>(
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
  Future<List<CourseEnrollment>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CourseEnrollmentTable> where,
    _is.OrderByBuilder<CourseEnrollmentTable>? orderBy,
    _is.OrderByListBuilder<CourseEnrollmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CourseEnrollment>(
      where: where(CourseEnrollment.t),
      orderBy: orderBy?.call(CourseEnrollment.t),
      orderByList: orderByList?.call(CourseEnrollment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CourseEnrollmentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CourseEnrollment>(
      where: where?.call(CourseEnrollment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CourseEnrollment] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CourseEnrollmentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CourseEnrollment>(
      where: where(CourseEnrollment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class CourseEnrollmentAttachRowRepository {
  const CourseEnrollmentAttachRowRepository._();

  /// Creates a relation between the given [CourseEnrollment] and [Course]
  /// by setting the [CourseEnrollment]'s foreign key `courseId` to refer to the [Course].
  Future<void> course(
    _is.DatabaseSession session,
    CourseEnrollment courseEnrollment,
    _ihz1wd4b.Course course, {
    _is.Transaction? transaction,
  }) async {
    if (courseEnrollment.id == null) {
      throw ArgumentError.notNull('courseEnrollment.id');
    }
    if (course.id == null) {
      throw ArgumentError.notNull('course.id');
    }

    var $courseEnrollment = courseEnrollment.copyWith(courseId: course.id);
    await session.db.updateRow<CourseEnrollment>(
      $courseEnrollment,
      columns: [CourseEnrollment.t.courseId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [CourseEnrollment] and [AuthUser]
  /// by setting the [CourseEnrollment]'s foreign key `studentAuthUserId` to refer to the [AuthUser].
  Future<void> studentAuthUser(
    _is.DatabaseSession session,
    CourseEnrollment courseEnrollment,
    _iacs.AuthUser studentAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (courseEnrollment.id == null) {
      throw ArgumentError.notNull('courseEnrollment.id');
    }
    if (studentAuthUser.id == null) {
      throw ArgumentError.notNull('studentAuthUser.id');
    }

    var $courseEnrollment = courseEnrollment.copyWith(
      studentAuthUserId: studentAuthUser.id,
    );
    await session.db.updateRow<CourseEnrollment>(
      $courseEnrollment,
      columns: [CourseEnrollment.t.studentAuthUserId],
      transaction: transaction,
    );
  }
}
