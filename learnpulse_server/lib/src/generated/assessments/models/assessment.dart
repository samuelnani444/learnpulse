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
import '../../assessments/models/assessment_status.dart' as _i3bnixtn;
import '../../assessments/models/assessment_type.dart' as _ig4wdebl;
import '../../courses/models/course.dart' as _ihz1wd4b;
import '../../courses/models/subject.dart' as _i1qu2k0y;

/// Server-only assessment record owned by a course teacher.
abstract class Assessment
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  Assessment._({
    this.id,
    required this.courseId,
    this.course,
    this.subjectId,
    this.subject,
    required this.teacherAuthUserId,
    this.teacherAuthUser,
    required this.title,
    this.description,
    required this.type,
    _i3bnixtn.AssessmentStatus? status,
    double? totalMarks,
    this.timeLimitMinutes,
    this.dueAt,
    int? questionCount,
    DateTime? createdAt,
    this.publishedAt,
    DateTime? updatedAt,
  }) : status = status ?? _i3bnixtn.AssessmentStatus.draft,
       totalMarks = totalMarks ?? 0.0,
       questionCount = questionCount ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Assessment({
    _is.UuidValue? id,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    _is.UuidValue? subjectId,
    _i1qu2k0y.Subject? subject,
    required _is.UuidValue teacherAuthUserId,
    _iacs.AuthUser? teacherAuthUser,
    required String title,
    String? description,
    required _ig4wdebl.AssessmentType type,
    _i3bnixtn.AssessmentStatus? status,
    double? totalMarks,
    int? timeLimitMinutes,
    DateTime? dueAt,
    int? questionCount,
    DateTime? createdAt,
    DateTime? publishedAt,
    DateTime? updatedAt,
  }) = _AssessmentImpl;

  factory Assessment.fromJson(Map<String, dynamic> jsonSerialization) {
    return Assessment(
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
      subjectId: jsonSerialization['subjectId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['subjectId']),
      subject: jsonSerialization['subject'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i1qu2k0y.Subject>(
              jsonSerialization['subject'],
            ),
      teacherAuthUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['teacherAuthUserId'],
      ),
      teacherAuthUser: jsonSerialization['teacherAuthUser'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['teacherAuthUser'],
            ),
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String?,
      type: _ig4wdebl.AssessmentType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      status: jsonSerialization['status'] == null
          ? null
          : _i3bnixtn.AssessmentStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      totalMarks: (jsonSerialization['totalMarks'] as num?)?.toDouble(),
      timeLimitMinutes: jsonSerialization['timeLimitMinutes'] as int?,
      dueAt: jsonSerialization['dueAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['dueAt']),
      questionCount: jsonSerialization['questionCount'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      publishedAt: jsonSerialization['publishedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['publishedAt'],
            ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = AssessmentTable();

  static const db = AssessmentRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue courseId;

  _ihz1wd4b.Course? course;

  _is.UuidValue? subjectId;

  _i1qu2k0y.Subject? subject;

  _is.UuidValue teacherAuthUserId;

  _iacs.AuthUser? teacherAuthUser;

  String title;

  String? description;

  _ig4wdebl.AssessmentType type;

  _i3bnixtn.AssessmentStatus status;

  double totalMarks;

  int? timeLimitMinutes;

  DateTime? dueAt;

  int questionCount;

  DateTime createdAt;

  DateTime? publishedAt;

  DateTime updatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Assessment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Assessment copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedAssessment$course(),
    _is.UuidValue? subjectId = const _is.$UndefinedUuidValue(),
    _i1qu2k0y.Subject? subject = const _UndefinedAssessment$subject(),
    _is.UuidValue? teacherAuthUserId,
    _iacs.AuthUser? teacherAuthUser =
        const _UndefinedAssessment$teacherAuthUser(),
    String? title,
    String? description,
    _ig4wdebl.AssessmentType? type,
    _i3bnixtn.AssessmentStatus? status,
    double? totalMarks,
    int? timeLimitMinutes,
    DateTime? dueAt = const _is.$UndefinedDateTime(),
    int? questionCount,
    DateTime? createdAt,
    DateTime? publishedAt = const _is.$UndefinedDateTime(),
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Assessment',
      if (id != null) 'id': id?.toJson(),
      'courseId': courseId.toJson(),
      if (course != null) 'course': course?.toJson(),
      if (subjectId != null) 'subjectId': subjectId?.toJson(),
      if (subject != null) 'subject': subject?.toJson(),
      'teacherAuthUserId': teacherAuthUserId.toJson(),
      if (teacherAuthUser != null) 'teacherAuthUser': teacherAuthUser?.toJson(),
      'title': title,
      if (description != null) 'description': description,
      'type': type.toJson(),
      'status': status.toJson(),
      'totalMarks': totalMarks,
      if (timeLimitMinutes != null) 'timeLimitMinutes': timeLimitMinutes,
      if (dueAt != null) 'dueAt': dueAt?.toJson(),
      'questionCount': questionCount,
      'createdAt': createdAt.toJson(),
      if (publishedAt != null) 'publishedAt': publishedAt?.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static AssessmentInclude include({
    _ihz1wd4b.CourseInclude? course,
    _i1qu2k0y.SubjectInclude? subject,
    _iacs.AuthUserInclude? teacherAuthUser,
  }) {
    return AssessmentInclude._(
      course: course,
      subject: subject,
      teacherAuthUser: teacherAuthUser,
    );
  }

  static AssessmentIncludeList includeList({
    _is.WhereExpressionBuilder<AssessmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssessmentTable>? orderBy,
    _is.OrderByListBuilder<AssessmentTable>? orderByList,
    AssessmentInclude? include,
  }) {
    return AssessmentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Assessment.t),
      orderByList: orderByList?.call(Assessment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedAssessment$course extends _is.UndefinedSentinel
    implements _ihz1wd4b.Course {
  const _UndefinedAssessment$course();
}

class _UndefinedAssessment$subject extends _is.UndefinedSentinel
    implements _i1qu2k0y.Subject {
  const _UndefinedAssessment$subject();
}

class _UndefinedAssessment$teacherAuthUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedAssessment$teacherAuthUser();
}

class _AssessmentImpl extends Assessment {
  _AssessmentImpl({
    _is.UuidValue? id,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    _is.UuidValue? subjectId,
    _i1qu2k0y.Subject? subject,
    required _is.UuidValue teacherAuthUserId,
    _iacs.AuthUser? teacherAuthUser,
    required String title,
    String? description,
    required _ig4wdebl.AssessmentType type,
    _i3bnixtn.AssessmentStatus? status,
    double? totalMarks,
    int? timeLimitMinutes,
    DateTime? dueAt,
    int? questionCount,
    DateTime? createdAt,
    DateTime? publishedAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         courseId: courseId,
         course: course,
         subjectId: subjectId,
         subject: subject,
         teacherAuthUserId: teacherAuthUserId,
         teacherAuthUser: teacherAuthUser,
         title: title,
         description: description,
         type: type,
         status: status,
         totalMarks: totalMarks,
         timeLimitMinutes: timeLimitMinutes,
         dueAt: dueAt,
         questionCount: questionCount,
         createdAt: createdAt,
         publishedAt: publishedAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Assessment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Assessment copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedAssessment$course(),
    _is.UuidValue? subjectId = const _is.$UndefinedUuidValue(),
    _i1qu2k0y.Subject? subject = const _UndefinedAssessment$subject(),
    _is.UuidValue? teacherAuthUserId,
    _iacs.AuthUser? teacherAuthUser =
        const _UndefinedAssessment$teacherAuthUser(),
    String? title,
    Object? description = _Undefined,
    _ig4wdebl.AssessmentType? type,
    _i3bnixtn.AssessmentStatus? status,
    double? totalMarks,
    Object? timeLimitMinutes = _Undefined,
    DateTime? dueAt = const _is.$UndefinedDateTime(),
    int? questionCount,
    DateTime? createdAt,
    DateTime? publishedAt = const _is.$UndefinedDateTime(),
    DateTime? updatedAt,
  }) {
    return Assessment(
      id: id is _is.UndefinedSentinel ? this.id : id,
      courseId: courseId ?? this.courseId,
      course: course is _is.UndefinedSentinel
          ? this.course?.copyWith()
          : course,
      subjectId: subjectId is _is.UndefinedSentinel
          ? this.subjectId
          : subjectId,
      subject: subject is _is.UndefinedSentinel
          ? this.subject?.copyWith()
          : subject,
      teacherAuthUserId: teacherAuthUserId ?? this.teacherAuthUserId,
      teacherAuthUser: teacherAuthUser is _is.UndefinedSentinel
          ? this.teacherAuthUser?.copyWith()
          : teacherAuthUser,
      title: title ?? this.title,
      description: description is String? ? description : this.description,
      type: type ?? this.type,
      status: status ?? this.status,
      totalMarks: totalMarks ?? this.totalMarks,
      timeLimitMinutes: timeLimitMinutes is int?
          ? timeLimitMinutes
          : this.timeLimitMinutes,
      dueAt: dueAt is _is.UndefinedSentinel ? this.dueAt : dueAt,
      questionCount: questionCount ?? this.questionCount,
      createdAt: createdAt ?? this.createdAt,
      publishedAt: publishedAt is _is.UndefinedSentinel
          ? this.publishedAt
          : publishedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class AssessmentUpdateTable extends _is.UpdateTable<AssessmentTable> {
  AssessmentUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> courseId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.courseId,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> subjectId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.subjectId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> teacherAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.teacherAuthUserId,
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

  _is.ColumnValue<_ig4wdebl.AssessmentType, _ig4wdebl.AssessmentType> type(
    _ig4wdebl.AssessmentType value,
  ) => _is.ColumnValue(
    table.type,
    value,
  );

  _is.ColumnValue<_i3bnixtn.AssessmentStatus, _i3bnixtn.AssessmentStatus>
  status(_i3bnixtn.AssessmentStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<double, double> totalMarks(double value) => _is.ColumnValue(
    table.totalMarks,
    value,
  );

  _is.ColumnValue<int, int> timeLimitMinutes(int? value) => _is.ColumnValue(
    table.timeLimitMinutes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> dueAt(DateTime? value) => _is.ColumnValue(
    table.dueAt,
    value,
  );

  _is.ColumnValue<int, int> questionCount(int value) => _is.ColumnValue(
    table.questionCount,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> publishedAt(DateTime? value) =>
      _is.ColumnValue(
        table.publishedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class AssessmentTable extends _is.Table<_is.UuidValue?> {
  AssessmentTable({super.tableRelation}) : super(tableName: 'assessment') {
    updateTable = AssessmentUpdateTable(this);
    courseId = _is.ColumnUuid(
      'courseId',
      this,
    );
    subjectId = _is.ColumnUuid(
      'subjectId',
      this,
    );
    teacherAuthUserId = _is.ColumnUuid(
      'teacherAuthUserId',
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
    type = _is.ColumnEnum(
      'type',
      this,
      _is.EnumSerialization.byName,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    totalMarks = _is.ColumnDouble(
      'totalMarks',
      this,
      hasDefault: true,
    );
    timeLimitMinutes = _is.ColumnInt(
      'timeLimitMinutes',
      this,
    );
    dueAt = _is.ColumnDateTime(
      'dueAt',
      this,
    );
    questionCount = _is.ColumnInt(
      'questionCount',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    publishedAt = _is.ColumnDateTime(
      'publishedAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final AssessmentUpdateTable updateTable;

  late final _is.ColumnUuid courseId;

  _ihz1wd4b.CourseTable? _course;

  late final _is.ColumnUuid subjectId;

  _i1qu2k0y.SubjectTable? _subject;

  late final _is.ColumnUuid teacherAuthUserId;

  _iacs.AuthUserTable? _teacherAuthUser;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnEnum<_ig4wdebl.AssessmentType> type;

  late final _is.ColumnEnum<_i3bnixtn.AssessmentStatus> status;

  late final _is.ColumnDouble totalMarks;

  late final _is.ColumnInt timeLimitMinutes;

  late final _is.ColumnDateTime dueAt;

  late final _is.ColumnInt questionCount;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime publishedAt;

  late final _is.ColumnDateTime updatedAt;

  _ihz1wd4b.CourseTable get course {
    if (_course != null) return _course!;
    _course = _is.createRelationTable(
      relationFieldName: 'course',
      field: Assessment.t.courseId,
      foreignField: _ihz1wd4b.Course.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ihz1wd4b.CourseTable(tableRelation: foreignTableRelation),
    );
    return _course!;
  }

  _i1qu2k0y.SubjectTable get subject {
    if (_subject != null) return _subject!;
    _subject = _is.createRelationTable(
      relationFieldName: 'subject',
      field: Assessment.t.subjectId,
      foreignField: _i1qu2k0y.Subject.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i1qu2k0y.SubjectTable(tableRelation: foreignTableRelation),
    );
    return _subject!;
  }

  _iacs.AuthUserTable get teacherAuthUser {
    if (_teacherAuthUser != null) return _teacherAuthUser!;
    _teacherAuthUser = _is.createRelationTable(
      relationFieldName: 'teacherAuthUser',
      field: Assessment.t.teacherAuthUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _teacherAuthUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    courseId,
    subjectId,
    teacherAuthUserId,
    title,
    description,
    type,
    status,
    totalMarks,
    timeLimitMinutes,
    dueAt,
    questionCount,
    createdAt,
    publishedAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'course') {
      return course;
    }
    if (relationField == 'subject') {
      return subject;
    }
    if (relationField == 'teacherAuthUser') {
      return teacherAuthUser;
    }
    return null;
  }
}

class AssessmentInclude extends _is.IncludeObject {
  AssessmentInclude._({
    _ihz1wd4b.CourseInclude? course,
    _i1qu2k0y.SubjectInclude? subject,
    _iacs.AuthUserInclude? teacherAuthUser,
  }) {
    _course = course;
    _subject = subject;
    _teacherAuthUser = teacherAuthUser;
  }

  _ihz1wd4b.CourseInclude? _course;

  _i1qu2k0y.SubjectInclude? _subject;

  _iacs.AuthUserInclude? _teacherAuthUser;

  @override
  Map<String, _is.Include?> get includes => {
    'course': _course,
    'subject': _subject,
    'teacherAuthUser': _teacherAuthUser,
  };

  @override
  _is.Table<_is.UuidValue?> get table => Assessment.t;
}

class AssessmentIncludeList extends _is.IncludeList {
  AssessmentIncludeList._({
    _is.WhereExpressionBuilder<AssessmentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Assessment.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Assessment.t;
}

class AssessmentRepository {
  const AssessmentRepository._();

  final attachRow = const AssessmentAttachRowRepository._();

  final detachRow = const AssessmentDetachRowRepository._();

  /// Returns a list of [Assessment]s matching the given query parameters.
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
  Future<List<Assessment>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssessmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssessmentTable>? orderBy,
    _is.OrderByListBuilder<AssessmentTable>? orderByList,
    _is.Transaction? transaction,
    AssessmentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Assessment>(
      where: where?.call(Assessment.t),
      orderBy: orderBy?.call(Assessment.t),
      orderByList: orderByList?.call(Assessment.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Assessment]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Assessment.t`.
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
  _ida.Stream<List<Assessment>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssessmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssessmentTable>? orderBy,
    _is.OrderByListBuilder<AssessmentTable>? orderByList,
    AssessmentInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Assessment>(
      where: where?.call(Assessment.t),
      orderBy: orderBy?.call(Assessment.t),
      orderByList: orderByList?.call(Assessment.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Assessment] matching the given query parameters.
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
  Future<Assessment?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssessmentTable>? where,
    int? offset,
    _is.OrderByBuilder<AssessmentTable>? orderBy,
    _is.OrderByListBuilder<AssessmentTable>? orderByList,
    _is.Transaction? transaction,
    AssessmentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Assessment>(
      where: where?.call(Assessment.t),
      orderBy: orderBy?.call(Assessment.t),
      orderByList: orderByList?.call(Assessment.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Assessment] by its [id] or null if no such row exists.
  Future<Assessment?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    AssessmentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Assessment>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Assessment]s in the list and returns the inserted rows.
  ///
  /// The returned [Assessment]s will have their `id` fields set.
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
  Future<List<Assessment>> insert(
    _is.DatabaseSession session,
    List<Assessment> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Assessment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Assessment] and returns the inserted row.
  ///
  /// The returned [Assessment] will have its `id` field set.
  Future<Assessment> insertRow(
    _is.DatabaseSession session,
    Assessment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Assessment>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Assessment]s in the list and returns the resulting rows.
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
  /// The returned [Assessment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Assessment>> upsert(
    _is.DatabaseSession session,
    List<Assessment> rows, {
    required _is.ColumnSelections<AssessmentTable> conflictColumns,
    _is.ColumnSelections<AssessmentTable>? updateColumns,
    _is.WhereExpressionBuilder<AssessmentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Assessment>(
      rows,
      conflictColumns: conflictColumns(Assessment.t),
      updateColumns: updateColumns?.call(Assessment.t),
      updateWhere: updateWhere?.call(Assessment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Assessment] and returns the resulting row.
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
  /// The returned [Assessment] will have its `id` field set.
  Future<Assessment?> upsertRow(
    _is.DatabaseSession session,
    Assessment row, {
    required _is.ColumnSelections<AssessmentTable> conflictColumns,
    _is.ColumnSelections<AssessmentTable>? updateColumns,
    _is.WhereExpressionBuilder<AssessmentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Assessment>(
      row,
      conflictColumns: conflictColumns(Assessment.t),
      updateColumns: updateColumns?.call(Assessment.t),
      updateWhere: updateWhere?.call(Assessment.t),
      transaction: transaction,
    );
  }

  /// Updates all [Assessment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Assessment>> update(
    _is.DatabaseSession session,
    List<Assessment> rows, {
    _is.ColumnSelections<AssessmentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Assessment>(
      rows,
      columns: columns?.call(Assessment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Assessment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Assessment> updateRow(
    _is.DatabaseSession session,
    Assessment row, {
    _is.ColumnSelections<AssessmentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Assessment>(
      row,
      columns: columns?.call(Assessment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Assessment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Assessment?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<AssessmentUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Assessment>(
      id,
      columnValues: columnValues(Assessment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Assessment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Assessment>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AssessmentUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AssessmentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssessmentTable>? orderBy,
    _is.OrderByListBuilder<AssessmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Assessment>(
      columnValues: columnValues(Assessment.t.updateTable),
      where: where(Assessment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Assessment.t),
      orderByList: orderByList?.call(Assessment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Assessment]s in the list and returns the deleted rows.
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
  Future<List<Assessment>> delete(
    _is.DatabaseSession session,
    List<Assessment> rows, {
    _is.OrderByBuilder<AssessmentTable>? orderBy,
    _is.OrderByListBuilder<AssessmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Assessment>(
      rows,
      orderBy: orderBy?.call(Assessment.t),
      orderByList: orderByList?.call(Assessment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Assessment].
  Future<Assessment> deleteRow(
    _is.DatabaseSession session,
    Assessment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Assessment>(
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
  Future<List<Assessment>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AssessmentTable> where,
    _is.OrderByBuilder<AssessmentTable>? orderBy,
    _is.OrderByListBuilder<AssessmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Assessment>(
      where: where(Assessment.t),
      orderBy: orderBy?.call(Assessment.t),
      orderByList: orderByList?.call(Assessment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssessmentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Assessment>(
      where: where?.call(Assessment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Assessment] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AssessmentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Assessment>(
      where: where(Assessment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class AssessmentAttachRowRepository {
  const AssessmentAttachRowRepository._();

  /// Creates a relation between the given [Assessment] and [Course]
  /// by setting the [Assessment]'s foreign key `courseId` to refer to the [Course].
  Future<void> course(
    _is.DatabaseSession session,
    Assessment assessment,
    _ihz1wd4b.Course course, {
    _is.Transaction? transaction,
  }) async {
    if (assessment.id == null) {
      throw ArgumentError.notNull('assessment.id');
    }
    if (course.id == null) {
      throw ArgumentError.notNull('course.id');
    }

    var $assessment = assessment.copyWith(courseId: course.id);
    await session.db.updateRow<Assessment>(
      $assessment,
      columns: [Assessment.t.courseId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Assessment] and [Subject]
  /// by setting the [Assessment]'s foreign key `subjectId` to refer to the [Subject].
  Future<void> subject(
    _is.DatabaseSession session,
    Assessment assessment,
    _i1qu2k0y.Subject subject, {
    _is.Transaction? transaction,
  }) async {
    if (assessment.id == null) {
      throw ArgumentError.notNull('assessment.id');
    }
    if (subject.id == null) {
      throw ArgumentError.notNull('subject.id');
    }

    var $assessment = assessment.copyWith(subjectId: subject.id);
    await session.db.updateRow<Assessment>(
      $assessment,
      columns: [Assessment.t.subjectId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Assessment] and [AuthUser]
  /// by setting the [Assessment]'s foreign key `teacherAuthUserId` to refer to the [AuthUser].
  Future<void> teacherAuthUser(
    _is.DatabaseSession session,
    Assessment assessment,
    _iacs.AuthUser teacherAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (assessment.id == null) {
      throw ArgumentError.notNull('assessment.id');
    }
    if (teacherAuthUser.id == null) {
      throw ArgumentError.notNull('teacherAuthUser.id');
    }

    var $assessment = assessment.copyWith(
      teacherAuthUserId: teacherAuthUser.id,
    );
    await session.db.updateRow<Assessment>(
      $assessment,
      columns: [Assessment.t.teacherAuthUserId],
      transaction: transaction,
    );
  }
}

class AssessmentDetachRowRepository {
  const AssessmentDetachRowRepository._();

  /// Detaches the relation between this [Assessment] and the [Subject] set in `subject`
  /// by setting the [Assessment]'s foreign key `subjectId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> subject(
    _is.DatabaseSession session,
    Assessment assessment, {
    _is.Transaction? transaction,
  }) async {
    if (assessment.id == null) {
      throw ArgumentError.notNull('assessment.id');
    }

    var $assessment = assessment.copyWith(subjectId: null);
    await session.db.updateRow<Assessment>(
      $assessment,
      columns: [Assessment.t.subjectId],
      transaction: transaction,
    );
  }
}
