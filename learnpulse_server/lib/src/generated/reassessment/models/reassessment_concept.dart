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
import '../../concepts/models/concept.dart' as _iirfap5y;
import '../../mastery/models/mastery_snapshot.dart' as _ithwqw8e;
import '../../reassessment/models/reassessment_session.dart' as _imkdn9rj;

/// Server-only target concept included in a [ReassessmentSession] with its
/// persisted baseline snapshot and post-reassessment snapshot references.
abstract class ReassessmentConcept
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  ReassessmentConcept._({
    this.id,
    required this.reassessmentSessionId,
    this.reassessmentSession,
    required this.conceptId,
    this.concept,
    this.baselineSnapshotId,
    this.baselineSnapshot,
    this.reassessmentSnapshotId,
    this.reassessmentSnapshot,
    required this.baselineMasteryPercent,
    required this.targetOrder,
  });

  factory ReassessmentConcept({
    _is.UuidValue? id,
    required _is.UuidValue reassessmentSessionId,
    _imkdn9rj.ReassessmentSession? reassessmentSession,
    required _is.UuidValue conceptId,
    _iirfap5y.Concept? concept,
    _is.UuidValue? baselineSnapshotId,
    _ithwqw8e.MasterySnapshot? baselineSnapshot,
    _is.UuidValue? reassessmentSnapshotId,
    _ithwqw8e.MasterySnapshot? reassessmentSnapshot,
    required double baselineMasteryPercent,
    required int targetOrder,
  }) = _ReassessmentConceptImpl;

  factory ReassessmentConcept.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReassessmentConcept(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      reassessmentSessionId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['reassessmentSessionId'],
      ),
      reassessmentSession: jsonSerialization['reassessmentSession'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_imkdn9rj.ReassessmentSession>(
              jsonSerialization['reassessmentSession'],
            ),
      conceptId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['conceptId'],
      ),
      concept: jsonSerialization['concept'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iirfap5y.Concept>(
              jsonSerialization['concept'],
            ),
      baselineSnapshotId: jsonSerialization['baselineSnapshotId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['baselineSnapshotId'],
            ),
      baselineSnapshot: jsonSerialization['baselineSnapshot'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ithwqw8e.MasterySnapshot>(
              jsonSerialization['baselineSnapshot'],
            ),
      reassessmentSnapshotId:
          jsonSerialization['reassessmentSnapshotId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['reassessmentSnapshotId'],
            ),
      reassessmentSnapshot: jsonSerialization['reassessmentSnapshot'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ithwqw8e.MasterySnapshot>(
              jsonSerialization['reassessmentSnapshot'],
            ),
      baselineMasteryPercent:
          (jsonSerialization['baselineMasteryPercent'] as num).toDouble(),
      targetOrder: jsonSerialization['targetOrder'] as int,
    );
  }

  static final t = ReassessmentConceptTable();

  static const db = ReassessmentConceptRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue reassessmentSessionId;

  _imkdn9rj.ReassessmentSession? reassessmentSession;

  _is.UuidValue conceptId;

  _iirfap5y.Concept? concept;

  _is.UuidValue? baselineSnapshotId;

  _ithwqw8e.MasterySnapshot? baselineSnapshot;

  _is.UuidValue? reassessmentSnapshotId;

  _ithwqw8e.MasterySnapshot? reassessmentSnapshot;

  double baselineMasteryPercent;

  int targetOrder;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [ReassessmentConcept]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ReassessmentConcept copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? reassessmentSessionId,
    _imkdn9rj.ReassessmentSession? reassessmentSession =
        const _UndefinedReassessmentConcept$reassessmentSession(),
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept = const _UndefinedReassessmentConcept$concept(),
    _is.UuidValue? baselineSnapshotId = const _is.$UndefinedUuidValue(),
    _ithwqw8e.MasterySnapshot? baselineSnapshot =
        const _UndefinedReassessmentConcept$baselineSnapshot(),
    _is.UuidValue? reassessmentSnapshotId = const _is.$UndefinedUuidValue(),
    _ithwqw8e.MasterySnapshot? reassessmentSnapshot =
        const _UndefinedReassessmentConcept$baselineSnapshot(),
    double? baselineMasteryPercent,
    int? targetOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReassessmentConcept',
      if (id != null) 'id': id?.toJson(),
      'reassessmentSessionId': reassessmentSessionId.toJson(),
      if (reassessmentSession != null)
        'reassessmentSession': reassessmentSession?.toJson(),
      'conceptId': conceptId.toJson(),
      if (concept != null) 'concept': concept?.toJson(),
      if (baselineSnapshotId != null)
        'baselineSnapshotId': baselineSnapshotId?.toJson(),
      if (baselineSnapshot != null)
        'baselineSnapshot': baselineSnapshot?.toJson(),
      if (reassessmentSnapshotId != null)
        'reassessmentSnapshotId': reassessmentSnapshotId?.toJson(),
      if (reassessmentSnapshot != null)
        'reassessmentSnapshot': reassessmentSnapshot?.toJson(),
      'baselineMasteryPercent': baselineMasteryPercent,
      'targetOrder': targetOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static ReassessmentConceptInclude include({
    _imkdn9rj.ReassessmentSessionInclude? reassessmentSession,
    _iirfap5y.ConceptInclude? concept,
    _ithwqw8e.MasterySnapshotInclude? baselineSnapshot,
    _ithwqw8e.MasterySnapshotInclude? reassessmentSnapshot,
  }) {
    return ReassessmentConceptInclude._(
      reassessmentSession: reassessmentSession,
      concept: concept,
      baselineSnapshot: baselineSnapshot,
      reassessmentSnapshot: reassessmentSnapshot,
    );
  }

  static ReassessmentConceptIncludeList includeList({
    _is.WhereExpressionBuilder<ReassessmentConceptTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReassessmentConceptTable>? orderBy,
    _is.OrderByListBuilder<ReassessmentConceptTable>? orderByList,
    ReassessmentConceptInclude? include,
  }) {
    return ReassessmentConceptIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ReassessmentConcept.t),
      orderByList: orderByList?.call(ReassessmentConcept.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedReassessmentConcept$reassessmentSession
    extends _is.UndefinedSentinel
    implements _imkdn9rj.ReassessmentSession {
  const _UndefinedReassessmentConcept$reassessmentSession();
}

class _UndefinedReassessmentConcept$concept extends _is.UndefinedSentinel
    implements _iirfap5y.Concept {
  const _UndefinedReassessmentConcept$concept();
}

class _UndefinedReassessmentConcept$baselineSnapshot
    extends _is.UndefinedSentinel
    implements _ithwqw8e.MasterySnapshot {
  const _UndefinedReassessmentConcept$baselineSnapshot();
}

class _ReassessmentConceptImpl extends ReassessmentConcept {
  _ReassessmentConceptImpl({
    _is.UuidValue? id,
    required _is.UuidValue reassessmentSessionId,
    _imkdn9rj.ReassessmentSession? reassessmentSession,
    required _is.UuidValue conceptId,
    _iirfap5y.Concept? concept,
    _is.UuidValue? baselineSnapshotId,
    _ithwqw8e.MasterySnapshot? baselineSnapshot,
    _is.UuidValue? reassessmentSnapshotId,
    _ithwqw8e.MasterySnapshot? reassessmentSnapshot,
    required double baselineMasteryPercent,
    required int targetOrder,
  }) : super._(
         id: id,
         reassessmentSessionId: reassessmentSessionId,
         reassessmentSession: reassessmentSession,
         conceptId: conceptId,
         concept: concept,
         baselineSnapshotId: baselineSnapshotId,
         baselineSnapshot: baselineSnapshot,
         reassessmentSnapshotId: reassessmentSnapshotId,
         reassessmentSnapshot: reassessmentSnapshot,
         baselineMasteryPercent: baselineMasteryPercent,
         targetOrder: targetOrder,
       );

  /// Returns a shallow copy of this [ReassessmentConcept]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ReassessmentConcept copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? reassessmentSessionId,
    _imkdn9rj.ReassessmentSession? reassessmentSession =
        const _UndefinedReassessmentConcept$reassessmentSession(),
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept = const _UndefinedReassessmentConcept$concept(),
    _is.UuidValue? baselineSnapshotId = const _is.$UndefinedUuidValue(),
    _ithwqw8e.MasterySnapshot? baselineSnapshot =
        const _UndefinedReassessmentConcept$baselineSnapshot(),
    _is.UuidValue? reassessmentSnapshotId = const _is.$UndefinedUuidValue(),
    _ithwqw8e.MasterySnapshot? reassessmentSnapshot =
        const _UndefinedReassessmentConcept$baselineSnapshot(),
    double? baselineMasteryPercent,
    int? targetOrder,
  }) {
    return ReassessmentConcept(
      id: id is _is.UndefinedSentinel ? this.id : id,
      reassessmentSessionId:
          reassessmentSessionId ?? this.reassessmentSessionId,
      reassessmentSession: reassessmentSession is _is.UndefinedSentinel
          ? this.reassessmentSession?.copyWith()
          : reassessmentSession,
      conceptId: conceptId ?? this.conceptId,
      concept: concept is _is.UndefinedSentinel
          ? this.concept?.copyWith()
          : concept,
      baselineSnapshotId: baselineSnapshotId is _is.UndefinedSentinel
          ? this.baselineSnapshotId
          : baselineSnapshotId,
      baselineSnapshot: baselineSnapshot is _is.UndefinedSentinel
          ? this.baselineSnapshot?.copyWith()
          : baselineSnapshot,
      reassessmentSnapshotId: reassessmentSnapshotId is _is.UndefinedSentinel
          ? this.reassessmentSnapshotId
          : reassessmentSnapshotId,
      reassessmentSnapshot: reassessmentSnapshot is _is.UndefinedSentinel
          ? this.reassessmentSnapshot?.copyWith()
          : reassessmentSnapshot,
      baselineMasteryPercent:
          baselineMasteryPercent ?? this.baselineMasteryPercent,
      targetOrder: targetOrder ?? this.targetOrder,
    );
  }
}

