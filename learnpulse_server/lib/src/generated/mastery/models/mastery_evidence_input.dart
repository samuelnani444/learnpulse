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
import '../../assessments/models/attempt_answer.dart' as _ih3yl5z9;
import '../../assessments/models/question.dart' as _ilpxmz7q;
import '../../mastery/models/mastery_snapshot.dart' as _ithwqw8e;

/// Server-only audit record linking a [MasterySnapshot] to exact evidence weights.
abstract class MasteryEvidenceInput
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  MasteryEvidenceInput._({
    this.id,
    required this.snapshotId,
    this.snapshot,
    required this.attemptAnswerId,
    this.attemptAnswer,
    required this.attemptId,
    this.attempt,
    required this.questionId,
    this.question,
    required this.normalizedScore,
    required this.difficultyWeight,
    required this.assessmentTypeWeight,
    required this.recencyWeight,
    required this.finalWeight,
    required this.evidenceTimestamp,
  });

  factory MasteryEvidenceInput({
    _is.UuidValue? id,
    required _is.UuidValue snapshotId,
    _ithwqw8e.MasterySnapshot? snapshot,
    required _is.UuidValue attemptAnswerId,
    _ih3yl5z9.AttemptAnswer? attemptAnswer,
    required _is.UuidValue attemptId,
    _i51i7e4f.AssessmentAttempt? attempt,
    required _is.UuidValue questionId,
    _ilpxmz7q.Question? question,
    required double normalizedScore,
    required double difficultyWeight,
    required double assessmentTypeWeight,
    required double recencyWeight,
    required double finalWeight,
    required DateTime evidenceTimestamp,
  }) = _MasteryEvidenceInputImpl;

  factory MasteryEvidenceInput.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return MasteryEvidenceInput(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      snapshotId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['snapshotId'],
      ),
      snapshot: jsonSerialization['snapshot'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ithwqw8e.MasterySnapshot>(
              jsonSerialization['snapshot'],
            ),
      attemptAnswerId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['attemptAnswerId'],
      ),
      attemptAnswer: jsonSerialization['attemptAnswer'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ih3yl5z9.AttemptAnswer>(
              jsonSerialization['attemptAnswer'],
            ),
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
      normalizedScore: (jsonSerialization['normalizedScore'] as num).toDouble(),
      difficultyWeight: (jsonSerialization['difficultyWeight'] as num)
          .toDouble(),
      assessmentTypeWeight: (jsonSerialization['assessmentTypeWeight'] as num)
          .toDouble(),
      recencyWeight: (jsonSerialization['recencyWeight'] as num).toDouble(),
      finalWeight: (jsonSerialization['finalWeight'] as num).toDouble(),
      evidenceTimestamp: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['evidenceTimestamp'],
      ),
    );
  }

  static final t = MasteryEvidenceInputTable();

  static const db = MasteryEvidenceInputRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue snapshotId;

  _ithwqw8e.MasterySnapshot? snapshot;

  _is.UuidValue attemptAnswerId;

  _ih3yl5z9.AttemptAnswer? attemptAnswer;

  _is.UuidValue attemptId;

  _i51i7e4f.AssessmentAttempt? attempt;

  _is.UuidValue questionId;

  _ilpxmz7q.Question? question;

  double normalizedScore;

  double difficultyWeight;

  double assessmentTypeWeight;

  double recencyWeight;

  double finalWeight;

  DateTime evidenceTimestamp;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [MasteryEvidenceInput]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MasteryEvidenceInput copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? snapshotId,
    _ithwqw8e.MasterySnapshot? snapshot =
        const _UndefinedMasteryEvidenceInput$snapshot(),
    _is.UuidValue? attemptAnswerId,
    _ih3yl5z9.AttemptAnswer? attemptAnswer =
        const _UndefinedMasteryEvidenceInput$attemptAnswer(),
    _is.UuidValue? attemptId,
    _i51i7e4f.AssessmentAttempt? attempt =
        const _UndefinedMasteryEvidenceInput$attempt(),
    _is.UuidValue? questionId,
    _ilpxmz7q.Question? question =
        const _UndefinedMasteryEvidenceInput$question(),
    double? normalizedScore,
    double? difficultyWeight,
    double? assessmentTypeWeight,
    double? recencyWeight,
    double? finalWeight,
    DateTime? evidenceTimestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MasteryEvidenceInput',
      if (id != null) 'id': id?.toJson(),
      'snapshotId': snapshotId.toJson(),
      if (snapshot != null) 'snapshot': snapshot?.toJson(),
      'attemptAnswerId': attemptAnswerId.toJson(),
      if (attemptAnswer != null) 'attemptAnswer': attemptAnswer?.toJson(),
      'attemptId': attemptId.toJson(),
      if (attempt != null) 'attempt': attempt?.toJson(),
      'questionId': questionId.toJson(),
      if (question != null) 'question': question?.toJson(),
      'normalizedScore': normalizedScore,
      'difficultyWeight': difficultyWeight,
      'assessmentTypeWeight': assessmentTypeWeight,
      'recencyWeight': recencyWeight,
      'finalWeight': finalWeight,
      'evidenceTimestamp': evidenceTimestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static MasteryEvidenceInputInclude include({
    _ithwqw8e.MasterySnapshotInclude? snapshot,
    _ih3yl5z9.AttemptAnswerInclude? attemptAnswer,
    _i51i7e4f.AssessmentAttemptInclude? attempt,
    _ilpxmz7q.QuestionInclude? question,
  }) {
    return MasteryEvidenceInputInclude._(
      snapshot: snapshot,
      attemptAnswer: attemptAnswer,
      attempt: attempt,
      question: question,
    );
  }

  static MasteryEvidenceInputIncludeList includeList({
    _is.WhereExpressionBuilder<MasteryEvidenceInputTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MasteryEvidenceInputTable>? orderBy,
    _is.OrderByListBuilder<MasteryEvidenceInputTable>? orderByList,
    MasteryEvidenceInputInclude? include,
  }) {
    return MasteryEvidenceInputIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MasteryEvidenceInput.t),
      orderByList: orderByList?.call(MasteryEvidenceInput.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedMasteryEvidenceInput$snapshot extends _is.UndefinedSentinel
    implements _ithwqw8e.MasterySnapshot {
  const _UndefinedMasteryEvidenceInput$snapshot();
}

class _UndefinedMasteryEvidenceInput$attemptAnswer extends _is.UndefinedSentinel
    implements _ih3yl5z9.AttemptAnswer {
  const _UndefinedMasteryEvidenceInput$attemptAnswer();
}

class _UndefinedMasteryEvidenceInput$attempt extends _is.UndefinedSentinel
    implements _i51i7e4f.AssessmentAttempt {
  const _UndefinedMasteryEvidenceInput$attempt();
}

class _UndefinedMasteryEvidenceInput$question extends _is.UndefinedSentinel
    implements _ilpxmz7q.Question {
  const _UndefinedMasteryEvidenceInput$question();
}

class _MasteryEvidenceInputImpl extends MasteryEvidenceInput {
  _MasteryEvidenceInputImpl({
    _is.UuidValue? id,
    required _is.UuidValue snapshotId,
    _ithwqw8e.MasterySnapshot? snapshot,
    required _is.UuidValue attemptAnswerId,
    _ih3yl5z9.AttemptAnswer? attemptAnswer,
    required _is.UuidValue attemptId,
    _i51i7e4f.AssessmentAttempt? attempt,
    required _is.UuidValue questionId,
    _ilpxmz7q.Question? question,
    required double normalizedScore,
    required double difficultyWeight,
    required double assessmentTypeWeight,
    required double recencyWeight,
    required double finalWeight,
    required DateTime evidenceTimestamp,
  }) : super._(
         id: id,
         snapshotId: snapshotId,
         snapshot: snapshot,
         attemptAnswerId: attemptAnswerId,
         attemptAnswer: attemptAnswer,
         attemptId: attemptId,
         attempt: attempt,
         questionId: questionId,
         question: question,
         normalizedScore: normalizedScore,
         difficultyWeight: difficultyWeight,
         assessmentTypeWeight: assessmentTypeWeight,
         recencyWeight: recencyWeight,
         finalWeight: finalWeight,
         evidenceTimestamp: evidenceTimestamp,
       );

  /// Returns a shallow copy of this [MasteryEvidenceInput]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MasteryEvidenceInput copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? snapshotId,
    _ithwqw8e.MasterySnapshot? snapshot =
        const _UndefinedMasteryEvidenceInput$snapshot(),
    _is.UuidValue? attemptAnswerId,
    _ih3yl5z9.AttemptAnswer? attemptAnswer =
        const _UndefinedMasteryEvidenceInput$attemptAnswer(),
    _is.UuidValue? attemptId,
    _i51i7e4f.AssessmentAttempt? attempt =
        const _UndefinedMasteryEvidenceInput$attempt(),
    _is.UuidValue? questionId,
    _ilpxmz7q.Question? question =
        const _UndefinedMasteryEvidenceInput$question(),
    double? normalizedScore,
    double? difficultyWeight,
    double? assessmentTypeWeight,
    double? recencyWeight,
    double? finalWeight,
    DateTime? evidenceTimestamp,
  }) {
    return MasteryEvidenceInput(
      id: id is _is.UndefinedSentinel ? this.id : id,
      snapshotId: snapshotId ?? this.snapshotId,
      snapshot: snapshot is _is.UndefinedSentinel
          ? this.snapshot?.copyWith()
          : snapshot,
      attemptAnswerId: attemptAnswerId ?? this.attemptAnswerId,
      attemptAnswer: attemptAnswer is _is.UndefinedSentinel
          ? this.attemptAnswer?.copyWith()
          : attemptAnswer,
      attemptId: attemptId ?? this.attemptId,
      attempt: attempt is _is.UndefinedSentinel
          ? this.attempt?.copyWith()
          : attempt,
      questionId: questionId ?? this.questionId,
      question: question is _is.UndefinedSentinel
          ? this.question?.copyWith()
          : question,
      normalizedScore: normalizedScore ?? this.normalizedScore,
      difficultyWeight: difficultyWeight ?? this.difficultyWeight,
      assessmentTypeWeight: assessmentTypeWeight ?? this.assessmentTypeWeight,
      recencyWeight: recencyWeight ?? this.recencyWeight,
      finalWeight: finalWeight ?? this.finalWeight,
      evidenceTimestamp: evidenceTimestamp ?? this.evidenceTimestamp,
    );
  }
}

