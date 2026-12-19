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
import '../../assessments/models/question.dart' as _ilpxmz7q;

/// Server-only multiple-choice option. `isCorrect` is never exposed before submission.
abstract class QuestionOption
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  QuestionOption._({
    this.id,
    required this.questionId,
    this.question,
    required this.optionText,
    required this.optionOrder,
    bool? isCorrect,
  }) : isCorrect = isCorrect ?? false;

  factory QuestionOption({
    _is.UuidValue? id,
    required _is.UuidValue questionId,
    _ilpxmz7q.Question? question,
    required String optionText,
    required int optionOrder,
    bool? isCorrect,
  }) = _QuestionOptionImpl;

  factory QuestionOption.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuestionOption(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      questionId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['questionId'],
      ),
      question: jsonSerialization['question'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ilpxmz7q.Question>(
              jsonSerialization['question'],
            ),
      optionText: jsonSerialization['optionText'] as String,
      optionOrder: jsonSerialization['optionOrder'] as int,
      isCorrect: jsonSerialization['isCorrect'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isCorrect']),
    );
  }

  static final t = QuestionOptionTable();

  static const db = QuestionOptionRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue questionId;

  _ilpxmz7q.Question? question;

  String optionText;

  int optionOrder;

  bool isCorrect;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [QuestionOption]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QuestionOption copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? questionId,
    _ilpxmz7q.Question? question = const _UndefinedQuestionOption$question(),
    String? optionText,
    int? optionOrder,
    bool? isCorrect,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuestionOption',
      if (id != null) 'id': id?.toJson(),
      'questionId': questionId.toJson(),
      if (question != null) 'question': question?.toJson(),
      'optionText': optionText,
      'optionOrder': optionOrder,
      'isCorrect': isCorrect,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static QuestionOptionInclude include({_ilpxmz7q.QuestionInclude? question}) {
    return QuestionOptionInclude._(question: question);
  }

  static QuestionOptionIncludeList includeList({
    _is.WhereExpressionBuilder<QuestionOptionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestionOptionTable>? orderBy,
    _is.OrderByListBuilder<QuestionOptionTable>? orderByList,
    QuestionOptionInclude? include,
  }) {
    return QuestionOptionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuestionOption.t),
      orderByList: orderByList?.call(QuestionOption.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedQuestionOption$question extends _is.UndefinedSentinel
    implements _ilpxmz7q.Question {
  const _UndefinedQuestionOption$question();
}

class _QuestionOptionImpl extends QuestionOption {
  _QuestionOptionImpl({
    _is.UuidValue? id,
    required _is.UuidValue questionId,
    _ilpxmz7q.Question? question,
    required String optionText,
    required int optionOrder,
    bool? isCorrect,
  }) : super._(
         id: id,
         questionId: questionId,
         question: question,
         optionText: optionText,
         optionOrder: optionOrder,
         isCorrect: isCorrect,
       );

  /// Returns a shallow copy of this [QuestionOption]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QuestionOption copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? questionId,
    _ilpxmz7q.Question? question = const _UndefinedQuestionOption$question(),
    String? optionText,
    int? optionOrder,
    bool? isCorrect,
  }) {
    return QuestionOption(
      id: id is _is.UndefinedSentinel ? this.id : id,
      questionId: questionId ?? this.questionId,
      question: question is _is.UndefinedSentinel
          ? this.question?.copyWith()
          : question,
      optionText: optionText ?? this.optionText,
      optionOrder: optionOrder ?? this.optionOrder,
      isCorrect: isCorrect ?? this.isCorrect,
    );
  }
}

class QuestionOptionUpdateTable extends _is.UpdateTable<QuestionOptionTable> {
  QuestionOptionUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> questionId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.questionId,
    value,
  );

  _is.ColumnValue<String, String> optionText(String value) => _is.ColumnValue(
    table.optionText,
    value,
  );

  _is.ColumnValue<int, int> optionOrder(int value) => _is.ColumnValue(
    table.optionOrder,
    value,
  );

  _is.ColumnValue<bool, bool> isCorrect(bool value) => _is.ColumnValue(
    table.isCorrect,
    value,
  );
}

