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
import '../../assessments/models/attempt_status.dart' as _i5ymsah1;
import '../../assessments/models/grading_status.dart' as _i5svbepi;

/// Server-only record of a student's attempt on an [Assessment].
abstract class AssessmentAttempt
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  AssessmentAttempt._({
    this.id,
    required this.assessmentId,
    this.assessment,
    required this.studentAuthUserId,
    this.studentAuthUser,
    _i5ymsah1.AttemptStatus? status,
    _i5svbepi.GradingStatus? gradingStatus,
    DateTime? startedAt,
    this.submittedAt,
    this.totalEarnedMarks,
    this.totalMaxMarks,
    this.percentageScore,
    DateTime? createdAt,
  }) : status = status ?? _i5ymsah1.AttemptStatus.inProgress,
       gradingStatus = gradingStatus ?? _i5svbepi.GradingStatus.pending,
       startedAt = startedAt ?? DateTime.now(),
       createdAt = createdAt ?? DateTime.now();

  factory AssessmentAttempt({
    _is.UuidValue? id,
    required _is.UuidValue assessmentId,
    _i746uw25.Assessment? assessment,
    required _is.UuidValue studentAuthUserId,
    _iacs.AuthUser? studentAuthUser,
    _i5ymsah1.AttemptStatus? status,
    _i5svbepi.GradingStatus? gradingStatus,
    DateTime? startedAt,
    DateTime? submittedAt,
    double? totalEarnedMarks,
    double? totalMaxMarks,
    double? percentageScore,
    DateTime? createdAt,
  }) = _AssessmentAttemptImpl;

  factory AssessmentAttempt.fromJson(Map<String, dynamic> jsonSerialization) {
    return AssessmentAttempt(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      assessmentId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['assessmentId'],
      ),
      assessment: jsonSerialization['assessment'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i746uw25.Assessment>(
              jsonSerialization['assessment'],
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
          : _i5ymsah1.AttemptStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      gradingStatus: jsonSerialization['gradingStatus'] == null
          ? null
          : _i5svbepi.GradingStatus.fromJson(
              (jsonSerialization['gradingStatus'] as String),
            ),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      submittedAt: jsonSerialization['submittedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
      totalEarnedMarks: (jsonSerialization['totalEarnedMarks'] as num?)
          ?.toDouble(),
      totalMaxMarks: (jsonSerialization['totalMaxMarks'] as num?)?.toDouble(),
      percentageScore: (jsonSerialization['percentageScore'] as num?)
          ?.toDouble(),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = AssessmentAttemptTable();

  static const db = AssessmentAttemptRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue assessmentId;

  _i746uw25.Assessment? assessment;

  _is.UuidValue studentAuthUserId;

  _iacs.AuthUser? studentAuthUser;

  _i5ymsah1.AttemptStatus status;

  _i5svbepi.GradingStatus gradingStatus;

  DateTime startedAt;

  DateTime? submittedAt;

  double? totalEarnedMarks;

  double? totalMaxMarks;

  double? percentageScore;

  DateTime createdAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [AssessmentAttempt]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AssessmentAttempt copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? assessmentId,
    _i746uw25.Assessment? assessment =
        const _UndefinedAssessmentAttempt$assessment(),
    _is.UuidValue? studentAuthUserId,
    _iacs.AuthUser? studentAuthUser =
        const _UndefinedAssessmentAttempt$studentAuthUser(),
    _i5ymsah1.AttemptStatus? status,
    _i5svbepi.GradingStatus? gradingStatus,
    DateTime? startedAt,
    DateTime? submittedAt = const _is.$UndefinedDateTime(),
    double? totalEarnedMarks,
    double? totalMaxMarks,
    double? percentageScore,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssessmentAttempt',
      if (id != null) 'id': id?.toJson(),
      'assessmentId': assessmentId.toJson(),
      if (assessment != null) 'assessment': assessment?.toJson(),
      'studentAuthUserId': studentAuthUserId.toJson(),
      if (studentAuthUser != null) 'studentAuthUser': studentAuthUser?.toJson(),
      'status': status.toJson(),
      'gradingStatus': gradingStatus.toJson(),
      'startedAt': startedAt.toJson(),
      if (submittedAt != null) 'submittedAt': submittedAt?.toJson(),
      if (totalEarnedMarks != null) 'totalEarnedMarks': totalEarnedMarks,
      if (totalMaxMarks != null) 'totalMaxMarks': totalMaxMarks,
      if (percentageScore != null) 'percentageScore': percentageScore,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static AssessmentAttemptInclude include({
    _i746uw25.AssessmentInclude? assessment,
    _iacs.AuthUserInclude? studentAuthUser,
  }) {
    return AssessmentAttemptInclude._(
      assessment: assessment,
      studentAuthUser: studentAuthUser,
    );
  }

  static AssessmentAttemptIncludeList includeList({
    _is.WhereExpressionBuilder<AssessmentAttemptTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssessmentAttemptTable>? orderBy,
    _is.OrderByListBuilder<AssessmentAttemptTable>? orderByList,
    AssessmentAttemptInclude? include,
  }) {
    return AssessmentAttemptIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AssessmentAttempt.t),
      orderByList: orderByList?.call(AssessmentAttempt.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedAssessmentAttempt$assessment extends _is.UndefinedSentinel
    implements _i746uw25.Assessment {
  const _UndefinedAssessmentAttempt$assessment();
}

class _UndefinedAssessmentAttempt$studentAuthUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedAssessmentAttempt$studentAuthUser();
}

class _AssessmentAttemptImpl extends AssessmentAttempt {
  _AssessmentAttemptImpl({
    _is.UuidValue? id,
    required _is.UuidValue assessmentId,
    _i746uw25.Assessment? assessment,
    required _is.UuidValue studentAuthUserId,
    _iacs.AuthUser? studentAuthUser,
    _i5ymsah1.AttemptStatus? status,
    _i5svbepi.GradingStatus? gradingStatus,
    DateTime? startedAt,
    DateTime? submittedAt,
    double? totalEarnedMarks,
    double? totalMaxMarks,
    double? percentageScore,
    DateTime? createdAt,
  }) : super._(
         id: id,
         assessmentId: assessmentId,
         assessment: assessment,
         studentAuthUserId: studentAuthUserId,
         studentAuthUser: studentAuthUser,
         status: status,
         gradingStatus: gradingStatus,
         startedAt: startedAt,
         submittedAt: submittedAt,
         totalEarnedMarks: totalEarnedMarks,
         totalMaxMarks: totalMaxMarks,
         percentageScore: percentageScore,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AssessmentAttempt]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AssessmentAttempt copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? assessmentId,
    _i746uw25.Assessment? assessment =
        const _UndefinedAssessmentAttempt$assessment(),
    _is.UuidValue? studentAuthUserId,
    _iacs.AuthUser? studentAuthUser =
        const _UndefinedAssessmentAttempt$studentAuthUser(),
    _i5ymsah1.AttemptStatus? status,
    _i5svbepi.GradingStatus? gradingStatus,
    DateTime? startedAt,
    DateTime? submittedAt = const _is.$UndefinedDateTime(),
    Object? totalEarnedMarks = _Undefined,
    Object? totalMaxMarks = _Undefined,
    Object? percentageScore = _Undefined,
    DateTime? createdAt,
  }) {
    return AssessmentAttempt(
      id: id is _is.UndefinedSentinel ? this.id : id,
      assessmentId: assessmentId ?? this.assessmentId,
      assessment: assessment is _is.UndefinedSentinel
          ? this.assessment?.copyWith()
          : assessment,
      studentAuthUserId: studentAuthUserId ?? this.studentAuthUserId,
      studentAuthUser: studentAuthUser is _is.UndefinedSentinel
          ? this.studentAuthUser?.copyWith()
          : studentAuthUser,
      status: status ?? this.status,
      gradingStatus: gradingStatus ?? this.gradingStatus,
      startedAt: startedAt ?? this.startedAt,
      submittedAt: submittedAt is _is.UndefinedSentinel
          ? this.submittedAt
          : submittedAt,
      totalEarnedMarks: totalEarnedMarks is double?
          ? totalEarnedMarks
          : this.totalEarnedMarks,
      totalMaxMarks: totalMaxMarks is double?
          ? totalMaxMarks
          : this.totalMaxMarks,
      percentageScore: percentageScore is double?
          ? percentageScore
          : this.percentageScore,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class AssessmentAttemptUpdateTable
    extends _is.UpdateTable<AssessmentAttemptTable> {
  AssessmentAttemptUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> assessmentId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.assessmentId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> studentAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.studentAuthUserId,
    value,
  );

  _is.ColumnValue<_i5ymsah1.AttemptStatus, _i5ymsah1.AttemptStatus> status(
    _i5ymsah1.AttemptStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<_i5svbepi.GradingStatus, _i5svbepi.GradingStatus>
  gradingStatus(_i5svbepi.GradingStatus value) => _is.ColumnValue(
    table.gradingStatus,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime value) =>
      _is.ColumnValue(
        table.startedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> submittedAt(DateTime? value) =>
      _is.ColumnValue(
        table.submittedAt,
        value,
      );

  _is.ColumnValue<double, double> totalEarnedMarks(double? value) =>
      _is.ColumnValue(
        table.totalEarnedMarks,
        value,
      );

  _is.ColumnValue<double, double> totalMaxMarks(double? value) =>
      _is.ColumnValue(
        table.totalMaxMarks,
        value,
      );

  _is.ColumnValue<double, double> percentageScore(double? value) =>
      _is.ColumnValue(
        table.percentageScore,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class AssessmentAttemptTable extends _is.Table<_is.UuidValue?> {
  AssessmentAttemptTable({super.tableRelation})
    : super(tableName: 'assessment_attempt') {
    updateTable = AssessmentAttemptUpdateTable(this);
    assessmentId = _is.ColumnUuid(
      'assessmentId',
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
    gradingStatus = _is.ColumnEnum(
      'gradingStatus',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    startedAt = _is.ColumnDateTime(
      'startedAt',
      this,
      hasDefault: true,
    );
    submittedAt = _is.ColumnDateTime(
      'submittedAt',
      this,
    );
    totalEarnedMarks = _is.ColumnDouble(
      'totalEarnedMarks',
      this,
    );
    totalMaxMarks = _is.ColumnDouble(
      'totalMaxMarks',
      this,
    );
    percentageScore = _is.ColumnDouble(
      'percentageScore',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final AssessmentAttemptUpdateTable updateTable;

  late final _is.ColumnUuid assessmentId;

  _i746uw25.AssessmentTable? _assessment;

  late final _is.ColumnUuid studentAuthUserId;

  _iacs.AuthUserTable? _studentAuthUser;

  late final _is.ColumnEnum<_i5ymsah1.AttemptStatus> status;

  late final _is.ColumnEnum<_i5svbepi.GradingStatus> gradingStatus;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime submittedAt;

  late final _is.ColumnDouble totalEarnedMarks;

  late final _is.ColumnDouble totalMaxMarks;

  late final _is.ColumnDouble percentageScore;

  late final _is.ColumnDateTime createdAt;

  _i746uw25.AssessmentTable get assessment {
    if (_assessment != null) return _assessment!;
    _assessment = _is.createRelationTable(
      relationFieldName: 'assessment',
      field: AssessmentAttempt.t.assessmentId,
      foreignField: _i746uw25.Assessment.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i746uw25.AssessmentTable(tableRelation: foreignTableRelation),
    );
    return _assessment!;
  }

  _iacs.AuthUserTable get studentAuthUser {
    if (_studentAuthUser != null) return _studentAuthUser!;
    _studentAuthUser = _is.createRelationTable(
      relationFieldName: 'studentAuthUser',
      field: AssessmentAttempt.t.studentAuthUserId,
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
    assessmentId,
    studentAuthUserId,
    status,
    gradingStatus,
    startedAt,
    submittedAt,
    totalEarnedMarks,
    totalMaxMarks,
    percentageScore,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'assessment') {
      return assessment;
    }
    if (relationField == 'studentAuthUser') {
      return studentAuthUser;
    }
    return null;
  }
}

class AssessmentAttemptInclude extends _is.IncludeObject {
  AssessmentAttemptInclude._({
    _i746uw25.AssessmentInclude? assessment,
    _iacs.AuthUserInclude? studentAuthUser,
  }) {
    _assessment = assessment;
    _studentAuthUser = studentAuthUser;
  }

  _i746uw25.AssessmentInclude? _assessment;

  _iacs.AuthUserInclude? _studentAuthUser;

  @override
  Map<String, _is.Include?> get includes => {
    'assessment': _assessment,
    'studentAuthUser': _studentAuthUser,
  };

  @override
  _is.Table<_is.UuidValue?> get table => AssessmentAttempt.t;
}

class AssessmentAttemptIncludeList extends _is.IncludeList {
  AssessmentAttemptIncludeList._({
    _is.WhereExpressionBuilder<AssessmentAttemptTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AssessmentAttempt.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => AssessmentAttempt.t;
}

class AssessmentAttemptRepository {
  const AssessmentAttemptRepository._();

  final attachRow = const AssessmentAttemptAttachRowRepository._();

  /// Returns a list of [AssessmentAttempt]s matching the given query parameters.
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
  Future<List<AssessmentAttempt>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssessmentAttemptTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssessmentAttemptTable>? orderBy,
    _is.OrderByListBuilder<AssessmentAttemptTable>? orderByList,
    _is.Transaction? transaction,
    AssessmentAttemptInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AssessmentAttempt>(
      where: where?.call(AssessmentAttempt.t),
      orderBy: orderBy?.call(AssessmentAttempt.t),
      orderByList: orderByList?.call(AssessmentAttempt.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AssessmentAttempt]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AssessmentAttempt.t`.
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
  _ida.Stream<List<AssessmentAttempt>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssessmentAttemptTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssessmentAttemptTable>? orderBy,
    _is.OrderByListBuilder<AssessmentAttemptTable>? orderByList,
    AssessmentAttemptInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AssessmentAttempt>(
      where: where?.call(AssessmentAttempt.t),
      orderBy: orderBy?.call(AssessmentAttempt.t),
      orderByList: orderByList?.call(AssessmentAttempt.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AssessmentAttempt] matching the given query parameters.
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
  Future<AssessmentAttempt?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssessmentAttemptTable>? where,
    int? offset,
    _is.OrderByBuilder<AssessmentAttemptTable>? orderBy,
    _is.OrderByListBuilder<AssessmentAttemptTable>? orderByList,
    _is.Transaction? transaction,
    AssessmentAttemptInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AssessmentAttempt>(
      where: where?.call(AssessmentAttempt.t),
      orderBy: orderBy?.call(AssessmentAttempt.t),
      orderByList: orderByList?.call(AssessmentAttempt.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AssessmentAttempt] by its [id] or null if no such row exists.
  Future<AssessmentAttempt?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    AssessmentAttemptInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AssessmentAttempt>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AssessmentAttempt]s in the list and returns the inserted rows.
  ///
  /// The returned [AssessmentAttempt]s will have their `id` fields set.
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
  Future<List<AssessmentAttempt>> insert(
    _is.DatabaseSession session,
    List<AssessmentAttempt> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AssessmentAttempt>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AssessmentAttempt] and returns the inserted row.
  ///
  /// The returned [AssessmentAttempt] will have its `id` field set.
  Future<AssessmentAttempt> insertRow(
    _is.DatabaseSession session,
    AssessmentAttempt row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AssessmentAttempt>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AssessmentAttempt]s in the list and returns the resulting rows.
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
  /// The returned [AssessmentAttempt]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AssessmentAttempt>> upsert(
    _is.DatabaseSession session,
    List<AssessmentAttempt> rows, {
    required _is.ColumnSelections<AssessmentAttemptTable> conflictColumns,
    _is.ColumnSelections<AssessmentAttemptTable>? updateColumns,
    _is.WhereExpressionBuilder<AssessmentAttemptTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AssessmentAttempt>(
      rows,
      conflictColumns: conflictColumns(AssessmentAttempt.t),
      updateColumns: updateColumns?.call(AssessmentAttempt.t),
      updateWhere: updateWhere?.call(AssessmentAttempt.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AssessmentAttempt] and returns the resulting row.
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
  /// The returned [AssessmentAttempt] will have its `id` field set.
  Future<AssessmentAttempt?> upsertRow(
    _is.DatabaseSession session,
    AssessmentAttempt row, {
    required _is.ColumnSelections<AssessmentAttemptTable> conflictColumns,
    _is.ColumnSelections<AssessmentAttemptTable>? updateColumns,
    _is.WhereExpressionBuilder<AssessmentAttemptTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AssessmentAttempt>(
      row,
      conflictColumns: conflictColumns(AssessmentAttempt.t),
      updateColumns: updateColumns?.call(AssessmentAttempt.t),
      updateWhere: updateWhere?.call(AssessmentAttempt.t),
      transaction: transaction,
    );
  }

  /// Updates all [AssessmentAttempt]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AssessmentAttempt>> update(
    _is.DatabaseSession session,
    List<AssessmentAttempt> rows, {
    _is.ColumnSelections<AssessmentAttemptTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AssessmentAttempt>(
      rows,
      columns: columns?.call(AssessmentAttempt.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AssessmentAttempt]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AssessmentAttempt> updateRow(
    _is.DatabaseSession session,
    AssessmentAttempt row, {
    _is.ColumnSelections<AssessmentAttemptTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AssessmentAttempt>(
      row,
      columns: columns?.call(AssessmentAttempt.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AssessmentAttempt] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AssessmentAttempt?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<AssessmentAttemptUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AssessmentAttempt>(
      id,
      columnValues: columnValues(AssessmentAttempt.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AssessmentAttempt]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AssessmentAttempt>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AssessmentAttemptUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<AssessmentAttemptTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssessmentAttemptTable>? orderBy,
    _is.OrderByListBuilder<AssessmentAttemptTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AssessmentAttempt>(
      columnValues: columnValues(AssessmentAttempt.t.updateTable),
      where: where(AssessmentAttempt.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AssessmentAttempt.t),
      orderByList: orderByList?.call(AssessmentAttempt.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AssessmentAttempt]s in the list and returns the deleted rows.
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
  Future<List<AssessmentAttempt>> delete(
    _is.DatabaseSession session,
    List<AssessmentAttempt> rows, {
    _is.OrderByBuilder<AssessmentAttemptTable>? orderBy,
    _is.OrderByListBuilder<AssessmentAttemptTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AssessmentAttempt>(
      rows,
      orderBy: orderBy?.call(AssessmentAttempt.t),
      orderByList: orderByList?.call(AssessmentAttempt.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AssessmentAttempt].
  Future<AssessmentAttempt> deleteRow(
    _is.DatabaseSession session,
    AssessmentAttempt row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AssessmentAttempt>(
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
  Future<List<AssessmentAttempt>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AssessmentAttemptTable> where,
    _is.OrderByBuilder<AssessmentAttemptTable>? orderBy,
    _is.OrderByListBuilder<AssessmentAttemptTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AssessmentAttempt>(
      where: where(AssessmentAttempt.t),
      orderBy: orderBy?.call(AssessmentAttempt.t),
      orderByList: orderByList?.call(AssessmentAttempt.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssessmentAttemptTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AssessmentAttempt>(
      where: where?.call(AssessmentAttempt.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AssessmentAttempt] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AssessmentAttemptTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AssessmentAttempt>(
      where: where(AssessmentAttempt.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class AssessmentAttemptAttachRowRepository {
  const AssessmentAttemptAttachRowRepository._();

  /// Creates a relation between the given [AssessmentAttempt] and [Assessment]
  /// by setting the [AssessmentAttempt]'s foreign key `assessmentId` to refer to the [Assessment].
  Future<void> assessment(
    _is.DatabaseSession session,
    AssessmentAttempt assessmentAttempt,
    _i746uw25.Assessment assessment, {
    _is.Transaction? transaction,
  }) async {
    if (assessmentAttempt.id == null) {
      throw ArgumentError.notNull('assessmentAttempt.id');
    }
    if (assessment.id == null) {
      throw ArgumentError.notNull('assessment.id');
    }

    var $assessmentAttempt = assessmentAttempt.copyWith(
      assessmentId: assessment.id,
    );
    await session.db.updateRow<AssessmentAttempt>(
      $assessmentAttempt,
      columns: [AssessmentAttempt.t.assessmentId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [AssessmentAttempt] and [AuthUser]
  /// by setting the [AssessmentAttempt]'s foreign key `studentAuthUserId` to refer to the [AuthUser].
  Future<void> studentAuthUser(
    _is.DatabaseSession session,
    AssessmentAttempt assessmentAttempt,
    _iacs.AuthUser studentAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (assessmentAttempt.id == null) {
      throw ArgumentError.notNull('assessmentAttempt.id');
    }
    if (studentAuthUser.id == null) {
      throw ArgumentError.notNull('studentAuthUser.id');
    }

    var $assessmentAttempt = assessmentAttempt.copyWith(
      studentAuthUserId: studentAuthUser.id,
    );
    await session.db.updateRow<AssessmentAttempt>(
      $assessmentAttempt,
      columns: [AssessmentAttempt.t.studentAuthUserId],
      transaction: transaction,
    );
  }
}