class MasteryEvidenceInputUpdateTable
    extends _is.UpdateTable<MasteryEvidenceInputTable> {
  MasteryEvidenceInputUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> snapshotId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.snapshotId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> attemptAnswerId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.attemptAnswerId,
    value,
  );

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

  _is.ColumnValue<double, double> normalizedScore(double value) =>
      _is.ColumnValue(
        table.normalizedScore,
        value,
      );

  _is.ColumnValue<double, double> difficultyWeight(double value) =>
      _is.ColumnValue(
        table.difficultyWeight,
        value,
      );

  _is.ColumnValue<double, double> assessmentTypeWeight(double value) =>
      _is.ColumnValue(
        table.assessmentTypeWeight,
        value,
      );

  _is.ColumnValue<double, double> recencyWeight(double value) =>
      _is.ColumnValue(
        table.recencyWeight,
        value,
      );

  _is.ColumnValue<double, double> finalWeight(double value) => _is.ColumnValue(
    table.finalWeight,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> evidenceTimestamp(DateTime value) =>
      _is.ColumnValue(
        table.evidenceTimestamp,
        value,
      );
}

class MasteryEvidenceInputTable extends _is.Table<_is.UuidValue?> {
  MasteryEvidenceInputTable({super.tableRelation})
    : super(tableName: 'mastery_evidence_input') {
    updateTable = MasteryEvidenceInputUpdateTable(this);
    snapshotId = _is.ColumnUuid(
      'snapshotId',
      this,
    );
    attemptAnswerId = _is.ColumnUuid(
      'attemptAnswerId',
      this,
    );
    attemptId = _is.ColumnUuid(
      'attemptId',
      this,
    );
    questionId = _is.ColumnUuid(
      'questionId',
      this,
    );
    normalizedScore = _is.ColumnDouble(
      'normalizedScore',
      this,
    );
    difficultyWeight = _is.ColumnDouble(
      'difficultyWeight',
      this,
    );
    assessmentTypeWeight = _is.ColumnDouble(
      'assessmentTypeWeight',
      this,
    );
    recencyWeight = _is.ColumnDouble(
      'recencyWeight',
      this,
    );
    finalWeight = _is.ColumnDouble(
      'finalWeight',
      this,
    );
    evidenceTimestamp = _is.ColumnDateTime(
      'evidenceTimestamp',
      this,
    );
  }

