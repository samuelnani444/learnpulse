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

/// Server-only course record owned by a single teacher [AuthUser].
abstract class Course
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  Course._({
    this.id,
    required this.code,
    required this.title,
    this.description,
    required this.instructorAuthUserId,
    this.instructorAuthUser,
    required this.instructorDisplayName,
    bool? isPublished,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : isPublished = isPublished ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Course({
    _is.UuidValue? id,
    required String code,
    required String title,
    String? description,
    required _is.UuidValue instructorAuthUserId,
    _iacs.AuthUser? instructorAuthUser,
    required String instructorDisplayName,
    bool? isPublished,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _CourseImpl;

  factory Course.fromJson(Map<String, dynamic> jsonSerialization) {
    return Course(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String?,
      instructorAuthUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['instructorAuthUserId'],
      ),
      instructorAuthUser: jsonSerialization['instructorAuthUser'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['instructorAuthUser'],
            ),
      instructorDisplayName:
          jsonSerialization['instructorDisplayName'] as String,
      isPublished: jsonSerialization['isPublished'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPublished']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = CourseTable();

  static const db = CourseRepository._();

  @override
  _is.UuidValue? id;

  /// Normalized uppercase unique course code (e.g. "CS101").
  String code;

  String title;

  String? description;

  _is.UuidValue instructorAuthUserId;

  /// The teacher [AuthUser] who owns and manages this course.
  _iacs.AuthUser? instructorAuthUser;

  /// Public display name shown to students without exposing auth IDs or emails.
  String instructorDisplayName;

  bool isPublished;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Course]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Course copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? code,
    String? title,
    String? description,
    _is.UuidValue? instructorAuthUserId,
    _iacs.AuthUser? instructorAuthUser =
        const _UndefinedCourse$instructorAuthUser(),
    String? instructorDisplayName,
    bool? isPublished,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Course',
      if (id != null) 'id': id?.toJson(),
      'code': code,
      'title': title,
      if (description != null) 'description': description,
      'instructorAuthUserId': instructorAuthUserId.toJson(),
      if (instructorAuthUser != null)
        'instructorAuthUser': instructorAuthUser?.toJson(),
      'instructorDisplayName': instructorDisplayName,
      'isPublished': isPublished,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CourseInclude include({_iacs.AuthUserInclude? instructorAuthUser}) {
    return CourseInclude._(instructorAuthUser: instructorAuthUser);
  }

  static CourseIncludeList includeList({
    _is.WhereExpressionBuilder<CourseTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CourseTable>? orderBy,
    _is.OrderByListBuilder<CourseTable>? orderByList,
    CourseInclude? include,
  }) {
    return CourseIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Course.t),
      orderByList: orderByList?.call(Course.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedCourse$instructorAuthUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedCourse$instructorAuthUser();
}

class _CourseImpl extends Course {
  _CourseImpl({
    _is.UuidValue? id,
    required String code,
    required String title,
    String? description,
    required _is.UuidValue instructorAuthUserId,
    _iacs.AuthUser? instructorAuthUser,
    required String instructorDisplayName,
    bool? isPublished,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         code: code,
         title: title,
         description: description,
         instructorAuthUserId: instructorAuthUserId,
         instructorAuthUser: instructorAuthUser,
         instructorDisplayName: instructorDisplayName,
         isPublished: isPublished,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Course]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Course copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? code,
    String? title,
    Object? description = _Undefined,
    _is.UuidValue? instructorAuthUserId,
    _iacs.AuthUser? instructorAuthUser =
        const _UndefinedCourse$instructorAuthUser(),
    String? instructorDisplayName,
    bool? isPublished,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Course(
      id: id is _is.UndefinedSentinel ? this.id : id,
      code: code ?? this.code,
      title: title ?? this.title,
      description: description is String? ? description : this.description,
      instructorAuthUserId: instructorAuthUserId ?? this.instructorAuthUserId,
      instructorAuthUser: instructorAuthUser is _is.UndefinedSentinel
          ? this.instructorAuthUser?.copyWith()
          : instructorAuthUser,
      instructorDisplayName:
          instructorDisplayName ?? this.instructorDisplayName,
      isPublished: isPublished ?? this.isPublished,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class CourseUpdateTable extends _is.UpdateTable<CourseTable> {
  CourseUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String? value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> instructorAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.instructorAuthUserId,
    value,
  );

  _is.ColumnValue<String, String> instructorDisplayName(String value) =>
      _is.ColumnValue(
        table.instructorDisplayName,
        value,
      );

  _is.ColumnValue<bool, bool> isPublished(bool value) => _is.ColumnValue(
    table.isPublished,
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
}

class CourseTable extends _is.Table<_is.UuidValue?> {
  CourseTable({super.tableRelation}) : super(tableName: 'course') {
    updateTable = CourseUpdateTable(this);
    code = _is.ColumnString(
      'code',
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
    instructorAuthUserId = _is.ColumnUuid(
      'instructorAuthUserId',
      this,
    );
    instructorDisplayName = _is.ColumnString(
      'instructorDisplayName',
      this,
    );
    isPublished = _is.ColumnBool(
      'isPublished',
      this,
      hasDefault: true,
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
  }

  late final CourseUpdateTable updateTable;

  /// Normalized uppercase unique course code (e.g. "CS101").
  late final _is.ColumnString code;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnUuid instructorAuthUserId;

  /// The teacher [AuthUser] who owns and manages this course.
  _iacs.AuthUserTable? _instructorAuthUser;

  /// Public display name shown to students without exposing auth IDs or emails.
  late final _is.ColumnString instructorDisplayName;

  late final _is.ColumnBool isPublished;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _iacs.AuthUserTable get instructorAuthUser {
    if (_instructorAuthUser != null) return _instructorAuthUser!;
    _instructorAuthUser = _is.createRelationTable(
      relationFieldName: 'instructorAuthUser',
      field: Course.t.instructorAuthUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _instructorAuthUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    code,
    title,
    description,
    instructorAuthUserId,
    instructorDisplayName,
    isPublished,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'instructorAuthUser') {
      return instructorAuthUser;
    }
    return null;
  }
}

class CourseInclude extends _is.IncludeObject {
  CourseInclude._({_iacs.AuthUserInclude? instructorAuthUser}) {
    _instructorAuthUser = instructorAuthUser;
  }

  _iacs.AuthUserInclude? _instructorAuthUser;

  @override
  Map<String, _is.Include?> get includes => {
    'instructorAuthUser': _instructorAuthUser,
  };

  @override
  _is.Table<_is.UuidValue?> get table => Course.t;
}

class CourseIncludeList extends _is.IncludeList {
  CourseIncludeList._({
    _is.WhereExpressionBuilder<CourseTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Course.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Course.t;
}

class CourseRepository {
  const CourseRepository._();

  final attachRow = const CourseAttachRowRepository._();

  /// Returns a list of [Course]s matching the given query parameters.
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
  Future<List<Course>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CourseTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CourseTable>? orderBy,
    _is.OrderByListBuilder<CourseTable>? orderByList,
    _is.Transaction? transaction,
    CourseInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Course>(
      where: where?.call(Course.t),
      orderBy: orderBy?.call(Course.t),
      orderByList: orderByList?.call(Course.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Course]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Course.t`.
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
  _ida.Stream<List<Course>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CourseTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CourseTable>? orderBy,
    _is.OrderByListBuilder<CourseTable>? orderByList,
    CourseInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Course>(
      where: where?.call(Course.t),
      orderBy: orderBy?.call(Course.t),
      orderByList: orderByList?.call(Course.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Course] matching the given query parameters.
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
  Future<Course?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CourseTable>? where,
    int? offset,
    _is.OrderByBuilder<CourseTable>? orderBy,
    _is.OrderByListBuilder<CourseTable>? orderByList,
    _is.Transaction? transaction,
    CourseInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Course>(
      where: where?.call(Course.t),
      orderBy: orderBy?.call(Course.t),
      orderByList: orderByList?.call(Course.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Course] by its [id] or null if no such row exists.
  Future<Course?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    CourseInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Course>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Course]s in the list and returns the inserted rows.
  ///
  /// The returned [Course]s will have their `id` fields set.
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
  Future<List<Course>> insert(
    _is.DatabaseSession session,
    List<Course> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Course>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Course] and returns the inserted row.
  ///
  /// The returned [Course] will have its `id` field set.
  Future<Course> insertRow(
    _is.DatabaseSession session,
    Course row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Course>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Course]s in the list and returns the resulting rows.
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
  /// The returned [Course]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Course>> upsert(
    _is.DatabaseSession session,
    List<Course> rows, {
    required _is.ColumnSelections<CourseTable> conflictColumns,
    _is.ColumnSelections<CourseTable>? updateColumns,
    _is.WhereExpressionBuilder<CourseTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Course>(
      rows,
      conflictColumns: conflictColumns(Course.t),
      updateColumns: updateColumns?.call(Course.t),
      updateWhere: updateWhere?.call(Course.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Course] and returns the resulting row.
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
  /// The returned [Course] will have its `id` field set.
  Future<Course?> upsertRow(
    _is.DatabaseSession session,
    Course row, {
    required _is.ColumnSelections<CourseTable> conflictColumns,
    _is.ColumnSelections<CourseTable>? updateColumns,
    _is.WhereExpressionBuilder<CourseTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Course>(
      row,
      conflictColumns: conflictColumns(Course.t),
      updateColumns: updateColumns?.call(Course.t),
      updateWhere: updateWhere?.call(Course.t),
      transaction: transaction,
    );
  }

  /// Updates all [Course]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Course>> update(
    _is.DatabaseSession session,
    List<Course> rows, {
    _is.ColumnSelections<CourseTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Course>(
      rows,
      columns: columns?.call(Course.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Course]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Course> updateRow(
    _is.DatabaseSession session,
    Course row, {
    _is.ColumnSelections<CourseTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Course>(
      row,
      columns: columns?.call(Course.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Course] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Course?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<CourseUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Course>(
      id,
      columnValues: columnValues(Course.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Course]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Course>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CourseUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CourseTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CourseTable>? orderBy,
    _is.OrderByListBuilder<CourseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Course>(
      columnValues: columnValues(Course.t.updateTable),
      where: where(Course.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Course.t),
      orderByList: orderByList?.call(Course.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Course]s in the list and returns the deleted rows.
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
  Future<List<Course>> delete(
    _is.DatabaseSession session,
    List<Course> rows, {
    _is.OrderByBuilder<CourseTable>? orderBy,
    _is.OrderByListBuilder<CourseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Course>(
      rows,
      orderBy: orderBy?.call(Course.t),
      orderByList: orderByList?.call(Course.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Course].
  Future<Course> deleteRow(
    _is.DatabaseSession session,
    Course row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Course>(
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
  Future<List<Course>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CourseTable> where,
    _is.OrderByBuilder<CourseTable>? orderBy,
    _is.OrderByListBuilder<CourseTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Course>(
      where: where(Course.t),
      orderBy: orderBy?.call(Course.t),
      orderByList: orderByList?.call(Course.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CourseTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Course>(
      where: where?.call(Course.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Course] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CourseTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Course>(
      where: where(Course.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class CourseAttachRowRepository {
  const CourseAttachRowRepository._();

  /// Creates a relation between the given [Course] and [AuthUser]
  /// by setting the [Course]'s foreign key `instructorAuthUserId` to refer to the [AuthUser].
  Future<void> instructorAuthUser(
    _is.DatabaseSession session,
    Course course,
    _iacs.AuthUser instructorAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (course.id == null) {
      throw ArgumentError.notNull('course.id');
    }
    if (instructorAuthUser.id == null) {
      throw ArgumentError.notNull('instructorAuthUser.id');
    }

    var $course = course.copyWith(instructorAuthUserId: instructorAuthUser.id);
    await session.db.updateRow<Course>(
      $course,
      columns: [Course.t.instructorAuthUserId],
      transaction: transaction,
    );
  }
}
