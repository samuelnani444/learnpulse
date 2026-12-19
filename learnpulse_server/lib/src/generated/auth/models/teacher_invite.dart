/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import '../../auth/models/teacher_invite_status.dart' as _ihdqvcvs;

/// Server-only single-use invitation allowing a verified email account to accept
/// [AppRole.teacher].
///
/// Raw invitation tokens are never persisted; only the SHA-256 hex digest is
/// stored in [tokenHash].
abstract class TeacherInvite
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  TeacherInvite._({
    this.id,
    required this.email,
    required this.tokenHash,
    _ihdqvcvs.TeacherInviteStatus? status,
    required this.expiresAt,
    this.issuedByAuthUserId,
    required this.issuedBySource,
    this.acceptedByAuthUserId,
    this.acceptedAt,
    this.revokedByAuthUserId,
    this.revokedAt,
    this.note,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _ihdqvcvs.TeacherInviteStatus.pending,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory TeacherInvite({
    _is.UuidValue? id,
    required String email,
    required String tokenHash,
    _ihdqvcvs.TeacherInviteStatus? status,
    required DateTime expiresAt,
    _is.UuidValue? issuedByAuthUserId,
    required String issuedBySource,
    _is.UuidValue? acceptedByAuthUserId,
    DateTime? acceptedAt,
    _is.UuidValue? revokedByAuthUserId,
    DateTime? revokedAt,
    String? note,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _TeacherInviteImpl;

  factory TeacherInvite.fromJson(Map<String, dynamic> jsonSerialization) {
    return TeacherInvite(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      email: jsonSerialization['email'] as String,
      tokenHash: jsonSerialization['tokenHash'] as String,
      status: jsonSerialization['status'] == null
          ? null
          : _ihdqvcvs.TeacherInviteStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      issuedByAuthUserId: jsonSerialization['issuedByAuthUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['issuedByAuthUserId'],
            ),
      issuedBySource: jsonSerialization['issuedBySource'] as String,
      acceptedByAuthUserId: jsonSerialization['acceptedByAuthUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['acceptedByAuthUserId'],
            ),
      acceptedAt: jsonSerialization['acceptedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['acceptedAt']),
      revokedByAuthUserId: jsonSerialization['revokedByAuthUserId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['revokedByAuthUserId'],
            ),
      revokedAt: jsonSerialization['revokedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['revokedAt']),
      note: jsonSerialization['note'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = TeacherInviteTable();

  static const db = TeacherInviteRepository._();

  @override
  _is.UuidValue? id;

  /// Lower-case trimmed email address bound to this invitation.
  String email;

  /// Lower-case SHA-256 hex digest of the single-use invitation token.
  String tokenHash;

  /// Current lifecycle status.
  _ihdqvcvs.TeacherInviteStatus status;

  /// UTC timestamp after which the invitation can no longer be accepted.
  DateTime expiresAt;

  /// Admin user who issued the invitation (null when issued by server CLI).
  _is.UuidValue? issuedByAuthUserId;

  /// Trusted source that issued the invitation (`admin_endpoint` or `server_cli`).
  String issuedBySource;

  /// Authenticated user who consumed the invitation, if accepted.
  _is.UuidValue? acceptedByAuthUserId;

  /// UTC timestamp when the invitation was accepted.
  DateTime? acceptedAt;

  /// Admin user who revoked the invitation, if revoked.
  _is.UuidValue? revokedByAuthUserId;

  /// UTC timestamp when the invitation was revoked.
  DateTime? revokedAt;

  /// Optional non-secret administrative note (max 240 characters).
  String? note;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [TeacherInvite]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TeacherInvite copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? email,
    String? tokenHash,
    _ihdqvcvs.TeacherInviteStatus? status,
    DateTime? expiresAt,
    _is.UuidValue? issuedByAuthUserId = const _is.$UndefinedUuidValue(),
    String? issuedBySource,
    _is.UuidValue? acceptedByAuthUserId = const _is.$UndefinedUuidValue(),
    DateTime? acceptedAt = const _is.$UndefinedDateTime(),
    _is.UuidValue? revokedByAuthUserId = const _is.$UndefinedUuidValue(),
    DateTime? revokedAt = const _is.$UndefinedDateTime(),
    String? note,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TeacherInvite',
      if (id != null) 'id': id?.toJson(),
      'email': email,
      'tokenHash': tokenHash,
      'status': status.toJson(),
      'expiresAt': expiresAt.toJson(),
      if (issuedByAuthUserId != null)
        'issuedByAuthUserId': issuedByAuthUserId?.toJson(),
      'issuedBySource': issuedBySource,
      if (acceptedByAuthUserId != null)
        'acceptedByAuthUserId': acceptedByAuthUserId?.toJson(),
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
      if (revokedByAuthUserId != null)
        'revokedByAuthUserId': revokedByAuthUserId?.toJson(),
      if (revokedAt != null) 'revokedAt': revokedAt?.toJson(),
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static TeacherInviteInclude include() {
    return TeacherInviteInclude._();
  }

  static TeacherInviteIncludeList includeList({
    _is.WhereExpressionBuilder<TeacherInviteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TeacherInviteTable>? orderBy,
    _is.OrderByListBuilder<TeacherInviteTable>? orderByList,
    TeacherInviteInclude? include,
  }) {
    return TeacherInviteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TeacherInvite.t),
      orderByList: orderByList?.call(TeacherInvite.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TeacherInviteImpl extends TeacherInvite {
  _TeacherInviteImpl({
    _is.UuidValue? id,
    required String email,
    required String tokenHash,
    _ihdqvcvs.TeacherInviteStatus? status,
    required DateTime expiresAt,
    _is.UuidValue? issuedByAuthUserId,
    required String issuedBySource,
    _is.UuidValue? acceptedByAuthUserId,
    DateTime? acceptedAt,
    _is.UuidValue? revokedByAuthUserId,
    DateTime? revokedAt,
    String? note,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         email: email,
         tokenHash: tokenHash,
         status: status,
         expiresAt: expiresAt,
         issuedByAuthUserId: issuedByAuthUserId,
         issuedBySource: issuedBySource,
         acceptedByAuthUserId: acceptedByAuthUserId,
         acceptedAt: acceptedAt,
         revokedByAuthUserId: revokedByAuthUserId,
         revokedAt: revokedAt,
         note: note,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [TeacherInvite]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TeacherInvite copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? email,
    String? tokenHash,
    _ihdqvcvs.TeacherInviteStatus? status,
    DateTime? expiresAt,
    _is.UuidValue? issuedByAuthUserId = const _is.$UndefinedUuidValue(),
    String? issuedBySource,
    _is.UuidValue? acceptedByAuthUserId = const _is.$UndefinedUuidValue(),
    DateTime? acceptedAt = const _is.$UndefinedDateTime(),
    _is.UuidValue? revokedByAuthUserId = const _is.$UndefinedUuidValue(),
    DateTime? revokedAt = const _is.$UndefinedDateTime(),
    Object? note = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TeacherInvite(
      id: id is _is.UndefinedSentinel ? this.id : id,
      email: email ?? this.email,
      tokenHash: tokenHash ?? this.tokenHash,
      status: status ?? this.status,
      expiresAt: expiresAt ?? this.expiresAt,
      issuedByAuthUserId: issuedByAuthUserId is _is.UndefinedSentinel
          ? this.issuedByAuthUserId
          : issuedByAuthUserId,
      issuedBySource: issuedBySource ?? this.issuedBySource,
      acceptedByAuthUserId: acceptedByAuthUserId is _is.UndefinedSentinel
          ? this.acceptedByAuthUserId
          : acceptedByAuthUserId,
      acceptedAt: acceptedAt is _is.UndefinedSentinel
          ? this.acceptedAt
          : acceptedAt,
      revokedByAuthUserId: revokedByAuthUserId is _is.UndefinedSentinel
          ? this.revokedByAuthUserId
          : revokedByAuthUserId,
      revokedAt: revokedAt is _is.UndefinedSentinel
          ? this.revokedAt
          : revokedAt,
      note: note is String? ? note : this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class TeacherInviteUpdateTable extends _is.UpdateTable<TeacherInviteTable> {
  TeacherInviteUpdateTable(super.table);

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> tokenHash(String value) => _is.ColumnValue(
    table.tokenHash,
    value,
  );

  _is.ColumnValue<_ihdqvcvs.TeacherInviteStatus, _ihdqvcvs.TeacherInviteStatus>
  status(_ihdqvcvs.TeacherInviteStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> issuedByAuthUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.issuedByAuthUserId,
    value,
  );

  _is.ColumnValue<String, String> issuedBySource(String value) =>
      _is.ColumnValue(
        table.issuedBySource,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> acceptedByAuthUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.acceptedByAuthUserId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> acceptedAt(DateTime? value) =>
      _is.ColumnValue(
        table.acceptedAt,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> revokedByAuthUserId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.revokedByAuthUserId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> revokedAt(DateTime? value) =>
      _is.ColumnValue(
        table.revokedAt,
        value,
      );

  _is.ColumnValue<String, String> note(String? value) => _is.ColumnValue(
    table.note,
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

class TeacherInviteTable extends _is.Table<_is.UuidValue?> {
  TeacherInviteTable({super.tableRelation})
    : super(tableName: 'teacher_invite') {
    updateTable = TeacherInviteUpdateTable(this);
    email = _is.ColumnString(
      'email',
      this,
    );
    tokenHash = _is.ColumnString(
      'tokenHash',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    issuedByAuthUserId = _is.ColumnUuid(
      'issuedByAuthUserId',
      this,
    );
    issuedBySource = _is.ColumnString(
      'issuedBySource',
      this,
    );
    acceptedByAuthUserId = _is.ColumnUuid(
      'acceptedByAuthUserId',
      this,
    );
    acceptedAt = _is.ColumnDateTime(
      'acceptedAt',
      this,
    );
    revokedByAuthUserId = _is.ColumnUuid(
      'revokedByAuthUserId',
      this,
    );
    revokedAt = _is.ColumnDateTime(
      'revokedAt',
      this,
    );
    note = _is.ColumnString(
      'note',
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

  late final TeacherInviteUpdateTable updateTable;

  /// Lower-case trimmed email address bound to this invitation.
  late final _is.ColumnString email;

  /// Lower-case SHA-256 hex digest of the single-use invitation token.
  late final _is.ColumnString tokenHash;

  /// Current lifecycle status.
  late final _is.ColumnEnum<_ihdqvcvs.TeacherInviteStatus> status;

  /// UTC timestamp after which the invitation can no longer be accepted.
  late final _is.ColumnDateTime expiresAt;

  /// Admin user who issued the invitation (null when issued by server CLI).
  late final _is.ColumnUuid issuedByAuthUserId;

  /// Trusted source that issued the invitation (`admin_endpoint` or `server_cli`).
  late final _is.ColumnString issuedBySource;

  /// Authenticated user who consumed the invitation, if accepted.
  late final _is.ColumnUuid acceptedByAuthUserId;

  /// UTC timestamp when the invitation was accepted.
  late final _is.ColumnDateTime acceptedAt;

  /// Admin user who revoked the invitation, if revoked.
  late final _is.ColumnUuid revokedByAuthUserId;

  /// UTC timestamp when the invitation was revoked.
  late final _is.ColumnDateTime revokedAt;

  /// Optional non-secret administrative note (max 240 characters).
  late final _is.ColumnString note;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    email,
    tokenHash,
    status,
    expiresAt,
    issuedByAuthUserId,
    issuedBySource,
    acceptedByAuthUserId,
    acceptedAt,
    revokedByAuthUserId,
    revokedAt,
    note,
    createdAt,
    updatedAt,
  ];
}

class TeacherInviteInclude extends _is.IncludeObject {
  TeacherInviteInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => TeacherInvite.t;
}

class TeacherInviteIncludeList extends _is.IncludeList {
  TeacherInviteIncludeList._({
    _is.WhereExpressionBuilder<TeacherInviteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TeacherInvite.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => TeacherInvite.t;
}

class TeacherInviteRepository {
  const TeacherInviteRepository._();

  /// Returns a list of [TeacherInvite]s matching the given query parameters.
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
  Future<List<TeacherInvite>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TeacherInviteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TeacherInviteTable>? orderBy,
    _is.OrderByListBuilder<TeacherInviteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TeacherInvite>(
      where: where?.call(TeacherInvite.t),
      orderBy: orderBy?.call(TeacherInvite.t),
      orderByList: orderByList?.call(TeacherInvite.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TeacherInvite]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TeacherInvite.t`.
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
  _ida.Stream<List<TeacherInvite>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TeacherInviteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TeacherInviteTable>? orderBy,
    _is.OrderByListBuilder<TeacherInviteTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TeacherInvite>(
      where: where?.call(TeacherInvite.t),
      orderBy: orderBy?.call(TeacherInvite.t),
      orderByList: orderByList?.call(TeacherInvite.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TeacherInvite] matching the given query parameters.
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
  Future<TeacherInvite?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TeacherInviteTable>? where,
    int? offset,
    _is.OrderByBuilder<TeacherInviteTable>? orderBy,
    _is.OrderByListBuilder<TeacherInviteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TeacherInvite>(
      where: where?.call(TeacherInvite.t),
      orderBy: orderBy?.call(TeacherInvite.t),
      orderByList: orderByList?.call(TeacherInvite.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TeacherInvite] by its [id] or null if no such row exists.
  Future<TeacherInvite?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TeacherInvite>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TeacherInvite]s in the list and returns the inserted rows.
  ///
  /// The returned [TeacherInvite]s will have their `id` fields set.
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
  Future<List<TeacherInvite>> insert(
    _is.DatabaseSession session,
    List<TeacherInvite> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TeacherInvite>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TeacherInvite] and returns the inserted row.
  ///
  /// The returned [TeacherInvite] will have its `id` field set.
  Future<TeacherInvite> insertRow(
    _is.DatabaseSession session,
    TeacherInvite row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TeacherInvite>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TeacherInvite]s in the list and returns the resulting rows.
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
  /// The returned [TeacherInvite]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TeacherInvite>> upsert(
    _is.DatabaseSession session,
    List<TeacherInvite> rows, {
    required _is.ColumnSelections<TeacherInviteTable> conflictColumns,
    _is.ColumnSelections<TeacherInviteTable>? updateColumns,
    _is.WhereExpressionBuilder<TeacherInviteTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TeacherInvite>(
      rows,
      conflictColumns: conflictColumns(TeacherInvite.t),
      updateColumns: updateColumns?.call(TeacherInvite.t),
      updateWhere: updateWhere?.call(TeacherInvite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TeacherInvite] and returns the resulting row.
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
  /// The returned [TeacherInvite] will have its `id` field set.
  Future<TeacherInvite?> upsertRow(
    _is.DatabaseSession session,
    TeacherInvite row, {
    required _is.ColumnSelections<TeacherInviteTable> conflictColumns,
    _is.ColumnSelections<TeacherInviteTable>? updateColumns,
    _is.WhereExpressionBuilder<TeacherInviteTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TeacherInvite>(
      row,
      conflictColumns: conflictColumns(TeacherInvite.t),
      updateColumns: updateColumns?.call(TeacherInvite.t),
      updateWhere: updateWhere?.call(TeacherInvite.t),
      transaction: transaction,
    );
  }

  /// Updates all [TeacherInvite]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TeacherInvite>> update(
    _is.DatabaseSession session,
    List<TeacherInvite> rows, {
    _is.ColumnSelections<TeacherInviteTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TeacherInvite>(
      rows,
      columns: columns?.call(TeacherInvite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TeacherInvite]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TeacherInvite> updateRow(
    _is.DatabaseSession session,
    TeacherInvite row, {
    _is.ColumnSelections<TeacherInviteTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TeacherInvite>(
      row,
      columns: columns?.call(TeacherInvite.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TeacherInvite] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TeacherInvite?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<TeacherInviteUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TeacherInvite>(
      id,
      columnValues: columnValues(TeacherInvite.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TeacherInvite]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TeacherInvite>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TeacherInviteUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TeacherInviteTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TeacherInviteTable>? orderBy,
    _is.OrderByListBuilder<TeacherInviteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TeacherInvite>(
      columnValues: columnValues(TeacherInvite.t.updateTable),
      where: where(TeacherInvite.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TeacherInvite.t),
      orderByList: orderByList?.call(TeacherInvite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TeacherInvite]s in the list and returns the deleted rows.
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
  Future<List<TeacherInvite>> delete(
    _is.DatabaseSession session,
    List<TeacherInvite> rows, {
    _is.OrderByBuilder<TeacherInviteTable>? orderBy,
    _is.OrderByListBuilder<TeacherInviteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TeacherInvite>(
      rows,
      orderBy: orderBy?.call(TeacherInvite.t),
      orderByList: orderByList?.call(TeacherInvite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TeacherInvite].
  Future<TeacherInvite> deleteRow(
    _is.DatabaseSession session,
    TeacherInvite row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TeacherInvite>(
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
  Future<List<TeacherInvite>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TeacherInviteTable> where,
    _is.OrderByBuilder<TeacherInviteTable>? orderBy,
    _is.OrderByListBuilder<TeacherInviteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TeacherInvite>(
      where: where(TeacherInvite.t),
      orderBy: orderBy?.call(TeacherInvite.t),
      orderByList: orderByList?.call(TeacherInvite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TeacherInviteTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TeacherInvite>(
      where: where?.call(TeacherInvite.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TeacherInvite] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TeacherInviteTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TeacherInvite>(
      where: where(TeacherInvite.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