  late final MasteryEvidenceInputUpdateTable updateTable;

  late final _is.ColumnUuid snapshotId;

  _ithwqw8e.MasterySnapshotTable? _snapshot;

  late final _is.ColumnUuid attemptAnswerId;

  _ih3yl5z9.AttemptAnswerTable? _attemptAnswer;

  late final _is.ColumnUuid attemptId;

  _i51i7e4f.AssessmentAttemptTable? _attempt;

  late final _is.ColumnUuid questionId;

  _ilpxmz7q.QuestionTable? _question;

  late final _is.ColumnDouble normalizedScore;

  late final _is.ColumnDouble difficultyWeight;

  late final _is.ColumnDouble assessmentTypeWeight;

  late final _is.ColumnDouble recencyWeight;

  late final _is.ColumnDouble finalWeight;

  late final _is.ColumnDateTime evidenceTimestamp;

  _ithwqw8e.MasterySnapshotTable get snapshot {
    if (_snapshot != null) return _snapshot!;
    _snapshot = _is.createRelationTable(
      relationFieldName: 'snapshot',
      field: MasteryEvidenceInput.t.snapshotId,
      foreignField: _ithwqw8e.MasterySnapshot.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ithwqw8e.MasterySnapshotTable(tableRelation: foreignTableRelation),
    );
    return _snapshot!;
  }

