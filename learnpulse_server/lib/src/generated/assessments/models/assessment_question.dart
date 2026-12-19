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
import '../../assessments/models/assessment.dart' as _i746uw25;
import '../../assessments/models/question.dart' as _ilpxmz7q;

/// Server-only join table linking reusable [Question] rows to an [Assessment].
abstract class AssessmentQuestion
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  AssessmentQuestion._({
    this.id,
    required this.assessmentId,
    this.assessment,
    required this.questionId,
    this.question,
    required this.questionOrder,
    double? marks,
  }) : marks = marks ?? 1.0;

  factory AssessmentQuestion({
    _is.UuidValue? id,
    required _is.UuidValue assessmentId,
    _i746uw25.Assessment? assessment,
    required _is.UuidValue questionId,
    _ilpxmz7q.Question? question,
    required int questionOrder,
    double? marks,
  }) = _AssessmentQuestionImpl;

  factory AssessmentQuestion.fromJson(Map<String, dynamic> jsonSerialization) {
    return AssessmentQuestion(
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
      questionId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['questionId'],
      ),
      question: jsonSerialization['question'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ilpxmz7q.Question>(
              jsonSerialization['question'],
            ),
      questionOrder: jsonSerialization['questionOrder'] as int,
      marks: (jsonSerialization['marks'] as num?)?.toDouble(),
    );
  }

  static final t = AssessmentQuestionTable();

  static const db = AssessmentQuestionRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue assessmentId;

  _i746uw25.Assessment? assessment;

  _is.UuidValue questionId;

  _ilpxmz7q.Question? question;

  int questionOrder;

  double marks;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [AssessmentQuestion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AssessmentQuestion copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? assessmentId,
    _i746uw25.Assessment? assessment =
        const _UndefinedAssessmentQuestion$assessment(),
    _is.UuidValue? questionId,
    _ilpxmz7q.Question? question =
        const _UndefinedAssessmentQuestion$question(),
    int? questionOrder,
    double? marks,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssessmentQuestion',
      if (id != null) 'id': id?.toJson(),
      'assessmentId': assessmentId.toJson(),
      if (assessment != null) 'assessment': assessment?.toJson(),
      'questionId': questionId.toJson(),
      if (question != null) 'question': question?.toJson(),
      'questionOrder': questionOrder,
      'marks': marks,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static AssessmentQuestionInclude include({
    _i746uw25.AssessmentInclude? assessment,
    _ilpxmz7q.QuestionInclude? question,
  }) {
    return AssessmentQuestionInclude._(
      assessment: assessment,
      question: question,
    );
  }

  static AssessmentQuestionIncludeList includeList({
    _is.WhereExpressionBuilder<AssessmentQuestionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssessmentQuestionTable>? orderBy,
    _is.OrderByListBuilder<AssessmentQuestionTable>? orderByList,
    AssessmentQuestionInclude? include,
  }) {
    return AssessmentQuestionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AssessmentQuestion.t),
      orderByList: orderByList?.call(AssessmentQuestion.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedAssessmentQuestion$assessment extends _is.UndefinedSentinel
    implements _i746uw25.Assessment {
  const _UndefinedAssessmentQuestion$assessment();
}

class _UndefinedAssessmentQuestion$question extends _is.UndefinedSentinel
    implements _ilpxmz7q.Question {
  const _UndefinedAssessmentQuestion$question();
}

class _AssessmentQuestionImpl extends AssessmentQuestion {
  _AssessmentQuestionImpl({
    _is.UuidValue? id,
    required _is.UuidValue assessmentId,
    _i746uw25.Assessment? assessment,
    required _is.UuidValue questionId,
    _ilpxmz7q.Question? question,
    required int questionOrder,
    double? marks,
  }) : super._(
         id: id,
         assessmentId: assessmentId,
         assessment: assessment,
         questionId: questionId,
         question: question,
         questionOrder: questionOrder,
         marks: marks,
       );

  /// Returns a shallow copy of this [AssessmentQuestion]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AssessmentQuestion copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? assessmentId,
    _i746uw25.Assessment? assessment =
        const _UndefinedAssessmentQuestion$assessment(),
    _is.UuidValue? questionId,
    _ilpxmz7q.Question? question =
        const _UndefinedAssessmentQuestion$question(),
    int? questionOrder,
    double? marks,
  }) {
    return AssessmentQuestion(
      id: id is _is.UndefinedSentinel ? this.id : id,
      assessmentId: assessmentId ?? this.assessmentId,
      assessment: assessment is _is.UndefinedSentinel
          ? this.assessment?.copyWith()
          : assessment,
      questionId: questionId ?? this.questionId,
      question: question is _is.UndefinedSentinel
          ? this.question?.copyWith()
          : question,
      questionOrder: questionOrder ?? this.questionOrder,
      marks: marks ?? this.marks,
    );
  }
}

