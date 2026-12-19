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
import '../../concepts/models/concept.dart' as _iirfap5y;
import '../../courses/models/course.dart' as _ihz1wd4b;
import '../../mastery/models/mastery_band.dart' as _idnk340j;

/// Server-only auditable concept mastery snapshot computed deterministically.
abstract class MasterySnapshot
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  MasterySnapshot._({
    this.id,
    required this.studentAuthUserId,
    this.studentAuthUser,
    required this.courseId,
    this.course,
    required this.conceptId,
    this.concept,
    required this.masteryPercent,
    required this.confidence,
    required this.band,
    required this.evidenceCount,
    required this.totalEvidenceWeight,
    required this.formulaVersion,
    bool? isLatest,
    DateTime? computedAt,
  }) : isLatest = isLatest ?? true,
       computedAt = computedAt ?? DateTime.now();

  factory MasterySnapshot({
    _is.UuidValue? id,
    required _is.UuidValue studentAuthUserId,
    _iacs.AuthUser? studentAuthUser,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    required _is.UuidValue conceptId,
    _iirfap5y.Concept? concept,
    required double masteryPercent,
    required double confidence,
    required _idnk340j.MasteryBand band,
    required int evidenceCount,
    required double totalEvidenceWeight,
    required String formulaVersion,
    bool? isLatest,
    DateTime? computedAt,
  }) = _MasterySnapshotImpl;

  factory MasterySnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return MasterySnapshot(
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
      courseId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['courseId'],
      ),
      course: jsonSerialization['course'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_ihz1wd4b.Course>(
              jsonSerialization['course'],
            ),
      conceptId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['conceptId'],
      ),
      concept: jsonSerialization['concept'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iirfap5y.Concept>(
              jsonSerialization['concept'],
            ),
      masteryPercent: (jsonSerialization['masteryPercent'] as num).toDouble(),
      confidence: (jsonSerialization['confidence'] as num).toDouble(),
      band: _idnk340j.MasteryBand.fromJson(
        (jsonSerialization['band'] as String),
      ),
      evidenceCount: jsonSerialization['evidenceCount'] as int,
      totalEvidenceWeight: (jsonSerialization['totalEvidenceWeight'] as num)
          .toDouble(),
      formulaVersion: jsonSerialization['formulaVersion'] as String,
      isLatest: jsonSerialization['isLatest'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isLatest']),
      computedAt: jsonSerialization['computedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['computedAt']),
    );
  }

  static final t = MasterySnapshotTable();

  static const db = MasterySnapshotRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue studentAuthUserId;

  _iacs.AuthUser? studentAuthUser;

  _is.UuidValue courseId;

  _ihz1wd4b.Course? course;

  _is.UuidValue conceptId;

  _iirfap5y.Concept? concept;

  double masteryPercent;

  double confidence;

  _idnk340j.MasteryBand band;

  int evidenceCount;

  double totalEvidenceWeight;

  String formulaVersion;

  bool isLatest;

  DateTime computedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [MasterySnapshot]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MasterySnapshot copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? studentAuthUserId,
    _iacs.AuthUser? studentAuthUser =
        const _UndefinedMasterySnapshot$studentAuthUser(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedMasterySnapshot$course(),
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept = const _UndefinedMasterySnapshot$concept(),
    double? masteryPercent,
    double? confidence,
    _idnk340j.MasteryBand? band,
    int? evidenceCount,
    double? totalEvidenceWeight,
    String? formulaVersion,
    bool? isLatest,
    DateTime? computedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MasterySnapshot',
      if (id != null) 'id': id?.toJson(),
      'studentAuthUserId': studentAuthUserId.toJson(),
      if (studentAuthUser != null) 'studentAuthUser': studentAuthUser?.toJson(),
      'courseId': courseId.toJson(),
      if (course != null) 'course': course?.toJson(),
      'conceptId': conceptId.toJson(),
      if (concept != null) 'concept': concept?.toJson(),
      'masteryPercent': masteryPercent,
      'confidence': confidence,
      'band': band.toJson(),
      'evidenceCount': evidenceCount,
      'totalEvidenceWeight': totalEvidenceWeight,
      'formulaVersion': formulaVersion,
      'isLatest': isLatest,
      'computedAt': computedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static MasterySnapshotInclude include({
    _iacs.AuthUserInclude? studentAuthUser,
    _ihz1wd4b.CourseInclude? course,
    _iirfap5y.ConceptInclude? concept,
  }) {
    return MasterySnapshotInclude._(
      studentAuthUser: studentAuthUser,
      course: course,
      concept: concept,
    );
  }

  static MasterySnapshotIncludeList includeList({
    _is.WhereExpressionBuilder<MasterySnapshotTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MasterySnapshotTable>? orderBy,
    _is.OrderByListBuilder<MasterySnapshotTable>? orderByList,
    MasterySnapshotInclude? include,
  }) {
    return MasterySnapshotIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MasterySnapshot.t),
      orderByList: orderByList?.call(MasterySnapshot.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedMasterySnapshot$studentAuthUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedMasterySnapshot$studentAuthUser();
}

class _UndefinedMasterySnapshot$course extends _is.UndefinedSentinel
    implements _ihz1wd4b.Course {
  const _UndefinedMasterySnapshot$course();
}

class _UndefinedMasterySnapshot$concept extends _is.UndefinedSentinel
    implements _iirfap5y.Concept {
  const _UndefinedMasterySnapshot$concept();
}

class _MasterySnapshotImpl extends MasterySnapshot {
  _MasterySnapshotImpl({
    _is.UuidValue? id,
    required _is.UuidValue studentAuthUserId,
    _iacs.AuthUser? studentAuthUser,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    required _is.UuidValue conceptId,
    _iirfap5y.Concept? concept,
    required double masteryPercent,
    required double confidence,
    required _idnk340j.MasteryBand band,
    required int evidenceCount,
    required double totalEvidenceWeight,
    required String formulaVersion,
    bool? isLatest,
    DateTime? computedAt,
  }) : super._(
         id: id,
         studentAuthUserId: studentAuthUserId,
         studentAuthUser: studentAuthUser,
         courseId: courseId,
         course: course,
         conceptId: conceptId,
         concept: concept,
         masteryPercent: masteryPercent,
         confidence: confidence,
         band: band,
         evidenceCount: evidenceCount,
         totalEvidenceWeight: totalEvidenceWeight,
         formulaVersion: formulaVersion,
         isLatest: isLatest,
         computedAt: computedAt,
       );

  /// Returns a shallow copy of this [MasterySnapshot]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MasterySnapshot copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? studentAuthUserId,
    _iacs.AuthUser? studentAuthUser =
        const _UndefinedMasterySnapshot$studentAuthUser(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedMasterySnapshot$course(),
    _is.UuidValue? conceptId,
    _iirfap5y.Concept? concept = const _UndefinedMasterySnapshot$concept(),
    double? masteryPercent,
    double? confidence,
    _idnk340j.MasteryBand? band,
    int? evidenceCount,
    double? totalEvidenceWeight,
    String? formulaVersion,
    bool? isLatest,
    DateTime? computedAt,
  }) {
    return MasterySnapshot(
      id: id is _is.UndefinedSentinel ? this.id : id,
      studentAuthUserId: studentAuthUserId ?? this.studentAuthUserId,
      studentAuthUser: studentAuthUser is _is.UndefinedSentinel
          ? this.studentAuthUser?.copyWith()
          : studentAuthUser,
      courseId: courseId ?? this.courseId,
      course: course is _is.UndefinedSentinel
          ? this.course?.copyWith()
          : course,
      conceptId: conceptId ?? this.conceptId,
      concept: concept is _is.UndefinedSentinel
          ? this.concept?.copyWith()
          : concept,
      masteryPercent: masteryPercent ?? this.masteryPercent,
      confidence: confidence ?? this.confidence,
      band: band ?? this.band,
      evidenceCount: evidenceCount ?? this.evidenceCount,
      totalEvidenceWeight: totalEvidenceWeight ?? this.totalEvidenceWeight,
      formulaVersion: formulaVersion ?? this.formulaVersion,
      isLatest: isLatest ?? this.isLatest,
      computedAt: computedAt ?? this.computedAt,
    );
  }
}

class MasterySnapshotUpdateTable extends _is.UpdateTable<MasterySnapshotTable> {
  MasterySnapshotUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> studentAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.studentAuthUserId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> courseId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.courseId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> conceptId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.conceptId,
    value,
  );

  _is.ColumnValue<double, double> masteryPercent(double value) =>
      _is.ColumnValue(
        table.masteryPercent,
        value,
      );

  _is.ColumnValue<double, double> confidence(double value) => _is.ColumnValue(
    table.confidence,
    value,
  );

  _is.ColumnValue<_idnk340j.MasteryBand, _idnk340j.MasteryBand> band(
    _idnk340j.MasteryBand value,
  ) => _is.ColumnValue(
    table.band,
    value,
  );

  _is.ColumnValue<int, int> evidenceCount(int value) => _is.ColumnValue(
    table.evidenceCount,
    value,
  );

  _is.ColumnValue<double, double> totalEvidenceWeight(double value) =>
      _is.ColumnValue(
        table.totalEvidenceWeight,
        value,
      );

  _is.ColumnValue<String, String> formulaVersion(String value) =>
      _is.ColumnValue(
        table.formulaVersion,
        value,
      );

  _is.ColumnValue<bool, bool> isLatest(bool value) => _is.ColumnValue(
    table.isLatest,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> computedAt(DateTime value) =>
      _is.ColumnValue(
        table.computedAt,
        value,
      );
}

class MasterySnapshotTable extends _is.Table<_is.UuidValue?> {
  MasterySnapshotTable({super.tableRelation})
    : super(tableName: 'mastery_snapshot') {
    updateTable = MasterySnapshotUpdateTable(this);
    studentAuthUserId = _is.ColumnUuid(
      'studentAuthUserId',
      this,
    );
    courseId = _is.ColumnUuid(
      'courseId',
      this,
    );
    conceptId = _is.ColumnUuid(
      'conceptId',
      this,
    );
    masteryPercent = _is.ColumnDouble(
      'masteryPercent',
      this,
    );
    confidence = _is.ColumnDouble(
      'confidence',
      this,
    );
    band = _is.ColumnEnum(
      'band',
      this,
      _is.EnumSerialization.byName,
    );
    evidenceCount = _is.ColumnInt(
      'evidenceCount',
      this,
    );
    totalEvidenceWeight = _is.ColumnDouble(
      'totalEvidenceWeight',
      this,
    );
    formulaVersion = _is.ColumnString(
      'formulaVersion',
      this,
    );
    isLatest = _is.ColumnBool(
      'isLatest',
      this,
      hasDefault: true,
    );
    computedAt = _is.ColumnDateTime(
      'computedAt',
      this,
      hasDefault: true,
    );
  }

  late final MasterySnapshotUpdateTable updateTable;

  late final _is.ColumnUuid studentAuthUserId;

  _iacs.AuthUserTable? _studentAuthUser;

  late final _is.ColumnUuid courseId;

  _ihz1wd4b.CourseTable? _course;

  late final _is.ColumnUuid conceptId;

  _iirfap5y.ConceptTable? _concept;

  late final _is.ColumnDouble masteryPercent;

  late final _is.ColumnDouble confidence;

  late final _is.ColumnEnum<_idnk340j.MasteryBand> band;

  late final _is.ColumnInt evidenceCount;

  late final _is.ColumnDouble totalEvidenceWeight;

  late final _is.ColumnString formulaVersion;

  late final _is.ColumnBool isLatest;

  late final _is.ColumnDateTime computedAt;

  _iacs.AuthUserTable get studentAuthUser {
    if (_studentAuthUser != null) return _studentAuthUser!;
    _studentAuthUser = _is.createRelationTable(
      relationFieldName: 'studentAuthUser',
      field: MasterySnapshot.t.studentAuthUserId,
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
      field: MasterySnapshot.t.courseId,
      foreignField: _ihz1wd4b.Course.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ihz1wd4b.CourseTable(tableRelation: foreignTableRelation),
    );
    return _course!;
  }

  _iirfap5y.ConceptTable get concept {
    if (_concept != null) return _concept!;
    _concept = _is.createRelationTable(
      relationFieldName: 'concept',
      field: MasterySnapshot.t.conceptId,
      foreignField: _iirfap5y.Concept.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iirfap5y.ConceptTable(tableRelation: foreignTableRelation),
    );
    return _concept!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    studentAuthUserId,
    courseId,
    conceptId,
    masteryPercent,
    confidence,
    band,
    evidenceCount,
    totalEvidenceWeight,
    formulaVersion,
    isLatest,
    computedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'studentAuthUser') {
      return studentAuthUser;
    }
    if (relationField == 'course') {
      return course;
    }
    if (relationField == 'concept') {
      return concept;
    }
    return null;
  }
}