class ReassessmentConceptUpdateTable
    extends _is.UpdateTable<ReassessmentConceptTable> {
  ReassessmentConceptUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> reassessmentSessionId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.reassessmentSessionId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> conceptId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.conceptId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> baselineSnapshotId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.baselineSnapshotId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> reassessmentSnapshotId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.reassessmentSnapshotId,
    value,
  );

  _is.ColumnValue<double, double> baselineMasteryPercent(double value) =>
      _is.ColumnValue(
        table.baselineMasteryPercent,
        value,
      );

  _is.ColumnValue<int, int> targetOrder(int value) => _is.ColumnValue(
    table.targetOrder,
    value,
  );
}

class ReassessmentConceptTable extends _is.Table<_is.UuidValue?> {
  ReassessmentConceptTable({super.tableRelation})
    : super(tableName: 'reassessment_concept') {
    updateTable = ReassessmentConceptUpdateTable(this);
    reassessmentSessionId = _is.ColumnUuid(
      'reassessmentSessionId',
      this,
    );
    conceptId = _is.ColumnUuid(
      'conceptId',
      this,
    );
    baselineSnapshotId = _is.ColumnUuid(
      'baselineSnapshotId',
      this,
    );
    reassessmentSnapshotId = _is.ColumnUuid(
      'reassessmentSnapshotId',
      this,
    );
    baselineMasteryPercent = _is.ColumnDouble(
      'baselineMasteryPercent',
      this,
    );
    targetOrder = _is.ColumnInt(
      'targetOrder',
      this,
    );
  }