class AssessmentQuestionUpdateTable
    extends _is.UpdateTable<AssessmentQuestionTable> {
  AssessmentQuestionUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> assessmentId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.assessmentId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> questionId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.questionId,
    value,
  );

  _is.ColumnValue<int, int> questionOrder(int value) => _is.ColumnValue(
    table.questionOrder,
    value,
  );

  _is.ColumnValue<double, double> marks(double value) => _is.ColumnValue(
    table.marks,
    value,
  );
}

class AssessmentQuestionTable extends _is.Table<_is.UuidValue?> {
  AssessmentQuestionTable({super.tableRelation})
    : super(tableName: 'assessment_question') {
    updateTable = AssessmentQuestionUpdateTable(this);
    assessmentId = _is.ColumnUuid(
      'assessmentId',
      this,
    );
    questionId = _is.ColumnUuid(
      'questionId',
      this,
    );
    questionOrder = _is.ColumnInt(
      'questionOrder',
      this,
    );
    marks = _is.ColumnDouble(
      'marks',
      this,
      hasDefault: true,
    );
  }

  late final AssessmentQuestionUpdateTable updateTable;

  late final _is.ColumnUuid assessmentId;

  _i746uw25.AssessmentTable? _assessment;

  late final _is.ColumnUuid questionId;

  _ilpxmz7q.QuestionTable? _question;

  late final _is.ColumnInt questionOrder;

  late final _is.ColumnDouble marks;

  _i746uw25.AssessmentTable get assessment {
    if (_assessment != null) return _assessment!;
    _assessment = _is.createRelationTable(
      relationFieldName: 'assessment',
      field: AssessmentQuestion.t.assessmentId,
      foreignField: _i746uw25.Assessment.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i746uw25.AssessmentTable(tableRelation: foreignTableRelation),
    );
    return _assessment!;
  }

  _ilpxmz7q.QuestionTable get question {
    if (_question != null) return _question!;
    _question = _is.createRelationTable(
      relationFieldName: 'question',
      field: AssessmentQuestion.t.questionId,
      foreignField: _ilpxmz7q.Question.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ilpxmz7q.QuestionTable(tableRelation: foreignTableRelation),
    );
    return _question!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    assessmentId,
    questionId,
    questionOrder,
    marks,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'assessment') {
      return assessment;
    }
    if (relationField == 'question') {
      return question;
    }
    return null;
  }
}

class AssessmentQuestionInclude extends _is.IncludeObject {
  AssessmentQuestionInclude._({
    _i746uw25.AssessmentInclude? assessment,
    _ilpxmz7q.QuestionInclude? question,
  }) {
    _assessment = assessment;
    _question = question;
  }

  _i746uw25.AssessmentInclude? _assessment;

  _ilpxmz7q.QuestionInclude? _question;

  @override
  Map<String, _is.Include?> get includes => {
    'assessment': _assessment,
    'question': _question,
  };

  @override
  _is.Table<_is.UuidValue?> get table => AssessmentQuestion.t;
}