class QuestionOptionTable extends _is.Table<_is.UuidValue?> {
  QuestionOptionTable({super.tableRelation})
    : super(tableName: 'question_option') {
    updateTable = QuestionOptionUpdateTable(this);
    questionId = _is.ColumnUuid(
      'questionId',
      this,
    );
    optionText = _is.ColumnString(
      'optionText',
      this,
    );
    optionOrder = _is.ColumnInt(
      'optionOrder',
      this,
    );
    isCorrect = _is.ColumnBool(
      'isCorrect',
      this,
      hasDefault: true,
    );
  }

  late final QuestionOptionUpdateTable updateTable;

  late final _is.ColumnUuid questionId;

  _ilpxmz7q.QuestionTable? _question;

  late final _is.ColumnString optionText;

  late final _is.ColumnInt optionOrder;

  late final _is.ColumnBool isCorrect;

  _ilpxmz7q.QuestionTable get question {
    if (_question != null) return _question!;
    _question = _is.createRelationTable(
      relationFieldName: 'question',
      field: QuestionOption.t.questionId,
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
    questionId,
    optionText,
    optionOrder,
    isCorrect,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'question') {
      return question;
    }
    return null;
  }
}

class QuestionOptionInclude extends _is.IncludeObject {
  QuestionOptionInclude._({_ilpxmz7q.QuestionInclude? question}) {
    _question = question;
  }

  _ilpxmz7q.QuestionInclude? _question;

  @override
  Map<String, _is.Include?> get includes => {'question': _question};

  @override
  _is.Table<_is.UuidValue?> get table => QuestionOption.t;
}