  _ih3yl5z9.AttemptAnswerTable get attemptAnswer {
    if (_attemptAnswer != null) return _attemptAnswer!;
    _attemptAnswer = _is.createRelationTable(
      relationFieldName: 'attemptAnswer',
      field: MasteryEvidenceInput.t.attemptAnswerId,
      foreignField: _ih3yl5z9.AttemptAnswer.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ih3yl5z9.AttemptAnswerTable(tableRelation: foreignTableRelation),
    );
    return _attemptAnswer!;
  }

  _i51i7e4f.AssessmentAttemptTable get attempt {
    if (_attempt != null) return _attempt!;
    _attempt = _is.createRelationTable(
      relationFieldName: 'attempt',
      field: MasteryEvidenceInput.t.attemptId,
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
      field: MasteryEvidenceInput.t.questionId,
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
    snapshotId,
    attemptAnswerId,
    attemptId,
    questionId,
    normalizedScore,
    difficultyWeight,
    assessmentTypeWeight,
    recencyWeight,
    finalWeight,
    evidenceTimestamp,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'snapshot') {
      return snapshot;
    }
    if (relationField == 'attemptAnswer') {
      return attemptAnswer;
    }
    if (relationField == 'attempt') {
      return attempt;
    }
    if (relationField == 'question') {
      return question;
    }
    return null;
  }
}

class MasteryEvidenceInputInclude extends _is.IncludeObject {
  MasteryEvidenceInputInclude._({
    _ithwqw8e.MasterySnapshotInclude? snapshot,
    _ih3yl5z9.AttemptAnswerInclude? attemptAnswer,
    _i51i7e4f.AssessmentAttemptInclude? attempt,
    _ilpxmz7q.QuestionInclude? question,
  }) {
    _snapshot = snapshot;
    _attemptAnswer = attemptAnswer;
    _attempt = attempt;
    _question = question;
  }

