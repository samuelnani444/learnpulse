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
import '../../assessments/models/assessment_attempt.dart' as _i51i7e4f;
import '../../assessments/models/question.dart' as _ilpxmz7q;
import '../../assessments/models/question_option.dart' as _iu3lrxzx;

/// Server-only student answer and server-computed evaluation for one question.
abstract class AttemptAnswer
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  AttemptAnswer._({
    this.id,
    required this.attemptId,
    this.attempt,
    required this.questionId,
    this.question,
    this.selectedOptionId,
    this.selectedOption,
    this.selectedBoolean,
    this.answeredAt,
    this.isCorrect,
    this.awardedMarks,
    this.evaluatedAt,
  });

  factory AttemptAnswer({
    _is.UuidValue? id,
    required _is.UuidValue attemptId,
    _i51i7e4f.AssessmentAttempt? attempt,
    required _is.UuidValue questionId,
    _ilpxmz7q.Question? question,
    _is.UuidValue? selectedOptionId,
    _iu3lrxzx.QuestionOption? selectedOption,
    bool? selectedBoolean,
    DateTime? answeredAt,
    bool? isCorrect,
    double? awardedMarks,
    DateTime? evaluatedAt,
  }) = _AttemptAnswerImpl;

  factory AttemptAnswer.fromJson(Map<String, dynamic> jsonSerialization) {
    return AttemptAnswer(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      attemptId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['attemptId'],
      ),
      attempt: jsonSerialization['attempt'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i51i7e4f.AssessmentAttempt>(
              jsonSerialization['attempt'],
            ),
      questionId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['questionId'],
      ),
      question: jsonSerialization['question'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ilpxmz7q.Question>(
              jsonSerialization['question'],
            ),
      selectedOptionId: jsonSerialization['selectedOptionId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['selectedOptionId'],
            ),
      selectedOption: jsonSerialization['selectedOption'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iu3lrxzx.QuestionOption>(
              jsonSerialization['selectedOption'],
            ),
      selectedBoolean: jsonSerialization['selectedBoolean'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['selectedBoolean'],
            ),
      answeredAt: jsonSerialization['answeredAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['answeredAt']),
      isCorrect: jsonSerialization['isCorrect'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isCorrect']),
      awardedMarks: (jsonSerialization['awardedMarks'] as num?)?.toDouble(),
      evaluatedAt: jsonSerialization['evaluatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['evaluatedAt'],
            ),
    );
  }

  static final t = AttemptAnswerTable();

  static const db = AttemptAnswerRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue attemptId;

  _i51i7e4f.AssessmentAttempt? attempt;

  _is.UuidValue questionId;

  _ilpxmz7q.Question? question;

  _is.UuidValue? selectedOptionId;

  _iu3lrxzx.QuestionOption? selectedOption;

  bool? selectedBoolean;

  DateTime? answeredAt;

  bool? isCorrect;

  double? awardedMarks;

  DateTime? evaluatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [AttemptAnswer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AttemptAnswer copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? attemptId,
    _i51i7e4f.AssessmentAttempt? attempt =
        const _UndefinedAttemptAnswer$attempt(),
    _is.UuidValue? questionId,
    _ilpxmz7q.Question? question = const _UndefinedAttemptAnswer$question(),
    _is.UuidValue? selectedOptionId = const _is.$UndefinedUuidValue(),
    _iu3lrxzx.QuestionOption? selectedOption =
        const _UndefinedAttemptAnswer$selectedOption(),
    bool? selectedBoolean,
    DateTime? answeredAt = const _is.$UndefinedDateTime(),
    bool? isCorrect,
    double? awardedMarks,
    DateTime? evaluatedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AttemptAnswer',
      if (id != null) 'id': id?.toJson(),
      'attemptId': attemptId.toJson(),
      if (attempt != null) 'attempt': attempt?.toJson(),
      'questionId': questionId.toJson(),
      if (question != null) 'question': question?.toJson(),
      if (selectedOptionId != null)
        'selectedOptionId': selectedOptionId?.toJson(),
      if (selectedOption != null) 'selectedOption': selectedOption?.toJson(),
      if (selectedBoolean != null) 'selectedBoolean': selectedBoolean,
      if (answeredAt != null) 'answeredAt': answeredAt?.toJson(),
      if (isCorrect != null) 'isCorrect': isCorrect,
      if (awardedMarks != null) 'awardedMarks': awardedMarks,
      if (evaluatedAt != null) 'evaluatedAt': evaluatedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static AttemptAnswerInclude include({
    _i51i7e4f.AssessmentAttemptInclude? attempt,
    _ilpxmz7q.QuestionInclude? question,
    _iu3lrxzx.QuestionOptionInclude? selectedOption,
  }) {
    return AttemptAnswerInclude._(
      attempt: attempt,
      question: question,
      selectedOption: selectedOption,
    );
  }

  static AttemptAnswerIncludeList includeList({
    _is.WhereExpressionBuilder<AttemptAnswerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AttemptAnswerTable>? orderBy,
    _is.OrderByListBuilder<AttemptAnswerTable>? orderByList,
    AttemptAnswerInclude? include,
  }) {
    return AttemptAnswerIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AttemptAnswer.t),
      orderByList: orderByList?.call(AttemptAnswer.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedAttemptAnswer$attempt extends _is.UndefinedSentinel
    implements _i51i7e4f.AssessmentAttempt {
  const _UndefinedAttemptAnswer$attempt();
}

class _UndefinedAttemptAnswer$question extends _is.UndefinedSentinel
    implements _ilpxmz7q.Question {
  const _UndefinedAttemptAnswer$question();
}

class _UndefinedAttemptAnswer$selectedOption extends _is.UndefinedSentinel
    implements _iu3lrxzx.QuestionOption {
  const _UndefinedAttemptAnswer$selectedOption();
}

class _AttemptAnswerImpl extends AttemptAnswer {
  _AttemptAnswerImpl({
    _is.UuidValue? id,
    required _is.UuidValue attemptId,
    _i51i7e4f.AssessmentAttempt? attempt,
    required _is.UuidValue questionId,
    _ilpxmz7q.Question? question,
    _is.UuidValue? selectedOptionId,
    _iu3lrxzx.QuestionOption? selectedOption,
    bool? selectedBoolean,
    DateTime? answeredAt,
    bool? isCorrect,
    double? awardedMarks,
    DateTime? evaluatedAt,
  }) : super._(
         id: id,
         attemptId: attemptId,
         attempt: attempt,
         questionId: questionId,
         question: question,
         selectedOptionId: selectedOptionId,
         selectedOption: selectedOption,
         selectedBoolean: selectedBoolean,
         answeredAt: answeredAt,
         isCorrect: isCorrect,
         awardedMarks: awardedMarks,
         evaluatedAt: evaluatedAt,
       );

  /// Returns a shallow copy of this [AttemptAnswer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AttemptAnswer copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? attemptId,
    _i51i7e4f.AssessmentAttempt? attempt =
        const _UndefinedAttemptAnswer$attempt(),
    _is.UuidValue? questionId,
    _ilpxmz7q.Question? question = const _UndefinedAttemptAnswer$question(),
    _is.UuidValue? selectedOptionId = const _is.$UndefinedUuidValue(),
    _iu3lrxzx.QuestionOption? selectedOption =
        const _UndefinedAttemptAnswer$selectedOption(),
    Object? selectedBoolean = _Undefined,
    DateTime? answeredAt = const _is.$UndefinedDateTime(),
    Object? isCorrect = _Undefined,
    Object? awardedMarks = _Undefined,
    DateTime? evaluatedAt = const _is.$UndefinedDateTime(),
  }) {
    return AttemptAnswer(
      id: id is _is.UndefinedSentinel ? this.id : id,
      attemptId: attemptId ?? this.attemptId,
      attempt: attempt is _is.UndefinedSentinel
          ? this.attempt?.copyWith()
          : attempt,
      questionId: questionId ?? this.questionId,
      question: question is _is.UndefinedSentinel
          ? this.question?.copyWith()
          : question,
      selectedOptionId: selectedOptionId is _is.UndefinedSentinel
          ? this.selectedOptionId
          : selectedOptionId,
      selectedOption: selectedOption is _is.UndefinedSentinel
          ? this.selectedOption?.copyWith()
          : selectedOption,
      selectedBoolean: selectedBoolean is bool?
          ? selectedBoolean
          : this.selectedBoolean,
      answeredAt: answeredAt is _is.UndefinedSentinel
          ? this.answeredAt
          : answeredAt,
      isCorrect: isCorrect is bool? ? isCorrect : this.isCorrect,
      awardedMarks: awardedMarks is double? ? awardedMarks : this.awardedMarks,
      evaluatedAt: evaluatedAt is _is.UndefinedSentinel
          ? this.evaluatedAt
          : evaluatedAt,
    );
  }
}

class AttemptAnswerUpdateTable extends _is.UpdateTable<AttemptAnswerTable> {
  AttemptAnswerUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> attemptId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.attemptId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> questionId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.questionId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> selectedOptionId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.selectedOptionId,
    value,
  );

  _is.ColumnValue<bool, bool> selectedBoolean(bool? value) => _is.ColumnValue(
    table.selectedBoolean,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> answeredAt(DateTime? value) =>
      _is.ColumnValue(
        table.answeredAt,
        value,
      );

  _is.ColumnValue<bool, bool> isCorrect(bool? value) => _is.ColumnValue(
    table.isCorrect,
    value,
  );

  _is.ColumnValue<double, double> awardedMarks(double? value) =>
      _is.ColumnValue(
        table.awardedMarks,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> evaluatedAt(DateTime? value) =>
      _is.ColumnValue(
        table.evaluatedAt,
        value,
      );
}

class AttemptAnswerTable extends _is.Table<_is.UuidValue?> {
  AttemptAnswerTable({super.tableRelation})
    : super(tableName: 'attempt_answer') {
    updateTable = AttemptAnswerUpdateTable(this);
    attemptId = _is.ColumnUuid(
      'attemptId',
      this,
    );
    questionId = _is.ColumnUuid(
      'questionId',
      this,
    );
    selectedOptionId = _is.ColumnUuid(
      'selectedOptionId',
      this,
    );
    selectedBoolean = _is.ColumnBool(
      'selectedBoolean',
      this,
    );
    answeredAt = _is.ColumnDateTime(
      'answeredAt',
      this,
    );
    isCorrect = _is.ColumnBool(
      'isCorrect',
      this,
    );
    awardedMarks = _is.ColumnDouble(
      'awardedMarks',
      this,
    );
    evaluatedAt = _is.ColumnDateTime(
      'evaluatedAt',
      this,
    );
  }

  late final AttemptAnswerUpdateTable updateTable;

  late final _is.ColumnUuid attemptId;

  _i51i7e4f.AssessmentAttemptTable? _attempt;

  late final _is.ColumnUuid questionId;

  _ilpxmz7q.QuestionTable? _question;

  late final _is.ColumnUuid selectedOptionId;

  _iu3lrxzx.QuestionOptionTable? _selectedOption;

  late final _is.ColumnBool selectedBoolean;

  late final _is.ColumnDateTime answeredAt;

  late final _is.ColumnBool isCorrect;

  late final _is.ColumnDouble awardedMarks;

  late final _is.ColumnDateTime evaluatedAt;

  _i51i7e4f.AssessmentAttemptTable get attempt {
    if (_attempt != null) return _attempt!;
    _attempt = _is.createRelationTable(
      relationFieldName: 'attempt',
      field: AttemptAnswer.t.attemptId,
      foreignField: _i51i7e4f.AssessmentAttempt.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i51i7e4f.AssessmentAttemptTable(tableRelation: foreignTableRelation),
    );
    return _attempt!;
  }

  _ilpxmz7q.QuestionTable get question {
    if (_question != null) return _question!;
    _question = _is.createRelationTable(
      relationFieldName: 'question',
      field: AttemptAnswer.t.questionId,
      foreignField: _ilpxmz7q.Question.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ilpxmz7q.QuestionTable(tableRelation: foreignTableRelation),
    );
    return _question!;
  }

  _iu3lrxzx.QuestionOptionTable get selectedOption {
    if (_selectedOption != null) return _selectedOption!;
    _selectedOption = _is.createRelationTable(
      relationFieldName: 'selectedOption',
      field: AttemptAnswer.t.selectedOptionId,
      foreignField: _iu3lrxzx.QuestionOption.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iu3lrxzx.QuestionOptionTable(tableRelation: foreignTableRelation),
    );
    return _selectedOption!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    attemptId,
    questionId,
    selectedOptionId,
    selectedBoolean,
    answeredAt,
    isCorrect,
    awardedMarks,
    evaluatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'attempt') {
      return attempt;
    }
    if (relationField == 'question') {
      return question;
    }
    if (relationField == 'selectedOption') {
      return selectedOption;
    }
    return null;
  }
}

class AttemptAnswerInclude extends _is.IncludeObject {
  AttemptAnswerInclude._({
    _i51i7e4f.AssessmentAttemptInclude? attempt,
    _ilpxmz7q.QuestionInclude? question,
    _iu3lrxzx.QuestionOptionInclude? selectedOption,
  }) {
    _attempt = attempt;
    _question = question;
    _selectedOption = selectedOption;
  }

  _i51i7e4f.AssessmentAttemptInclude? _attempt;

  _ilpxmz7q.QuestionInclude? _question;

  _iu3lrxzx.QuestionOptionInclude? _selectedOption;

  @override
  Map<String, _is.Include?> get includes => {
    'attempt': _attempt,
    'question': _question,
    'selectedOption': _selectedOption,
  };

  @override
  _is.Table<_is.UuidValue?> get table => AttemptAnswer.t;
}

class AttemptAnswerIncludeList extends _is.IncludeList {
  AttemptAnswerIncludeList._({
    _is.WhereExpressionBuilder<AttemptAnswerTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AttemptAnswer.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => AttemptAnswer.t;
}

class AttemptAnswerRepository {
  const AttemptAnswerRepository._();

  final attachRow = const AttemptAnswerAttachRowRepository._();

  final detachRow = const AttemptAnswerDetachRowRepository._();

  /// Returns a list of [AttemptAnswer]s matching the given query parameters.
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
  Future<List<AttemptAnswer>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AttemptAnswerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AttemptAnswerTable>? orderBy,
    _is.OrderByListBuilder<AttemptAnswerTable>? orderByList,
    _is.Transaction? transaction,
    AttemptAnswerInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AttemptAnswer>(
      where: where?.call(AttemptAnswer.t),
      orderBy: orderBy?.call(AttemptAnswer.t),
      orderByList: orderByList?.call(AttemptAnswer.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AttemptAnswer]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AttemptAnswer.t`.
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
  _ida.Stream<List<AttemptAnswer>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AttemptAnswerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AttemptAnswerTable>? orderBy,
    _is.OrderByListBuilder<AttemptAnswerTable>? orderByList,
    AttemptAnswerInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AttemptAnswer>(
      where: where?.call(AttemptAnswer.t),
      orderBy: orderBy?.call(AttemptAnswer.t),
      orderByList: orderByList?.call(AttemptAnswer.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AttemptAnswer] matching the given query parameters.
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
  Future<AttemptAnswer?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AttemptAnswerTable>? where,
    int? offset,
    _is.OrderByBuilder<AttemptAnswerTable>? orderBy,
    _is.OrderByListBuilder<AttemptAnswerTable>? orderByList,
    _is.Transaction? transaction,
    AttemptAnswerInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AttemptAnswer>(
      where: where?.call(AttemptAnswer.t),
      orderBy: orderBy?.call(AttemptAnswer.t),
      orderByList: orderByList?.call(AttemptAnswer.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AttemptAnswer] by its [id] or null if no such row exists.
  Future<AttemptAnswer?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    AttemptAnswerInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AttemptAnswer>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AttemptAnswer]s in the list and returns the inserted rows.
  ///
  /// The returned [AttemptAnswer]s will have their `id` fields set.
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
  Future<List<AttemptAnswer>> insert(
    _is.DatabaseSession session,
    List<AttemptAnswer> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AttemptAnswer>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AttemptAnswer] and returns the inserted row.
  ///
  /// The returned [AttemptAnswer] will have its `id` field set.
  Future<AttemptAnswer> insertRow(
    _is.DatabaseSession session,
    AttemptAnswer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AttemptAnswer>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AttemptAnswer]s in the list and returns the resulting rows.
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
  /// The returned [AttemptAnswer]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AttemptAnswer>> upsert(
    _is.DatabaseSession session,
    List<AttemptAnswer> rows, {
    required _is.ColumnSelections<AttemptAnswerTable> conflictColumns,
    _is.ColumnSelections<AttemptAnswerTable>? updateColumns,
    _is.WhereExpressionBuilder<AttemptAnswerTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AttemptAnswer>(
      rows,
      conflictColumns: conflictColumns(AttemptAnswer.t),
      updateColumns: updateColumns?.call(AttemptAnswer.t),
      updateWhere: updateWhere?.call(AttemptAnswer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AttemptAnswer] and returns the resulting row.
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
  /// The returned [AttemptAnswer] will have its `id` field set.
  Future<AttemptAnswer?> upsertRow(
    _is.DatabaseSession session,
    AttemptAnswer row, {
    required _is.ColumnSelections<AttemptAnswerTable> conflictColumns,
    _is.ColumnSelections<AttemptAnswerTable>? updateColumns,
    _is.WhereExpressionBuilder<AttemptAnswerTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AttemptAnswer>(
      row,
      conflictColumns: conflictColumns(AttemptAnswer.t),
      updateColumns: updateColumns?.call(AttemptAnswer.t),
      updateWhere: updateWhere?.call(AttemptAnswer.t),
      transaction: transaction,
    );
  }

  /// Updates all [AttemptAnswer]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AttemptAnswer>> update(
    _is.DatabaseSession session,
    List<AttemptAnswer> rows, {
    _is.ColumnSelections<AttemptAnswerTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AttemptAnswer>(
      rows,
      columns: columns?.call(AttemptAnswer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AttemptAnswer]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AttemptAnswer> updateRow(
    _is.DatabaseSession session,
    AttemptAnswer row, {
    _is.ColumnSelections<AttemptAnswerTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AttemptAnswer>(
      row,
      columns: columns?.call(AttemptAnswer.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AttemptAnswer] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AttemptAnswer?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<AttemptAnswerUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AttemptAnswer>(
      id,
      columnValues: columnValues(AttemptAnswer.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AttemptAnswer]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AttemptAnswer>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AttemptAnswerUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AttemptAnswerTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AttemptAnswerTable>? orderBy,
    _is.OrderByListBuilder<AttemptAnswerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AttemptAnswer>(
      columnValues: columnValues(AttemptAnswer.t.updateTable),
      where: where(AttemptAnswer.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AttemptAnswer.t),
      orderByList: orderByList?.call(AttemptAnswer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AttemptAnswer]s in the list and returns the deleted rows.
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
  Future<List<AttemptAnswer>> delete(
    _is.DatabaseSession session,
    List<AttemptAnswer> rows, {
    _is.OrderByBuilder<AttemptAnswerTable>? orderBy,
    _is.OrderByListBuilder<AttemptAnswerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AttemptAnswer>(
      rows,
      orderBy: orderBy?.call(AttemptAnswer.t),
      orderByList: orderByList?.call(AttemptAnswer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AttemptAnswer].
  Future<AttemptAnswer> deleteRow(
    _is.DatabaseSession session,
    AttemptAnswer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AttemptAnswer>(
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
  Future<List<AttemptAnswer>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AttemptAnswerTable> where,
    _is.OrderByBuilder<AttemptAnswerTable>? orderBy,
    _is.OrderByListBuilder<AttemptAnswerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AttemptAnswer>(
      where: where(AttemptAnswer.t),
      orderBy: orderBy?.call(AttemptAnswer.t),
      orderByList: orderByList?.call(AttemptAnswer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AttemptAnswerTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AttemptAnswer>(
      where: where?.call(AttemptAnswer.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AttemptAnswer] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AttemptAnswerTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AttemptAnswer>(
      where: where(AttemptAnswer.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class AttemptAnswerAttachRowRepository {
  const AttemptAnswerAttachRowRepository._();

  /// Creates a relation between the given [AttemptAnswer] and [AssessmentAttempt]
  /// by setting the [AttemptAnswer]'s foreign key `attemptId` to refer to the [AssessmentAttempt].
  Future<void> attempt(
    _is.DatabaseSession session,
    AttemptAnswer attemptAnswer,
    _i51i7e4f.AssessmentAttempt attempt, {
    _is.Transaction? transaction,
  }) async {
    if (attemptAnswer.id == null) {
      throw ArgumentError.notNull('attemptAnswer.id');
    }
    if (attempt.id == null) {
      throw ArgumentError.notNull('attempt.id');
    }

    var $attemptAnswer = attemptAnswer.copyWith(attemptId: attempt.id);
    await session.db.updateRow<AttemptAnswer>(
      $attemptAnswer,
      columns: [AttemptAnswer.t.attemptId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [AttemptAnswer] and [Question]
  /// by setting the [AttemptAnswer]'s foreign key `questionId` to refer to the [Question].
  Future<void> question(
    _is.DatabaseSession session,
    AttemptAnswer attemptAnswer,
    _ilpxmz7q.Question question, {
    _is.Transaction? transaction,
  }) async {
    if (attemptAnswer.id == null) {
      throw ArgumentError.notNull('attemptAnswer.id');
    }
    if (question.id == null) {
      throw ArgumentError.notNull('question.id');
    }

    var $attemptAnswer = attemptAnswer.copyWith(questionId: question.id);
    await session.db.updateRow<AttemptAnswer>(
      $attemptAnswer,
      columns: [AttemptAnswer.t.questionId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [AttemptAnswer] and [QuestionOption]
  /// by setting the [AttemptAnswer]'s foreign key `selectedOptionId` to refer to the [QuestionOption].
  Future<void> selectedOption(
    _is.DatabaseSession session,
    AttemptAnswer attemptAnswer,
    _iu3lrxzx.QuestionOption selectedOption, {
    _is.Transaction? transaction,
  }) async {
    if (attemptAnswer.id == null) {
      throw ArgumentError.notNull('attemptAnswer.id');
    }
    if (selectedOption.id == null) {
      throw ArgumentError.notNull('selectedOption.id');
    }

    var $attemptAnswer = attemptAnswer.copyWith(
      selectedOptionId: selectedOption.id,
    );
    await session.db.updateRow<AttemptAnswer>(
      $attemptAnswer,
      columns: [AttemptAnswer.t.selectedOptionId],
      transaction: transaction,
    );
  }
}

class AttemptAnswerDetachRowRepository {
  const AttemptAnswerDetachRowRepository._();

  /// Detaches the relation between this [AttemptAnswer] and the [QuestionOption] set in `selectedOption`
  /// by setting the [AttemptAnswer]'s foreign key `selectedOptionId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> selectedOption(
    _is.DatabaseSession session,
    AttemptAnswer attemptAnswer, {
    _is.Transaction? transaction,
  }) async {
    if (attemptAnswer.id == null) {
      throw ArgumentError.notNull('attemptAnswer.id');
    }

    var $attemptAnswer = attemptAnswer.copyWith(selectedOptionId: null);
    await session.db.updateRow<AttemptAnswer>(
      $attemptAnswer,
      columns: [AttemptAnswer.t.selectedOptionId],
      transaction: transaction,
    );
  }
}