class QuestionOptionIncludeList extends _is.IncludeList {
  QuestionOptionIncludeList._({
    _is.WhereExpressionBuilder<QuestionOptionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QuestionOption.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => QuestionOption.t;
}

class QuestionOptionRepository {
  const QuestionOptionRepository._();

  final attachRow = const QuestionOptionAttachRowRepository._();

  /// Returns a list of [QuestionOption]s matching the given query parameters.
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
  Future<List<QuestionOption>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestionOptionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestionOptionTable>? orderBy,
    _is.OrderByListBuilder<QuestionOptionTable>? orderByList,
    _is.Transaction? transaction,
    QuestionOptionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QuestionOption>(
      where: where?.call(QuestionOption.t),
      orderBy: orderBy?.call(QuestionOption.t),
      orderByList: orderByList?.call(QuestionOption.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [QuestionOption]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `QuestionOption.t`.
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
  _ida.Stream<List<QuestionOption>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestionOptionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestionOptionTable>? orderBy,
    _is.OrderByListBuilder<QuestionOptionTable>? orderByList,
    QuestionOptionInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<QuestionOption>(
      where: where?.call(QuestionOption.t),
      orderBy: orderBy?.call(QuestionOption.t),
      orderByList: orderByList?.call(QuestionOption.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [QuestionOption] matching the given query parameters.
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
  Future<QuestionOption?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestionOptionTable>? where,
    int? offset,
    _is.OrderByBuilder<QuestionOptionTable>? orderBy,
    _is.OrderByListBuilder<QuestionOptionTable>? orderByList,
    _is.Transaction? transaction,
    QuestionOptionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QuestionOption>(
      where: where?.call(QuestionOption.t),
      orderBy: orderBy?.call(QuestionOption.t),
      orderByList: orderByList?.call(QuestionOption.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QuestionOption] by its [id] or null if no such row exists.
  Future<QuestionOption?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    QuestionOptionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QuestionOption>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QuestionOption]s in the list and returns the inserted rows.
  ///
  /// The returned [QuestionOption]s will have their `id` fields set.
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
  Future<List<QuestionOption>> insert(
    _is.DatabaseSession session,
    List<QuestionOption> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QuestionOption>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QuestionOption] and returns the inserted row.
  ///
  /// The returned [QuestionOption] will have its `id` field set.
  Future<QuestionOption> insertRow(
    _is.DatabaseSession session,
    QuestionOption row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QuestionOption>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QuestionOption]s in the list and returns the resulting rows.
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
  /// The returned [QuestionOption]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestionOption>> upsert(
    _is.DatabaseSession session,
    List<QuestionOption> rows, {
    required _is.ColumnSelections<QuestionOptionTable> conflictColumns,
    _is.ColumnSelections<QuestionOptionTable>? updateColumns,
    _is.WhereExpressionBuilder<QuestionOptionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QuestionOption>(
      rows,
      conflictColumns: conflictColumns(QuestionOption.t),
      updateColumns: updateColumns?.call(QuestionOption.t),
      updateWhere: updateWhere?.call(QuestionOption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QuestionOption] and returns the resulting row.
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
  /// The returned [QuestionOption] will have its `id` field set.
  Future<QuestionOption?> upsertRow(
    _is.DatabaseSession session,
    QuestionOption row, {
    required _is.ColumnSelections<QuestionOptionTable> conflictColumns,
    _is.ColumnSelections<QuestionOptionTable>? updateColumns,
    _is.WhereExpressionBuilder<QuestionOptionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QuestionOption>(
      row,
      conflictColumns: conflictColumns(QuestionOption.t),
      updateColumns: updateColumns?.call(QuestionOption.t),
      updateWhere: updateWhere?.call(QuestionOption.t),
      transaction: transaction,
    );
  }

  /// Updates all [QuestionOption]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestionOption>> update(
    _is.DatabaseSession session,
    List<QuestionOption> rows, {
    _is.ColumnSelections<QuestionOptionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QuestionOption>(
      rows,
      columns: columns?.call(QuestionOption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QuestionOption]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QuestionOption> updateRow(
    _is.DatabaseSession session,
    QuestionOption row, {
    _is.ColumnSelections<QuestionOptionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QuestionOption>(
      row,
      columns: columns?.call(QuestionOption.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QuestionOption] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QuestionOption?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<QuestionOptionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QuestionOption>(
      id,
      columnValues: columnValues(QuestionOption.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QuestionOption]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestionOption>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QuestionOptionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QuestionOptionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestionOptionTable>? orderBy,
    _is.OrderByListBuilder<QuestionOptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QuestionOption>(
      columnValues: columnValues(QuestionOption.t.updateTable),
      where: where(QuestionOption.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuestionOption.t),
      orderByList: orderByList?.call(QuestionOption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QuestionOption]s in the list and returns the deleted rows.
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
  Future<List<QuestionOption>> delete(
    _is.DatabaseSession session,
    List<QuestionOption> rows, {
    _is.OrderByBuilder<QuestionOptionTable>? orderBy,
    _is.OrderByListBuilder<QuestionOptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QuestionOption>(
      rows,
      orderBy: orderBy?.call(QuestionOption.t),
      orderByList: orderByList?.call(QuestionOption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QuestionOption].
  Future<QuestionOption> deleteRow(
    _is.DatabaseSession session,
    QuestionOption row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QuestionOption>(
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
  Future<List<QuestionOption>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuestionOptionTable> where,
    _is.OrderByBuilder<QuestionOptionTable>? orderBy,
    _is.OrderByListBuilder<QuestionOptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QuestionOption>(
      where: where(QuestionOption.t),
      orderBy: orderBy?.call(QuestionOption.t),
      orderByList: orderByList?.call(QuestionOption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestionOptionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QuestionOption>(
      where: where?.call(QuestionOption.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QuestionOption] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuestionOptionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QuestionOption>(
      where: where(QuestionOption.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class QuestionOptionAttachRowRepository {
  const QuestionOptionAttachRowRepository._();

  /// Creates a relation between the given [QuestionOption] and [Question]
  /// by setting the [QuestionOption]'s foreign key `questionId` to refer to the [Question].
  Future<void> question(
    _is.DatabaseSession session,
    QuestionOption questionOption,
    _ilpxmz7q.Question question, {
    _is.Transaction? transaction,
  }) async {
    if (questionOption.id == null) {
      throw ArgumentError.notNull('questionOption.id');
    }
    if (question.id == null) {
      throw ArgumentError.notNull('question.id');
    }

    var $questionOption = questionOption.copyWith(questionId: question.id);
    await session.db.updateRow<QuestionOption>(
      $questionOption,
      columns: [QuestionOption.t.questionId],
      transaction: transaction,
    );
  }
}