class AssessmentQuestionIncludeList extends _is.IncludeList {
  AssessmentQuestionIncludeList._({
    _is.WhereExpressionBuilder<AssessmentQuestionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AssessmentQuestion.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => AssessmentQuestion.t;
}

class AssessmentQuestionRepository {
  const AssessmentQuestionRepository._();

  final attachRow = const AssessmentQuestionAttachRowRepository._();

  /// Returns a list of [AssessmentQuestion]s matching the given query parameters.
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
  Future<List<AssessmentQuestion>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssessmentQuestionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssessmentQuestionTable>? orderBy,
    _is.OrderByListBuilder<AssessmentQuestionTable>? orderByList,
    _is.Transaction? transaction,
    AssessmentQuestionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AssessmentQuestion>(
      where: where?.call(AssessmentQuestion.t),
      orderBy: orderBy?.call(AssessmentQuestion.t),
      orderByList: orderByList?.call(AssessmentQuestion.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AssessmentQuestion]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AssessmentQuestion.t`.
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
  _ida.Stream<List<AssessmentQuestion>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssessmentQuestionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssessmentQuestionTable>? orderBy,
    _is.OrderByListBuilder<AssessmentQuestionTable>? orderByList,
    AssessmentQuestionInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AssessmentQuestion>(
      where: where?.call(AssessmentQuestion.t),
      orderBy: orderBy?.call(AssessmentQuestion.t),
      orderByList: orderByList?.call(AssessmentQuestion.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AssessmentQuestion] matching the given query parameters.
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
  Future<AssessmentQuestion?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssessmentQuestionTable>? where,
    int? offset,
    _is.OrderByBuilder<AssessmentQuestionTable>? orderBy,
    _is.OrderByListBuilder<AssessmentQuestionTable>? orderByList,
    _is.Transaction? transaction,
    AssessmentQuestionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AssessmentQuestion>(
      where: where?.call(AssessmentQuestion.t),
      orderBy: orderBy?.call(AssessmentQuestion.t),
      orderByList: orderByList?.call(AssessmentQuestion.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AssessmentQuestion] by its [id] or null if no such row exists.
  Future<AssessmentQuestion?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    AssessmentQuestionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AssessmentQuestion>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AssessmentQuestion]s in the list and returns the inserted rows.
  ///
  /// The returned [AssessmentQuestion]s will have their `id` fields set.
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
  Future<List<AssessmentQuestion>> insert(
    _is.DatabaseSession session,
    List<AssessmentQuestion> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AssessmentQuestion>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AssessmentQuestion] and returns the inserted row.
  ///
  /// The returned [AssessmentQuestion] will have its `id` field set.
  Future<AssessmentQuestion> insertRow(
    _is.DatabaseSession session,
    AssessmentQuestion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AssessmentQuestion>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AssessmentQuestion]s in the list and returns the resulting rows.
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
  /// The returned [AssessmentQuestion]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AssessmentQuestion>> upsert(
    _is.DatabaseSession session,
    List<AssessmentQuestion> rows, {
    required _is.ColumnSelections<AssessmentQuestionTable> conflictColumns,
    _is.ColumnSelections<AssessmentQuestionTable>? updateColumns,
    _is.WhereExpressionBuilder<AssessmentQuestionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AssessmentQuestion>(
      rows,
      conflictColumns: conflictColumns(AssessmentQuestion.t),
      updateColumns: updateColumns?.call(AssessmentQuestion.t),
      updateWhere: updateWhere?.call(AssessmentQuestion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AssessmentQuestion] and returns the resulting row.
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
  /// The returned [AssessmentQuestion] will have its `id` field set.
  Future<AssessmentQuestion?> upsertRow(
    _is.DatabaseSession session,
    AssessmentQuestion row, {
    required _is.ColumnSelections<AssessmentQuestionTable> conflictColumns,
    _is.ColumnSelections<AssessmentQuestionTable>? updateColumns,
    _is.WhereExpressionBuilder<AssessmentQuestionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AssessmentQuestion>(
      row,
      conflictColumns: conflictColumns(AssessmentQuestion.t),
      updateColumns: updateColumns?.call(AssessmentQuestion.t),
      updateWhere: updateWhere?.call(AssessmentQuestion.t),
      transaction: transaction,
    );
  }

  /// Updates all [AssessmentQuestion]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AssessmentQuestion>> update(
    _is.DatabaseSession session,
    List<AssessmentQuestion> rows, {
    _is.ColumnSelections<AssessmentQuestionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AssessmentQuestion>(
      rows,
      columns: columns?.call(AssessmentQuestion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AssessmentQuestion]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AssessmentQuestion> updateRow(
    _is.DatabaseSession session,
    AssessmentQuestion row, {
    _is.ColumnSelections<AssessmentQuestionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AssessmentQuestion>(
      row,
      columns: columns?.call(AssessmentQuestion.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AssessmentQuestion] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AssessmentQuestion?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<AssessmentQuestionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AssessmentQuestion>(
      id,
      columnValues: columnValues(AssessmentQuestion.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AssessmentQuestion]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AssessmentQuestion>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AssessmentQuestionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<AssessmentQuestionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssessmentQuestionTable>? orderBy,
    _is.OrderByListBuilder<AssessmentQuestionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AssessmentQuestion>(
      columnValues: columnValues(AssessmentQuestion.t.updateTable),
      where: where(AssessmentQuestion.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AssessmentQuestion.t),
      orderByList: orderByList?.call(AssessmentQuestion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AssessmentQuestion]s in the list and returns the deleted rows.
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
  Future<List<AssessmentQuestion>> delete(
    _is.DatabaseSession session,
    List<AssessmentQuestion> rows, {
    _is.OrderByBuilder<AssessmentQuestionTable>? orderBy,
    _is.OrderByListBuilder<AssessmentQuestionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AssessmentQuestion>(
      rows,
      orderBy: orderBy?.call(AssessmentQuestion.t),
      orderByList: orderByList?.call(AssessmentQuestion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AssessmentQuestion].
  Future<AssessmentQuestion> deleteRow(
    _is.DatabaseSession session,
    AssessmentQuestion row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AssessmentQuestion>(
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
  Future<List<AssessmentQuestion>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AssessmentQuestionTable> where,
    _is.OrderByBuilder<AssessmentQuestionTable>? orderBy,
    _is.OrderByListBuilder<AssessmentQuestionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AssessmentQuestion>(
      where: where(AssessmentQuestion.t),
      orderBy: orderBy?.call(AssessmentQuestion.t),
      orderByList: orderByList?.call(AssessmentQuestion.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssessmentQuestionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AssessmentQuestion>(
      where: where?.call(AssessmentQuestion.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AssessmentQuestion] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AssessmentQuestionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AssessmentQuestion>(
      where: where(AssessmentQuestion.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class AssessmentQuestionAttachRowRepository {
  const AssessmentQuestionAttachRowRepository._();

  /// Creates a relation between the given [AssessmentQuestion] and [Assessment]
  /// by setting the [AssessmentQuestion]'s foreign key `assessmentId` to refer to the [Assessment].
  Future<void> assessment(
    _is.DatabaseSession session,
    AssessmentQuestion assessmentQuestion,
    _i746uw25.Assessment assessment, {
    _is.Transaction? transaction,
  }) async {
    if (assessmentQuestion.id == null) {
      throw ArgumentError.notNull('assessmentQuestion.id');
    }
    if (assessment.id == null) {
      throw ArgumentError.notNull('assessment.id');
    }

    var $assessmentQuestion = assessmentQuestion.copyWith(
      assessmentId: assessment.id,
    );
    await session.db.updateRow<AssessmentQuestion>(
      $assessmentQuestion,
      columns: [AssessmentQuestion.t.assessmentId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [AssessmentQuestion] and [Question]
  /// by setting the [AssessmentQuestion]'s foreign key `questionId` to refer to the [Question].
  Future<void> question(
    _is.DatabaseSession session,
    AssessmentQuestion assessmentQuestion,
    _ilpxmz7q.Question question, {
    _is.Transaction? transaction,
  }) async {
    if (assessmentQuestion.id == null) {
      throw ArgumentError.notNull('assessmentQuestion.id');
    }
    if (question.id == null) {
      throw ArgumentError.notNull('question.id');
    }

    var $assessmentQuestion = assessmentQuestion.copyWith(
      questionId: question.id,
    );
    await session.db.updateRow<AssessmentQuestion>(
      $assessmentQuestion,
      columns: [AssessmentQuestion.t.questionId],
      transaction: transaction,
    );
  }
}