class MasterySnapshotInclude extends _is.IncludeObject {
  MasterySnapshotInclude._({
    _iacs.AuthUserInclude? studentAuthUser,
    _ihz1wd4b.CourseInclude? course,
    _iirfap5y.ConceptInclude? concept,
  }) {
    _studentAuthUser = studentAuthUser;
    _course = course;
    _concept = concept;
  }

  _iacs.AuthUserInclude? _studentAuthUser;

  _ihz1wd4b.CourseInclude? _course;

  _iirfap5y.ConceptInclude? _concept;

  @override
  Map<String, _is.Include?> get includes => {
    'studentAuthUser': _studentAuthUser,
    'course': _course,
    'concept': _concept,
  };

  @override
  _is.Table<_is.UuidValue?> get table => MasterySnapshot.t;
}

class MasterySnapshotIncludeList extends _is.IncludeList {
  MasterySnapshotIncludeList._({
    _is.WhereExpressionBuilder<MasterySnapshotTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MasterySnapshot.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => MasterySnapshot.t;
}

class MasterySnapshotRepository {
  const MasterySnapshotRepository._();

  final attachRow = const MasterySnapshotAttachRowRepository._();

  /// Returns a list of [MasterySnapshot]s matching the given query parameters.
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
  Future<List<MasterySnapshot>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MasterySnapshotTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MasterySnapshotTable>? orderBy,
    _is.OrderByListBuilder<MasterySnapshotTable>? orderByList,
    _is.Transaction? transaction,
    MasterySnapshotInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MasterySnapshot>(
      where: where?.call(MasterySnapshot.t),
      orderBy: orderBy?.call(MasterySnapshot.t),
      orderByList: orderByList?.call(MasterySnapshot.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MasterySnapshot]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MasterySnapshot.t`.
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
  _ida.Stream<List<MasterySnapshot>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MasterySnapshotTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MasterySnapshotTable>? orderBy,
    _is.OrderByListBuilder<MasterySnapshotTable>? orderByList,
    MasterySnapshotInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MasterySnapshot>(
      where: where?.call(MasterySnapshot.t),
      orderBy: orderBy?.call(MasterySnapshot.t),
      orderByList: orderByList?.call(MasterySnapshot.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MasterySnapshot] matching the given query parameters.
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
  Future<MasterySnapshot?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MasterySnapshotTable>? where,
    int? offset,
    _is.OrderByBuilder<MasterySnapshotTable>? orderBy,
    _is.OrderByListBuilder<MasterySnapshotTable>? orderByList,
    _is.Transaction? transaction,
    MasterySnapshotInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MasterySnapshot>(
      where: where?.call(MasterySnapshot.t),
      orderBy: orderBy?.call(MasterySnapshot.t),
      orderByList: orderByList?.call(MasterySnapshot.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MasterySnapshot] by its [id] or null if no such row exists.
  Future<MasterySnapshot?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    MasterySnapshotInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MasterySnapshot>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MasterySnapshot]s in the list and returns the inserted rows.
  ///
  /// The returned [MasterySnapshot]s will have their `id` fields set.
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
  Future<List<MasterySnapshot>> insert(
    _is.DatabaseSession session,
    List<MasterySnapshot> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MasterySnapshot>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MasterySnapshot] and returns the inserted row.
  ///
  /// The returned [MasterySnapshot] will have its `id` field set.
  Future<MasterySnapshot> insertRow(
    _is.DatabaseSession session,
    MasterySnapshot row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MasterySnapshot>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MasterySnapshot]s in the list and returns the resulting rows.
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
  /// The returned [MasterySnapshot]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MasterySnapshot>> upsert(
    _is.DatabaseSession session,
    List<MasterySnapshot> rows, {
    required _is.ColumnSelections<MasterySnapshotTable> conflictColumns,
    _is.ColumnSelections<MasterySnapshotTable>? updateColumns,
    _is.WhereExpressionBuilder<MasterySnapshotTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MasterySnapshot>(
      rows,
      conflictColumns: conflictColumns(MasterySnapshot.t),
      updateColumns: updateColumns?.call(MasterySnapshot.t),
      updateWhere: updateWhere?.call(MasterySnapshot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MasterySnapshot] and returns the resulting row.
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
  /// The returned [MasterySnapshot] will have its `id` field set.
  Future<MasterySnapshot?> upsertRow(
    _is.DatabaseSession session,
    MasterySnapshot row, {
    required _is.ColumnSelections<MasterySnapshotTable> conflictColumns,
    _is.ColumnSelections<MasterySnapshotTable>? updateColumns,
    _is.WhereExpressionBuilder<MasterySnapshotTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MasterySnapshot>(
      row,
      conflictColumns: conflictColumns(MasterySnapshot.t),
      updateColumns: updateColumns?.call(MasterySnapshot.t),
      updateWhere: updateWhere?.call(MasterySnapshot.t),
      transaction: transaction,
    );
  }

  /// Updates all [MasterySnapshot]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MasterySnapshot>> update(
    _is.DatabaseSession session,
    List<MasterySnapshot> rows, {
    _is.ColumnSelections<MasterySnapshotTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MasterySnapshot>(
      rows,
      columns: columns?.call(MasterySnapshot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MasterySnapshot]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MasterySnapshot> updateRow(
    _is.DatabaseSession session,
    MasterySnapshot row, {
    _is.ColumnSelections<MasterySnapshotTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MasterySnapshot>(
      row,
      columns: columns?.call(MasterySnapshot.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MasterySnapshot] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MasterySnapshot?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<MasterySnapshotUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MasterySnapshot>(
      id,
      columnValues: columnValues(MasterySnapshot.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MasterySnapshot]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MasterySnapshot>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MasterySnapshotUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<MasterySnapshotTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MasterySnapshotTable>? orderBy,
    _is.OrderByListBuilder<MasterySnapshotTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MasterySnapshot>(
      columnValues: columnValues(MasterySnapshot.t.updateTable),
      where: where(MasterySnapshot.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MasterySnapshot.t),
      orderByList: orderByList?.call(MasterySnapshot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MasterySnapshot]s in the list and returns the deleted rows.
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
  Future<List<MasterySnapshot>> delete(
    _is.DatabaseSession session,
    List<MasterySnapshot> rows, {
    _is.OrderByBuilder<MasterySnapshotTable>? orderBy,
    _is.OrderByListBuilder<MasterySnapshotTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MasterySnapshot>(
      rows,
      orderBy: orderBy?.call(MasterySnapshot.t),
      orderByList: orderByList?.call(MasterySnapshot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MasterySnapshot].
  Future<MasterySnapshot> deleteRow(
    _is.DatabaseSession session,
    MasterySnapshot row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MasterySnapshot>(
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
  Future<List<MasterySnapshot>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MasterySnapshotTable> where,
    _is.OrderByBuilder<MasterySnapshotTable>? orderBy,
    _is.OrderByListBuilder<MasterySnapshotTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MasterySnapshot>(
      where: where(MasterySnapshot.t),
      orderBy: orderBy?.call(MasterySnapshot.t),
      orderByList: orderByList?.call(MasterySnapshot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MasterySnapshotTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MasterySnapshot>(
      where: where?.call(MasterySnapshot.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MasterySnapshot] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MasterySnapshotTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MasterySnapshot>(
      where: where(MasterySnapshot.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class MasterySnapshotAttachRowRepository {
  const MasterySnapshotAttachRowRepository._();

  /// Creates a relation between the given [MasterySnapshot] and [AuthUser]
  /// by setting the [MasterySnapshot]'s foreign key `studentAuthUserId` to refer to the [AuthUser].
  Future<void> studentAuthUser(
    _is.DatabaseSession session,
    MasterySnapshot masterySnapshot,
    _iacs.AuthUser studentAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (masterySnapshot.id == null) {
      throw ArgumentError.notNull('masterySnapshot.id');
    }
    if (studentAuthUser.id == null) {
      throw ArgumentError.notNull('studentAuthUser.id');
    }

    var $masterySnapshot = masterySnapshot.copyWith(
      studentAuthUserId: studentAuthUser.id,
    );
    await session.db.updateRow<MasterySnapshot>(
      $masterySnapshot,
      columns: [MasterySnapshot.t.studentAuthUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [MasterySnapshot] and [Course]
  /// by setting the [MasterySnapshot]'s foreign key `courseId` to refer to the [Course].
  Future<void> course(
    _is.DatabaseSession session,
    MasterySnapshot masterySnapshot,
    _ihz1wd4b.Course course, {
    _is.Transaction? transaction,
  }) async {
    if (masterySnapshot.id == null) {
      throw ArgumentError.notNull('masterySnapshot.id');
    }
    if (course.id == null) {
      throw ArgumentError.notNull('course.id');
    }

    var $masterySnapshot = masterySnapshot.copyWith(courseId: course.id);
    await session.db.updateRow<MasterySnapshot>(
      $masterySnapshot,
      columns: [MasterySnapshot.t.courseId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [MasterySnapshot] and [Concept]
  /// by setting the [MasterySnapshot]'s foreign key `conceptId` to refer to the [Concept].
  Future<void> concept(
    _is.DatabaseSession session,
    MasterySnapshot masterySnapshot,
    _iirfap5y.Concept concept, {
    _is.Transaction? transaction,
  }) async {
    if (masterySnapshot.id == null) {
      throw ArgumentError.notNull('masterySnapshot.id');
    }
    if (concept.id == null) {
      throw ArgumentError.notNull('concept.id');
    }

    var $masterySnapshot = masterySnapshot.copyWith(conceptId: concept.id);
    await session.db.updateRow<MasterySnapshot>(
      $masterySnapshot,
      columns: [MasterySnapshot.t.conceptId],
      transaction: transaction,
    );
  }
}