  late final ReassessmentConceptUpdateTable updateTable;

  late final _is.ColumnUuid reassessmentSessionId;

  _imkdn9rj.ReassessmentSessionTable? _reassessmentSession;

  late final _is.ColumnUuid conceptId;

  _iirfap5y.ConceptTable? _concept;

  late final _is.ColumnUuid baselineSnapshotId;

  _ithwqw8e.MasterySnapshotTable? _baselineSnapshot;

  late final _is.ColumnUuid reassessmentSnapshotId;

  _ithwqw8e.MasterySnapshotTable? _reassessmentSnapshot;

  late final _is.ColumnDouble baselineMasteryPercent;

  late final _is.ColumnInt targetOrder;

  _imkdn9rj.ReassessmentSessionTable get reassessmentSession {
    if (_reassessmentSession != null) return _reassessmentSession!;
    _reassessmentSession = _is.createRelationTable(
      relationFieldName: 'reassessmentSession',
      field: ReassessmentConcept.t.reassessmentSessionId,
      foreignField: _imkdn9rj.ReassessmentSession.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) => _imkdn9rj.ReassessmentSessionTable(
        tableRelation: foreignTableRelation,
      ),
    );
    return _reassessmentSession!;
  }

  _iirfap5y.ConceptTable get concept {
    if (_concept != null) return _concept!;
    _concept = _is.createRelationTable(
      relationFieldName: 'concept',
      field: ReassessmentConcept.t.conceptId,
      foreignField: _iirfap5y.Concept.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iirfap5y.ConceptTable(tableRelation: foreignTableRelation),
    );
    return _concept!;
  }

  _ithwqw8e.MasterySnapshotTable get baselineSnapshot {
    if (_baselineSnapshot != null) return _baselineSnapshot!;
    _baselineSnapshot = _is.createRelationTable(
      relationFieldName: 'baselineSnapshot',
      field: ReassessmentConcept.t.baselineSnapshotId,
      foreignField: _ithwqw8e.MasterySnapshot.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ithwqw8e.MasterySnapshotTable(tableRelation: foreignTableRelation),
    );
    return _baselineSnapshot!;
  }

  _ithwqw8e.MasterySnapshotTable get reassessmentSnapshot {
    if (_reassessmentSnapshot != null) return _reassessmentSnapshot!;
    _reassessmentSnapshot = _is.createRelationTable(
      relationFieldName: 'reassessmentSnapshot',
      field: ReassessmentConcept.t.reassessmentSnapshotId,
      foreignField: _ithwqw8e.MasterySnapshot.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ithwqw8e.MasterySnapshotTable(tableRelation: foreignTableRelation),
    );
    return _reassessmentSnapshot!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    reassessmentSessionId,
    conceptId,
    baselineSnapshotId,
    reassessmentSnapshotId,
    baselineMasteryPercent,
    targetOrder,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'reassessmentSession') {
      return reassessmentSession;
    }
    if (relationField == 'concept') {
      return concept;
    }
    if (relationField == 'baselineSnapshot') {
      return baselineSnapshot;
    }
    if (relationField == 'reassessmentSnapshot') {
      return reassessmentSnapshot;
    }
    return null;
  }
}