  _ithwqw8e.MasterySnapshotInclude? _snapshot;

  _ih3yl5z9.AttemptAnswerInclude? _attemptAnswer;

  _i51i7e4f.AssessmentAttemptInclude? _attempt;

  _ilpxmz7q.QuestionInclude? _question;

  @override
  Map<String, _is.Include?> get includes => {
    'snapshot': _snapshot,
    'attemptAnswer': _attemptAnswer,
    'attempt': _attempt,
    'question': _question,
  };

  @override
  _is.Table<_is.UuidValue?> get table => MasteryEvidenceInput.t;
}

class MasteryEvidenceInputIncludeList extends _is.IncludeList {
  MasteryEvidenceInputIncludeList._({
    _is.WhereExpressionBuilder<MasteryEvidenceInputTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MasteryEvidenceInput.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => MasteryEvidenceInput.t;
}

class MasteryEvidenceInputRepository {
  const MasteryEvidenceInputRepository._();

  final attachRow = const MasteryEvidenceInputAttachRowRepository._();

  /// Returns a list of [MasteryEvidenceInput]s matching the given query parameters.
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
  Future<List<MasteryEvidenceInput>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MasteryEvidenceInputTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MasteryEvidenceInputTable>? orderBy,
    _is.OrderByListBuilder<MasteryEvidenceInputTable>? orderByList,
    _is.Transaction? transaction,
    MasteryEvidenceInputInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MasteryEvidenceInput>(
      where: where?.call(MasteryEvidenceInput.t),
      orderBy: orderBy?.call(MasteryEvidenceInput.t),
      orderByList: orderByList?.call(MasteryEvidenceInput.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MasteryEvidenceInput]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MasteryEvidenceInput.t`.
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
  _ida.Stream<List<MasteryEvidenceInput>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MasteryEvidenceInputTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MasteryEvidenceInputTable>? orderBy,
    _is.OrderByListBuilder<MasteryEvidenceInputTable>? orderByList,
    MasteryEvidenceInputInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MasteryEvidenceInput>(
      where: where?.call(MasteryEvidenceInput.t),
      orderBy: orderBy?.call(MasteryEvidenceInput.t),
      orderByList: orderByList?.call(MasteryEvidenceInput.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MasteryEvidenceInput] matching the given query parameters.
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
  Future<MasteryEvidenceInput?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MasteryEvidenceInputTable>? where,
    int? offset,
    _is.OrderByBuilder<MasteryEvidenceInputTable>? orderBy,
    _is.OrderByListBuilder<MasteryEvidenceInputTable>? orderByList,
    _is.Transaction? transaction,
    MasteryEvidenceInputInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MasteryEvidenceInput>(
      where: where?.call(MasteryEvidenceInput.t),
      orderBy: orderBy?.call(MasteryEvidenceInput.t),
      orderByList: orderByList?.call(MasteryEvidenceInput.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MasteryEvidenceInput] by its [id] or null if no such row exists.
  Future<MasteryEvidenceInput?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    MasteryEvidenceInputInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MasteryEvidenceInput>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MasteryEvidenceInput]s in the list and returns the inserted rows.
  ///
  /// The returned [MasteryEvidenceInput]s will have their `id` fields set.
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
  Future<List<MasteryEvidenceInput>> insert(
    _is.DatabaseSession session,
    List<MasteryEvidenceInput> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MasteryEvidenceInput>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MasteryEvidenceInput] and returns the inserted row.
  ///
  /// The returned [MasteryEvidenceInput] will have its `id` field set.
  Future<MasteryEvidenceInput> insertRow(
    _is.DatabaseSession session,
    MasteryEvidenceInput row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MasteryEvidenceInput>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MasteryEvidenceInput]s in the list and returns the resulting rows.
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
  /// The returned [MasteryEvidenceInput]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MasteryEvidenceInput>> upsert(
    _is.DatabaseSession session,
    List<MasteryEvidenceInput> rows, {
    required _is.ColumnSelections<MasteryEvidenceInputTable> conflictColumns,
    _is.ColumnSelections<MasteryEvidenceInputTable>? updateColumns,
    _is.WhereExpressionBuilder<MasteryEvidenceInputTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MasteryEvidenceInput>(
      rows,
      conflictColumns: conflictColumns(MasteryEvidenceInput.t),
      updateColumns: updateColumns?.call(MasteryEvidenceInput.t),
      updateWhere: updateWhere?.call(MasteryEvidenceInput.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MasteryEvidenceInput] and returns the resulting row.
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
  /// The returned [MasteryEvidenceInput] will have its `id` field set.
  Future<MasteryEvidenceInput?> upsertRow(
    _is.DatabaseSession session,
    MasteryEvidenceInput row, {
    required _is.ColumnSelections<MasteryEvidenceInputTable> conflictColumns,
    _is.ColumnSelections<MasteryEvidenceInputTable>? updateColumns,
    _is.WhereExpressionBuilder<MasteryEvidenceInputTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MasteryEvidenceInput>(
      row,
      conflictColumns: conflictColumns(MasteryEvidenceInput.t),
      updateColumns: updateColumns?.call(MasteryEvidenceInput.t),
      updateWhere: updateWhere?.call(MasteryEvidenceInput.t),
      transaction: transaction,
    );
  }

  /// Updates all [MasteryEvidenceInput]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MasteryEvidenceInput>> update(
    _is.DatabaseSession session,
    List<MasteryEvidenceInput> rows, {
    _is.ColumnSelections<MasteryEvidenceInputTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MasteryEvidenceInput>(
      rows,
      columns: columns?.call(MasteryEvidenceInput.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MasteryEvidenceInput]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MasteryEvidenceInput> updateRow(
    _is.DatabaseSession session,
    MasteryEvidenceInput row, {
    _is.ColumnSelections<MasteryEvidenceInputTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MasteryEvidenceInput>(
      row,
      columns: columns?.call(MasteryEvidenceInput.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MasteryEvidenceInput] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MasteryEvidenceInput?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<MasteryEvidenceInputUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MasteryEvidenceInput>(
      id,
      columnValues: columnValues(MasteryEvidenceInput.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MasteryEvidenceInput]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MasteryEvidenceInput>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MasteryEvidenceInputUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<MasteryEvidenceInputTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MasteryEvidenceInputTable>? orderBy,
    _is.OrderByListBuilder<MasteryEvidenceInputTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MasteryEvidenceInput>(
      columnValues: columnValues(MasteryEvidenceInput.t.updateTable),
      where: where(MasteryEvidenceInput.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MasteryEvidenceInput.t),
      orderByList: orderByList?.call(MasteryEvidenceInput.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MasteryEvidenceInput]s in the list and returns the deleted rows.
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
  Future<List<MasteryEvidenceInput>> delete(
    _is.DatabaseSession session,
    List<MasteryEvidenceInput> rows, {
    _is.OrderByBuilder<MasteryEvidenceInputTable>? orderBy,
    _is.OrderByListBuilder<MasteryEvidenceInputTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MasteryEvidenceInput>(
      rows,
      orderBy: orderBy?.call(MasteryEvidenceInput.t),
      orderByList: orderByList?.call(MasteryEvidenceInput.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MasteryEvidenceInput].
  Future<MasteryEvidenceInput> deleteRow(
    _is.DatabaseSession session,
    MasteryEvidenceInput row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MasteryEvidenceInput>(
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
  Future<List<MasteryEvidenceInput>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MasteryEvidenceInputTable> where,
    _is.OrderByBuilder<MasteryEvidenceInputTable>? orderBy,
    _is.OrderByListBuilder<MasteryEvidenceInputTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MasteryEvidenceInput>(
      where: where(MasteryEvidenceInput.t),
      orderBy: orderBy?.call(MasteryEvidenceInput.t),
      orderByList: orderByList?.call(MasteryEvidenceInput.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MasteryEvidenceInputTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MasteryEvidenceInput>(
      where: where?.call(MasteryEvidenceInput.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MasteryEvidenceInput] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MasteryEvidenceInputTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MasteryEvidenceInput>(
      where: where(MasteryEvidenceInput.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class MasteryEvidenceInputAttachRowRepository {
  const MasteryEvidenceInputAttachRowRepository._();

  /// Creates a relation between the given [MasteryEvidenceInput] and [MasterySnapshot]
  /// by setting the [MasteryEvidenceInput]'s foreign key `snapshotId` to refer to the [MasterySnapshot].
  Future<void> snapshot(
    _is.DatabaseSession session,
    MasteryEvidenceInput masteryEvidenceInput,
    _ithwqw8e.MasterySnapshot snapshot, {
    _is.Transaction? transaction,
  }) async {
    if (masteryEvidenceInput.id == null) {
      throw ArgumentError.notNull('masteryEvidenceInput.id');
    }
    if (snapshot.id == null) {
      throw ArgumentError.notNull('snapshot.id');
    }

    var $masteryEvidenceInput = masteryEvidenceInput.copyWith(
      snapshotId: snapshot.id,
    );
    await session.db.updateRow<MasteryEvidenceInput>(
      $masteryEvidenceInput,
      columns: [MasteryEvidenceInput.t.snapshotId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [MasteryEvidenceInput] and [AttemptAnswer]
  /// by setting the [MasteryEvidenceInput]'s foreign key `attemptAnswerId` to refer to the [AttemptAnswer].
  Future<void> attemptAnswer(
    _is.DatabaseSession session,
    MasteryEvidenceInput masteryEvidenceInput,
    _ih3yl5z9.AttemptAnswer attemptAnswer, {
    _is.Transaction? transaction,
  }) async {
    if (masteryEvidenceInput.id == null) {
      throw ArgumentError.notNull('masteryEvidenceInput.id');
    }
    if (attemptAnswer.id == null) {
      throw ArgumentError.notNull('attemptAnswer.id');
    }

    var $masteryEvidenceInput = masteryEvidenceInput.copyWith(
      attemptAnswerId: attemptAnswer.id,
    );
    await session.db.updateRow<MasteryEvidenceInput>(
      $masteryEvidenceInput,
      columns: [MasteryEvidenceInput.t.attemptAnswerId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [MasteryEvidenceInput] and [AssessmentAttempt]
  /// by setting the [MasteryEvidenceInput]'s foreign key `attemptId` to refer to the [AssessmentAttempt].
  Future<void> attempt(
    _is.DatabaseSession session,
    MasteryEvidenceInput masteryEvidenceInput,
    _i51i7e4f.AssessmentAttempt attempt, {
    _is.Transaction? transaction,
  }) async {
    if (masteryEvidenceInput.id == null) {
      throw ArgumentError.notNull('masteryEvidenceInput.id');
    }
    if (attempt.id == null) {
      throw ArgumentError.notNull('attempt.id');
    }

    var $masteryEvidenceInput = masteryEvidenceInput.copyWith(
      attemptId: attempt.id,
    );
    await session.db.updateRow<MasteryEvidenceInput>(
      $masteryEvidenceInput,
      columns: [MasteryEvidenceInput.t.attemptId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [MasteryEvidenceInput] and [Question]
  /// by setting the [MasteryEvidenceInput]'s foreign key `questionId` to refer to the [Question].
  Future<void> question(
    _is.DatabaseSession session,
    MasteryEvidenceInput masteryEvidenceInput,
    _ilpxmz7q.Question question, {
    _is.Transaction? transaction,
  }) async {
    if (masteryEvidenceInput.id == null) {
      throw ArgumentError.notNull('masteryEvidenceInput.id');
    }
    if (question.id == null) {
      throw ArgumentError.notNull('question.id');
    }

    var $masteryEvidenceInput = masteryEvidenceInput.copyWith(
      questionId: question.id,
    );
    await session.db.updateRow<MasteryEvidenceInput>(
      $masteryEvidenceInput,
      columns: [MasteryEvidenceInput.t.questionId],
      transaction: transaction,
    );
  }
}
