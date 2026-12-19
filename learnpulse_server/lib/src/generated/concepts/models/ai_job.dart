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
import '../../concepts/models/ai_job_status.dart' as _ir468dvw;
import '../../courses/models/course.dart' as _ihz1wd4b;
import '../../documents/models/course_document.dart' as _i9xh86za;

/// Server-only tracking record for asynchronous AI extraction jobs.
abstract class AiJob
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  AiJob._({
    this.id,
    required this.courseId,
    this.course,
    this.documentId,
    this.document,
    required this.jobType,
    required this.idempotencyKey,
    _ir468dvw.AiJobStatus? status,
    int? attemptCount,
    this.errorCode,
    this.errorMessage,
    this.startedAt,
    this.completedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _ir468dvw.AiJobStatus.pending,
       attemptCount = attemptCount ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory AiJob({
    _is.UuidValue? id,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    _is.UuidValue? documentId,
    _i9xh86za.CourseDocument? document,
    required String jobType,
    required String idempotencyKey,
    _ir468dvw.AiJobStatus? status,
    int? attemptCount,
    String? errorCode,
    String? errorMessage,
    DateTime? startedAt,
    DateTime? completedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _AiJobImpl;

  factory AiJob.fromJson(Map<String, dynamic> jsonSerialization) {
    return AiJob(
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
      documentId: jsonSerialization['documentId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['documentId'],
            ),
      document: jsonSerialization['document'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i9xh86za.CourseDocument>(
              jsonSerialization['document'],
            ),
      jobType: jsonSerialization['jobType'] as String,
      idempotencyKey: jsonSerialization['idempotencyKey'] as String,
      status: jsonSerialization['status'] == null
          ? null
          : _ir468dvw.AiJobStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      attemptCount: jsonSerialization['attemptCount'] as int?,
      errorCode: jsonSerialization['errorCode'] as String?,
      errorMessage: jsonSerialization['errorMessage'] as String?,
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = AiJobTable();

  static const db = AiJobRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue courseId;

  _ihz1wd4b.Course? course;

  _is.UuidValue? documentId;

  _i9xh86za.CourseDocument? document;

  String jobType;

  String idempotencyKey;

  _ir468dvw.AiJobStatus status;

  int attemptCount;

  String? errorCode;

  String? errorMessage;

  DateTime? startedAt;

  DateTime? completedAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [AiJob]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AiJob copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedAiJob$course(),
    _is.UuidValue? documentId = const _is.$UndefinedUuidValue(),
    _i9xh86za.CourseDocument? document = const _UndefinedAiJob$document(),
    String? jobType,
    String? idempotencyKey,
    _ir468dvw.AiJobStatus? status,
    int? attemptCount,
    String? errorCode,
    String? errorMessage,
    DateTime? startedAt = const _is.$UndefinedDateTime(),
    DateTime? completedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AiJob',
      if (id != null) 'id': id?.toJson(),
      'courseId': courseId.toJson(),
      if (course != null) 'course': course?.toJson(),
      if (documentId != null) 'documentId': documentId?.toJson(),
      if (document != null) 'document': document?.toJson(),
      'jobType': jobType,
      'idempotencyKey': idempotencyKey,
      'status': status.toJson(),
      'attemptCount': attemptCount,
      if (errorCode != null) 'errorCode': errorCode,
      if (errorMessage != null) 'errorMessage': errorMessage,
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static AiJobInclude include({
    _ihz1wd4b.CourseInclude? course,
    _i9xh86za.CourseDocumentInclude? document,
  }) {
    return AiJobInclude._(
      course: course,
      document: document,
    );
  }

  static AiJobIncludeList includeList({
    _is.WhereExpressionBuilder<AiJobTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AiJobTable>? orderBy,
    _is.OrderByListBuilder<AiJobTable>? orderByList,
    AiJobInclude? include,
  }) {
    return AiJobIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AiJob.t),
      orderByList: orderByList?.call(AiJob.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedAiJob$course extends _is.UndefinedSentinel
    implements _ihz1wd4b.Course {
  const _UndefinedAiJob$course();
}

class _UndefinedAiJob$document extends _is.UndefinedSentinel
    implements _i9xh86za.CourseDocument {
  const _UndefinedAiJob$document();
}

class _AiJobImpl extends AiJob {
  _AiJobImpl({
    _is.UuidValue? id,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    _is.UuidValue? documentId,
    _i9xh86za.CourseDocument? document,
    required String jobType,
    required String idempotencyKey,
    _ir468dvw.AiJobStatus? status,
    int? attemptCount,
    String? errorCode,
    String? errorMessage,
    DateTime? startedAt,
    DateTime? completedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         courseId: courseId,
         course: course,
         documentId: documentId,
         document: document,
         jobType: jobType,
         idempotencyKey: idempotencyKey,
         status: status,
         attemptCount: attemptCount,
         errorCode: errorCode,
         errorMessage: errorMessage,
         startedAt: startedAt,
         completedAt: completedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [AiJob]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AiJob copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedAiJob$course(),
    _is.UuidValue? documentId = const _is.$UndefinedUuidValue(),
    _i9xh86za.CourseDocument? document = const _UndefinedAiJob$document(),
    String? jobType,
    String? idempotencyKey,
    _ir468dvw.AiJobStatus? status,
    int? attemptCount,
    Object? errorCode = _Undefined,
    Object? errorMessage = _Undefined,
    DateTime? startedAt = const _is.$UndefinedDateTime(),
    DateTime? completedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AiJob(
      id: id is _is.UndefinedSentinel ? this.id : id,
      courseId: courseId ?? this.courseId,
      course: course is _is.UndefinedSentinel
          ? this.course?.copyWith()
          : course,
      documentId: documentId is _is.UndefinedSentinel
          ? this.documentId
          : documentId,
      document: document is _is.UndefinedSentinel
          ? this.document?.copyWith()
          : document,
      jobType: jobType ?? this.jobType,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      status: status ?? this.status,
      attemptCount: attemptCount ?? this.attemptCount,
      errorCode: errorCode is String? ? errorCode : this.errorCode,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
      startedAt: startedAt is _is.UndefinedSentinel
          ? this.startedAt
          : startedAt,
      completedAt: completedAt is _is.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class AiJobUpdateTable extends _is.UpdateTable<AiJobTable> {
  AiJobUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> courseId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.courseId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> documentId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.documentId,
    value,
  );

  _is.ColumnValue<String, String> jobType(String value) => _is.ColumnValue(
    table.jobType,
    value,
  );

  _is.ColumnValue<String, String> idempotencyKey(String value) =>
      _is.ColumnValue(
        table.idempotencyKey,
        value,
      );

  _is.ColumnValue<_ir468dvw.AiJobStatus, _ir468dvw.AiJobStatus> status(
    _ir468dvw.AiJobStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> attemptCount(int value) => _is.ColumnValue(
    table.attemptCount,
    value,
  );

  _is.ColumnValue<String, String> errorCode(String? value) => _is.ColumnValue(
    table.errorCode,
    value,
  );

  _is.ColumnValue<String, String> errorMessage(String? value) =>
      _is.ColumnValue(
        table.errorMessage,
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

class AiJobTable extends _is.Table<_is.UuidValue?> {
  AiJobTable({super.tableRelation}) : super(tableName: 'ai_job') {
    updateTable = AiJobUpdateTable(this);
    courseId = _is.ColumnUuid(
      'courseId',
      this,
    );
    documentId = _is.ColumnUuid(
      'documentId',
      this,
    );
    jobType = _is.ColumnString(
      'jobType',
      this,
    );
    idempotencyKey = _is.ColumnString(
      'idempotencyKey',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    attemptCount = _is.ColumnInt(
      'attemptCount',
      this,
      hasDefault: true,
    );
    errorCode = _is.ColumnString(
      'errorCode',
      this,
    );
    errorMessage = _is.ColumnString(
      'errorMessage',
      this,
    );
    startedAt = _is.ColumnDateTime(
      'startedAt',
      this,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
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
  }

  late final AiJobUpdateTable updateTable;

  late final _is.ColumnUuid courseId;

  _ihz1wd4b.CourseTable? _course;

  late final _is.ColumnUuid documentId;

  _i9xh86za.CourseDocumentTable? _document;

  late final _is.ColumnString jobType;

  late final _is.ColumnString idempotencyKey;

  late final _is.ColumnEnum<_ir468dvw.AiJobStatus> status;

  late final _is.ColumnInt attemptCount;

  late final _is.ColumnString errorCode;

  late final _is.ColumnString errorMessage;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime completedAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ihz1wd4b.CourseTable get course {
    if (_course != null) return _course!;
    _course = _is.createRelationTable(
      relationFieldName: 'course',
      field: AiJob.t.courseId,
      foreignField: _ihz1wd4b.Course.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ihz1wd4b.CourseTable(tableRelation: foreignTableRelation),
    );
    return _course!;
  }

  _i9xh86za.CourseDocumentTable get document {
    if (_document != null) return _document!;
    _document = _is.createRelationTable(
      relationFieldName: 'document',
      field: AiJob.t.documentId,
      foreignField: _i9xh86za.CourseDocument.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i9xh86za.CourseDocumentTable(tableRelation: foreignTableRelation),
    );
    return _document!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    courseId,
    documentId,
    jobType,
    idempotencyKey,
    status,
    attemptCount,
    errorCode,
    errorMessage,
    startedAt,
    completedAt,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'course') {
      return course;
    }
    if (relationField == 'document') {
      return document;
    }
    return null;
  }
}

class AiJobInclude extends _is.IncludeObject {
  AiJobInclude._({
    _ihz1wd4b.CourseInclude? course,
    _i9xh86za.CourseDocumentInclude? document,
  }) {
    _course = course;
    _document = document;
  }

  _ihz1wd4b.CourseInclude? _course;

  _i9xh86za.CourseDocumentInclude? _document;

  @override
  Map<String, _is.Include?> get includes => {
    'course': _course,
    'document': _document,
  };

  @override
  _is.Table<_is.UuidValue?> get table => AiJob.t;
}

class AiJobIncludeList extends _is.IncludeList {
  AiJobIncludeList._({
    _is.WhereExpressionBuilder<AiJobTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AiJob.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => AiJob.t;
}

class AiJobRepository {
  const AiJobRepository._();

  final attachRow = const AiJobAttachRowRepository._();

  final detachRow = const AiJobDetachRowRepository._();

  /// Returns a list of [AiJob]s matching the given query parameters.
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
  Future<List<AiJob>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AiJobTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AiJobTable>? orderBy,
    _is.OrderByListBuilder<AiJobTable>? orderByList,
    _is.Transaction? transaction,
    AiJobInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AiJob>(
      where: where?.call(AiJob.t),
      orderBy: orderBy?.call(AiJob.t),
      orderByList: orderByList?.call(AiJob.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AiJob]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AiJob.t`.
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
  _ida.Stream<List<AiJob>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AiJobTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AiJobTable>? orderBy,
    _is.OrderByListBuilder<AiJobTable>? orderByList,
    AiJobInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AiJob>(
      where: where?.call(AiJob.t),
      orderBy: orderBy?.call(AiJob.t),
      orderByList: orderByList?.call(AiJob.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AiJob] matching the given query parameters.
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
  Future<AiJob?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AiJobTable>? where,
    int? offset,
    _is.OrderByBuilder<AiJobTable>? orderBy,
    _is.OrderByListBuilder<AiJobTable>? orderByList,
    _is.Transaction? transaction,
    AiJobInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AiJob>(
      where: where?.call(AiJob.t),
      orderBy: orderBy?.call(AiJob.t),
      orderByList: orderByList?.call(AiJob.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AiJob] by its [id] or null if no such row exists.
  Future<AiJob?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    AiJobInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AiJob>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AiJob]s in the list and returns the inserted rows.
  ///
  /// The returned [AiJob]s will have their `id` fields set.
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
  Future<List<AiJob>> insert(
    _is.DatabaseSession session,
    List<AiJob> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AiJob>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AiJob] and returns the inserted row.
  ///
  /// The returned [AiJob] will have its `id` field set.
  Future<AiJob> insertRow(
    _is.DatabaseSession session,
    AiJob row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AiJob>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AiJob]s in the list and returns the resulting rows.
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
  /// The returned [AiJob]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AiJob>> upsert(
    _is.DatabaseSession session,
    List<AiJob> rows, {
    required _is.ColumnSelections<AiJobTable> conflictColumns,
    _is.ColumnSelections<AiJobTable>? updateColumns,
    _is.WhereExpressionBuilder<AiJobTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AiJob>(
      rows,
      conflictColumns: conflictColumns(AiJob.t),
      updateColumns: updateColumns?.call(AiJob.t),
      updateWhere: updateWhere?.call(AiJob.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AiJob] and returns the resulting row.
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
  /// The returned [AiJob] will have its `id` field set.
  Future<AiJob?> upsertRow(
    _is.DatabaseSession session,
    AiJob row, {
    required _is.ColumnSelections<AiJobTable> conflictColumns,
    _is.ColumnSelections<AiJobTable>? updateColumns,
    _is.WhereExpressionBuilder<AiJobTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AiJob>(
      row,
      conflictColumns: conflictColumns(AiJob.t),
      updateColumns: updateColumns?.call(AiJob.t),
      updateWhere: updateWhere?.call(AiJob.t),
      transaction: transaction,
    );
  }

  /// Updates all [AiJob]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AiJob>> update(
    _is.DatabaseSession session,
    List<AiJob> rows, {
    _is.ColumnSelections<AiJobTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AiJob>(
      rows,
      columns: columns?.call(AiJob.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AiJob]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AiJob> updateRow(
    _is.DatabaseSession session,
    AiJob row, {
    _is.ColumnSelections<AiJobTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AiJob>(
      row,
      columns: columns?.call(AiJob.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AiJob] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AiJob?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<AiJobUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AiJob>(
      id,
      columnValues: columnValues(AiJob.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AiJob]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AiJob>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AiJobUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AiJobTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AiJobTable>? orderBy,
    _is.OrderByListBuilder<AiJobTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AiJob>(
      columnValues: columnValues(AiJob.t.updateTable),
      where: where(AiJob.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AiJob.t),
      orderByList: orderByList?.call(AiJob.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AiJob]s in the list and returns the deleted rows.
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
  Future<List<AiJob>> delete(
    _is.DatabaseSession session,
    List<AiJob> rows, {
    _is.OrderByBuilder<AiJobTable>? orderBy,
    _is.OrderByListBuilder<AiJobTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AiJob>(
      rows,
      orderBy: orderBy?.call(AiJob.t),
      orderByList: orderByList?.call(AiJob.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AiJob].
  Future<AiJob> deleteRow(
    _is.DatabaseSession session,
    AiJob row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AiJob>(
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
  Future<List<AiJob>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AiJobTable> where,
    _is.OrderByBuilder<AiJobTable>? orderBy,
    _is.OrderByListBuilder<AiJobTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AiJob>(
      where: where(AiJob.t),
      orderBy: orderBy?.call(AiJob.t),
      orderByList: orderByList?.call(AiJob.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AiJobTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AiJob>(
      where: where?.call(AiJob.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AiJob] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AiJobTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AiJob>(
      where: where(AiJob.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class AiJobAttachRowRepository {
  const AiJobAttachRowRepository._();

  /// Creates a relation between the given [AiJob] and [Course]
  /// by setting the [AiJob]'s foreign key `courseId` to refer to the [Course].
  Future<void> course(
    _is.DatabaseSession session,
    AiJob aiJob,
    _ihz1wd4b.Course course, {
    _is.Transaction? transaction,
  }) async {
    if (aiJob.id == null) {
      throw ArgumentError.notNull('aiJob.id');
    }
    if (course.id == null) {
      throw ArgumentError.notNull('course.id');
    }

    var $aiJob = aiJob.copyWith(courseId: course.id);
    await session.db.updateRow<AiJob>(
      $aiJob,
      columns: [AiJob.t.courseId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [AiJob] and [CourseDocument]
  /// by setting the [AiJob]'s foreign key `documentId` to refer to the [CourseDocument].
  Future<void> document(
    _is.DatabaseSession session,
    AiJob aiJob,
    _i9xh86za.CourseDocument document, {
    _is.Transaction? transaction,
  }) async {
    if (aiJob.id == null) {
      throw ArgumentError.notNull('aiJob.id');
    }
    if (document.id == null) {
      throw ArgumentError.notNull('document.id');
    }

    var $aiJob = aiJob.copyWith(documentId: document.id);
    await session.db.updateRow<AiJob>(
      $aiJob,
      columns: [AiJob.t.documentId],
      transaction: transaction,
    );
  }
}

class AiJobDetachRowRepository {
  const AiJobDetachRowRepository._();

  /// Detaches the relation between this [AiJob] and the [CourseDocument] set in `document`
  /// by setting the [AiJob]'s foreign key `documentId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> document(
    _is.DatabaseSession session,
    AiJob aiJob, {
    _is.Transaction? transaction,
  }) async {
    if (aiJob.id == null) {
      throw ArgumentError.notNull('aiJob.id');
    }

    var $aiJob = aiJob.copyWith(documentId: null);
    await session.db.updateRow<AiJob>(
      $aiJob,
      columns: [AiJob.t.documentId],
      transaction: transaction,
    );
  }
}