class ReassessmentConceptInclude extends _is.IncludeObject {
  ReassessmentConceptInclude._({
    _imkdn9rj.ReassessmentSessionInclude? reassessmentSession,
    _iirfap5y.ConceptInclude? concept,
    _ithwqw8e.MasterySnapshotInclude? baselineSnapshot,
    _ithwqw8e.MasterySnapshotInclude? reassessmentSnapshot,
  }) {
    _reassessmentSession = reassessmentSession;
    _concept = concept;
    _baselineSnapshot = baselineSnapshot;
    _reassessmentSnapshot = reassessmentSnapshot;
  }

  _imkdn9rj.ReassessmentSessionInclude? _reassessmentSession;

  _iirfap5y.ConceptInclude? _concept;

  _ithwqw8e.MasterySnapshotInclude? _baselineSnapshot;

  _ithwqw8e.MasterySnapshotInclude? _reassessmentSnapshot;

  @override
  Map<String, _is.Include?> get includes => {
    'reassessmentSession': _reassessmentSession,
    'concept': _concept,
    'baselineSnapshot': _baselineSnapshot,
    'reassessmentSnapshot': _reassessmentSnapshot,
  };

  @override
  _is.Table<_is.UuidValue?> get table => ReassessmentConcept.t;
}

class ReassessmentConceptIncludeList extends _is.IncludeList {
  ReassessmentConceptIncludeList._({
    _is.WhereExpressionBuilder<ReassessmentConceptTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ReassessmentConcept.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => ReassessmentConcept.t;
}

class ReassessmentConceptRepository {
  const ReassessmentConceptRepository._();

  final attachRow = const ReassessmentConceptAttachRowRepository._();

  final detachRow = const ReassessmentConceptDetachRowRepository._();

  /// Returns a list of [ReassessmentConcept]s matching the given query parameters.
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
  Future<List<ReassessmentConcept>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReassessmentConceptTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReassessmentConceptTable>? orderBy,
    _is.OrderByListBuilder<ReassessmentConceptTable>? orderByList,
    _is.Transaction? transaction,
    ReassessmentConceptInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ReassessmentConcept>(
      where: where?.call(ReassessmentConcept.t),
      orderBy: orderBy?.call(ReassessmentConcept.t),
      orderByList: orderByList?.call(ReassessmentConcept.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ReassessmentConcept]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ReassessmentConcept.t`.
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
  _ida.Stream<List<ReassessmentConcept>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReassessmentConceptTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReassessmentConceptTable>? orderBy,
    _is.OrderByListBuilder<ReassessmentConceptTable>? orderByList,
    ReassessmentConceptInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ReassessmentConcept>(
      where: where?.call(ReassessmentConcept.t),
      orderBy: orderBy?.call(ReassessmentConcept.t),
      orderByList: orderByList?.call(ReassessmentConcept.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ReassessmentConcept] matching the given query parameters.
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
  Future<ReassessmentConcept?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReassessmentConceptTable>? where,
    int? offset,
    _is.OrderByBuilder<ReassessmentConceptTable>? orderBy,
    _is.OrderByListBuilder<ReassessmentConceptTable>? orderByList,
    _is.Transaction? transaction,
    ReassessmentConceptInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ReassessmentConcept>(
      where: where?.call(ReassessmentConcept.t),
      orderBy: orderBy?.call(ReassessmentConcept.t),
      orderByList: orderByList?.call(ReassessmentConcept.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ReassessmentConcept] by its [id] or null if no such row exists.
  Future<ReassessmentConcept?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    ReassessmentConceptInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ReassessmentConcept>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ReassessmentConcept]s in the list and returns the inserted rows.
  ///
  /// The returned [ReassessmentConcept]s will have their `id` fields set.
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
  Future<List<ReassessmentConcept>> insert(
    _is.DatabaseSession session,
    List<ReassessmentConcept> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ReassessmentConcept>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ReassessmentConcept] and returns the inserted row.
  ///
  /// The returned [ReassessmentConcept] will have its `id` field set.
  Future<ReassessmentConcept> insertRow(
    _is.DatabaseSession session,
    ReassessmentConcept row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ReassessmentConcept>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ReassessmentConcept]s in the list and returns the resulting rows.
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
  /// The returned [ReassessmentConcept]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReassessmentConcept>> upsert(
    _is.DatabaseSession session,
    List<ReassessmentConcept> rows, {
    required _is.ColumnSelections<ReassessmentConceptTable> conflictColumns,
    _is.ColumnSelections<ReassessmentConceptTable>? updateColumns,
    _is.WhereExpressionBuilder<ReassessmentConceptTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ReassessmentConcept>(
      rows,
      conflictColumns: conflictColumns(ReassessmentConcept.t),
      updateColumns: updateColumns?.call(ReassessmentConcept.t),
      updateWhere: updateWhere?.call(ReassessmentConcept.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ReassessmentConcept] and returns the resulting row.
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
  /// The returned [ReassessmentConcept] will have its `id` field set.
  Future<ReassessmentConcept?> upsertRow(
    _is.DatabaseSession session,
    ReassessmentConcept row, {
    required _is.ColumnSelections<ReassessmentConceptTable> conflictColumns,
    _is.ColumnSelections<ReassessmentConceptTable>? updateColumns,
    _is.WhereExpressionBuilder<ReassessmentConceptTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ReassessmentConcept>(
      row,
      conflictColumns: conflictColumns(ReassessmentConcept.t),
      updateColumns: updateColumns?.call(ReassessmentConcept.t),
      updateWhere: updateWhere?.call(ReassessmentConcept.t),
      transaction: transaction,
    );
  }

  /// Updates all [ReassessmentConcept]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReassessmentConcept>> update(
    _is.DatabaseSession session,
    List<ReassessmentConcept> rows, {
    _is.ColumnSelections<ReassessmentConceptTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ReassessmentConcept>(
      rows,
      columns: columns?.call(ReassessmentConcept.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ReassessmentConcept]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ReassessmentConcept> updateRow(
    _is.DatabaseSession session,
    ReassessmentConcept row, {
    _is.ColumnSelections<ReassessmentConceptTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ReassessmentConcept>(
      row,
      columns: columns?.call(ReassessmentConcept.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ReassessmentConcept] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ReassessmentConcept?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<ReassessmentConceptUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ReassessmentConcept>(
      id,
      columnValues: columnValues(ReassessmentConcept.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ReassessmentConcept]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReassessmentConcept>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ReassessmentConceptUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ReassessmentConceptTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReassessmentConceptTable>? orderBy,
    _is.OrderByListBuilder<ReassessmentConceptTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ReassessmentConcept>(
      columnValues: columnValues(ReassessmentConcept.t.updateTable),
      where: where(ReassessmentConcept.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ReassessmentConcept.t),
      orderByList: orderByList?.call(ReassessmentConcept.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ReassessmentConcept]s in the list and returns the deleted rows.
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
  Future<List<ReassessmentConcept>> delete(
    _is.DatabaseSession session,
    List<ReassessmentConcept> rows, {
    _is.OrderByBuilder<ReassessmentConceptTable>? orderBy,
    _is.OrderByListBuilder<ReassessmentConceptTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ReassessmentConcept>(
      rows,
      orderBy: orderBy?.call(ReassessmentConcept.t),
      orderByList: orderByList?.call(ReassessmentConcept.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ReassessmentConcept].
  Future<ReassessmentConcept> deleteRow(
    _is.DatabaseSession session,
    ReassessmentConcept row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ReassessmentConcept>(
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
  Future<List<ReassessmentConcept>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReassessmentConceptTable> where,
    _is.OrderByBuilder<ReassessmentConceptTable>? orderBy,
    _is.OrderByListBuilder<ReassessmentConceptTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ReassessmentConcept>(
      where: where(ReassessmentConcept.t),
      orderBy: orderBy?.call(ReassessmentConcept.t),
      orderByList: orderByList?.call(ReassessmentConcept.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReassessmentConceptTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ReassessmentConcept>(
      where: where?.call(ReassessmentConcept.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ReassessmentConcept] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReassessmentConceptTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ReassessmentConcept>(
      where: where(ReassessmentConcept.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ReassessmentConceptAttachRowRepository {
  const ReassessmentConceptAttachRowRepository._();

  /// Creates a relation between the given [ReassessmentConcept] and [ReassessmentSession]
  /// by setting the [ReassessmentConcept]'s foreign key `reassessmentSessionId` to refer to the [ReassessmentSession].
  Future<void> reassessmentSession(
    _is.DatabaseSession session,
    ReassessmentConcept reassessmentConcept,
    _imkdn9rj.ReassessmentSession reassessmentSession, {
    _is.Transaction? transaction,
  }) async {
    if (reassessmentConcept.id == null) {
      throw ArgumentError.notNull('reassessmentConcept.id');
    }
    if (reassessmentSession.id == null) {
      throw ArgumentError.notNull('reassessmentSession.id');
    }

    var $reassessmentConcept = reassessmentConcept.copyWith(
      reassessmentSessionId: reassessmentSession.id,
    );
    await session.db.updateRow<ReassessmentConcept>(
      $reassessmentConcept,
      columns: [ReassessmentConcept.t.reassessmentSessionId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ReassessmentConcept] and [Concept]
  /// by setting the [ReassessmentConcept]'s foreign key `conceptId` to refer to the [Concept].
  Future<void> concept(
    _is.DatabaseSession session,
    ReassessmentConcept reassessmentConcept,
    _iirfap5y.Concept concept, {
    _is.Transaction? transaction,
  }) async {
    if (reassessmentConcept.id == null) {
      throw ArgumentError.notNull('reassessmentConcept.id');
    }
    if (concept.id == null) {
      throw ArgumentError.notNull('concept.id');
    }

    var $reassessmentConcept = reassessmentConcept.copyWith(
      conceptId: concept.id,
    );
    await session.db.updateRow<ReassessmentConcept>(
      $reassessmentConcept,
      columns: [ReassessmentConcept.t.conceptId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ReassessmentConcept] and [MasterySnapshot]
  /// by setting the [ReassessmentConcept]'s foreign key `baselineSnapshotId` to refer to the [MasterySnapshot].
  Future<void> baselineSnapshot(
    _is.DatabaseSession session,
    ReassessmentConcept reassessmentConcept,
    _ithwqw8e.MasterySnapshot baselineSnapshot, {
    _is.Transaction? transaction,
  }) async {
    if (reassessmentConcept.id == null) {
      throw ArgumentError.notNull('reassessmentConcept.id');
    }
    if (baselineSnapshot.id == null) {
      throw ArgumentError.notNull('baselineSnapshot.id');
    }

    var $reassessmentConcept = reassessmentConcept.copyWith(
      baselineSnapshotId: baselineSnapshot.id,
    );
    await session.db.updateRow<ReassessmentConcept>(
      $reassessmentConcept,
      columns: [ReassessmentConcept.t.baselineSnapshotId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ReassessmentConcept] and [MasterySnapshot]
  /// by setting the [ReassessmentConcept]'s foreign key `reassessmentSnapshotId` to refer to the [MasterySnapshot].
  Future<void> reassessmentSnapshot(
    _is.DatabaseSession session,
    ReassessmentConcept reassessmentConcept,
    _ithwqw8e.MasterySnapshot reassessmentSnapshot, {
    _is.Transaction? transaction,
  }) async {
    if (reassessmentConcept.id == null) {
      throw ArgumentError.notNull('reassessmentConcept.id');
    }
    if (reassessmentSnapshot.id == null) {
      throw ArgumentError.notNull('reassessmentSnapshot.id');
    }

    var $reassessmentConcept = reassessmentConcept.copyWith(
      reassessmentSnapshotId: reassessmentSnapshot.id,
    );
    await session.db.updateRow<ReassessmentConcept>(
      $reassessmentConcept,
      columns: [ReassessmentConcept.t.reassessmentSnapshotId],
      transaction: transaction,
    );
  }
}

class ReassessmentConceptDetachRowRepository {
  const ReassessmentConceptDetachRowRepository._();

  /// Detaches the relation between this [ReassessmentConcept] and the [MasterySnapshot] set in `baselineSnapshot`
  /// by setting the [ReassessmentConcept]'s foreign key `baselineSnapshotId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> baselineSnapshot(
    _is.DatabaseSession session,
    ReassessmentConcept reassessmentConcept, {
    _is.Transaction? transaction,
  }) async {
    if (reassessmentConcept.id == null) {
      throw ArgumentError.notNull('reassessmentConcept.id');
    }

    var $reassessmentConcept = reassessmentConcept.copyWith(
      baselineSnapshotId: null,
    );
    await session.db.updateRow<ReassessmentConcept>(
      $reassessmentConcept,
      columns: [ReassessmentConcept.t.baselineSnapshotId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [ReassessmentConcept] and the [MasterySnapshot] set in `reassessmentSnapshot`
  /// by setting the [ReassessmentConcept]'s foreign key `reassessmentSnapshotId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> reassessmentSnapshot(
    _is.DatabaseSession session,
    ReassessmentConcept reassessmentConcept, {
    _is.Transaction? transaction,
  }) async {
    if (reassessmentConcept.id == null) {
      throw ArgumentError.notNull('reassessmentConcept.id');
    }

    var $reassessmentConcept = reassessmentConcept.copyWith(
      reassessmentSnapshotId: null,
    );
    await session.db.updateRow<ReassessmentConcept>(
      $reassessmentConcept,
      columns: [ReassessmentConcept.t.reassessmentSnapshotId],
      transaction: transaction,
    );
  }
}
