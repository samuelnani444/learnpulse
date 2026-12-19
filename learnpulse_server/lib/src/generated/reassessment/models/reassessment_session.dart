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
import '../../assessments/models/assessment_attempt.dart' as _i51i7e4f;
import '../../courses/models/course.dart' as _ihz1wd4b;
import '../../reassessment/models/reassessment_status.dart' as _ilz15dj9;
import '../../recovery/models/recovery_plan.dart' as _i8am23na;

/// Server-only personalized reassessment session linking a student's recovery
/// plan, fresh reassessment assessment, attempt, and evaluation timestamps.
abstract class ReassessmentSession
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  ReassessmentSession._({
    this.id,
    required this.studentAuthUserId,
    this.studentAuthUser,
    required this.courseId,
    this.course,
    this.recoveryPlanId,
    this.recoveryPlan,
    this.assessmentId,
    this.assessment,
    this.attemptId,
    this.attempt,
    required this.title,
    _ilz15dj9.ReassessmentStatus? status,
    required this.conceptSetFingerprint,
    required this.planningVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.submittedAt,
    this.evaluatedAt,
  }) : status = status ?? _ilz15dj9.ReassessmentStatus.available,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory ReassessmentSession({
    _is.UuidValue? id,
    required _is.UuidValue studentAuthUserId,
    _iacs.AuthUser? studentAuthUser,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    _is.UuidValue? recoveryPlanId,
    _i8am23na.RecoveryPlan? recoveryPlan,
    _is.UuidValue? assessmentId,
    _i746uw25.Assessment? assessment,
    _is.UuidValue? attemptId,
    _i51i7e4f.AssessmentAttempt? attempt,
    required String title,
    _ilz15dj9.ReassessmentStatus? status,
    required String conceptSetFingerprint,
    required String planningVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? submittedAt,
    DateTime? evaluatedAt,
  }) = _ReassessmentSessionImpl;

  factory ReassessmentSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReassessmentSession(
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
      recoveryPlanId: jsonSerialization['recoveryPlanId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['recoveryPlanId'],
            ),
      recoveryPlan: jsonSerialization['recoveryPlan'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i8am23na.RecoveryPlan>(
              jsonSerialization['recoveryPlan'],
            ),
      assessmentId: jsonSerialization['assessmentId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['assessmentId'],
            ),
      assessment: jsonSerialization['assessment'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i746uw25.Assessment>(
              jsonSerialization['assessment'],
            ),
      attemptId: jsonSerialization['attemptId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['attemptId']),
      attempt: jsonSerialization['attempt'] == null
          ? null
          : _i8cyh6qv.Protocol().deserialize<_i51i7e4f.AssessmentAttempt>(
              jsonSerialization['attempt'],
            ),
      title: jsonSerialization['title'] as String,
      status: jsonSerialization['status'] == null
          ? null
          : _ilz15dj9.ReassessmentStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      conceptSetFingerprint:
          jsonSerialization['conceptSetFingerprint'] as String,
      planningVersion: jsonSerialization['planningVersion'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      submittedAt: jsonSerialization['submittedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
      evaluatedAt: jsonSerialization['evaluatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['evaluatedAt'],
            ),
    );
  }

  static final t = ReassessmentSessionTable();

  static const db = ReassessmentSessionRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue studentAuthUserId;

  _iacs.AuthUser? studentAuthUser;

  _is.UuidValue courseId;

  _ihz1wd4b.Course? course;

  _is.UuidValue? recoveryPlanId;

  _i8am23na.RecoveryPlan? recoveryPlan;

  _is.UuidValue? assessmentId;

  _i746uw25.Assessment? assessment;

  _is.UuidValue? attemptId;

  _i51i7e4f.AssessmentAttempt? attempt;

  String title;

  _ilz15dj9.ReassessmentStatus status;

  String conceptSetFingerprint;

  String planningVersion;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? submittedAt;

  DateTime? evaluatedAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [ReassessmentSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ReassessmentSession copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? studentAuthUserId,
    _iacs.AuthUser? studentAuthUser =
        const _UndefinedReassessmentSession$studentAuthUser(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedReassessmentSession$course(),
    _is.UuidValue? recoveryPlanId = const _is.$UndefinedUuidValue(),
    _i8am23na.RecoveryPlan? recoveryPlan =
        const _UndefinedReassessmentSession$recoveryPlan(),
    _is.UuidValue? assessmentId = const _is.$UndefinedUuidValue(),
    _i746uw25.Assessment? assessment =
        const _UndefinedReassessmentSession$assessment(),
    _is.UuidValue? attemptId = const _is.$UndefinedUuidValue(),
    _i51i7e4f.AssessmentAttempt? attempt =
        const _UndefinedReassessmentSession$attempt(),
    String? title,
    _ilz15dj9.ReassessmentStatus? status,
    String? conceptSetFingerprint,
    String? planningVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? submittedAt = const _is.$UndefinedDateTime(),
    DateTime? evaluatedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReassessmentSession',
      if (id != null) 'id': id?.toJson(),
      'studentAuthUserId': studentAuthUserId.toJson(),
      if (studentAuthUser != null) 'studentAuthUser': studentAuthUser?.toJson(),
      'courseId': courseId.toJson(),
      if (course != null) 'course': course?.toJson(),
      if (recoveryPlanId != null) 'recoveryPlanId': recoveryPlanId?.toJson(),
      if (recoveryPlan != null) 'recoveryPlan': recoveryPlan?.toJson(),
      if (assessmentId != null) 'assessmentId': assessmentId?.toJson(),
      if (assessment != null) 'assessment': assessment?.toJson(),
      if (attemptId != null) 'attemptId': attemptId?.toJson(),
      if (attempt != null) 'attempt': attempt?.toJson(),
      'title': title,
      'status': status.toJson(),
      'conceptSetFingerprint': conceptSetFingerprint,
      'planningVersion': planningVersion,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (submittedAt != null) 'submittedAt': submittedAt?.toJson(),
      if (evaluatedAt != null) 'evaluatedAt': evaluatedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static ReassessmentSessionInclude include({
    _iacs.AuthUserInclude? studentAuthUser,
    _ihz1wd4b.CourseInclude? course,
    _i8am23na.RecoveryPlanInclude? recoveryPlan,
    _i746uw25.AssessmentInclude? assessment,
    _i51i7e4f.AssessmentAttemptInclude? attempt,
  }) {
    return ReassessmentSessionInclude._(
      studentAuthUser: studentAuthUser,
      course: course,
      recoveryPlan: recoveryPlan,
      assessment: assessment,
      attempt: attempt,
    );
  }

  static ReassessmentSessionIncludeList includeList({
    _is.WhereExpressionBuilder<ReassessmentSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReassessmentSessionTable>? orderBy,
    _is.OrderByListBuilder<ReassessmentSessionTable>? orderByList,
    ReassessmentSessionInclude? include,
  }) {
    return ReassessmentSessionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ReassessmentSession.t),
      orderByList: orderByList?.call(ReassessmentSession.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedReassessmentSession$studentAuthUser
    extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedReassessmentSession$studentAuthUser();
}

class _UndefinedReassessmentSession$course extends _is.UndefinedSentinel
    implements _ihz1wd4b.Course {
  const _UndefinedReassessmentSession$course();
}

class _UndefinedReassessmentSession$recoveryPlan extends _is.UndefinedSentinel
    implements _i8am23na.RecoveryPlan {
  const _UndefinedReassessmentSession$recoveryPlan();
}

class _UndefinedReassessmentSession$assessment extends _is.UndefinedSentinel
    implements _i746uw25.Assessment {
  const _UndefinedReassessmentSession$assessment();
}

class _UndefinedReassessmentSession$attempt extends _is.UndefinedSentinel
    implements _i51i7e4f.AssessmentAttempt {
  const _UndefinedReassessmentSession$attempt();
}

class _ReassessmentSessionImpl extends ReassessmentSession {
  _ReassessmentSessionImpl({
    _is.UuidValue? id,
    required _is.UuidValue studentAuthUserId,
    _iacs.AuthUser? studentAuthUser,
    required _is.UuidValue courseId,
    _ihz1wd4b.Course? course,
    _is.UuidValue? recoveryPlanId,
    _i8am23na.RecoveryPlan? recoveryPlan,
    _is.UuidValue? assessmentId,
    _i746uw25.Assessment? assessment,
    _is.UuidValue? attemptId,
    _i51i7e4f.AssessmentAttempt? attempt,
    required String title,
    _ilz15dj9.ReassessmentStatus? status,
    required String conceptSetFingerprint,
    required String planningVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? submittedAt,
    DateTime? evaluatedAt,
  }) : super._(
         id: id,
         studentAuthUserId: studentAuthUserId,
         studentAuthUser: studentAuthUser,
         courseId: courseId,
         course: course,
         recoveryPlanId: recoveryPlanId,
         recoveryPlan: recoveryPlan,
         assessmentId: assessmentId,
         assessment: assessment,
         attemptId: attemptId,
         attempt: attempt,
         title: title,
         status: status,
         conceptSetFingerprint: conceptSetFingerprint,
         planningVersion: planningVersion,
         createdAt: createdAt,
         updatedAt: updatedAt,
         submittedAt: submittedAt,
         evaluatedAt: evaluatedAt,
       );

  /// Returns a shallow copy of this [ReassessmentSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ReassessmentSession copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? studentAuthUserId,
    _iacs.AuthUser? studentAuthUser =
        const _UndefinedReassessmentSession$studentAuthUser(),
    _is.UuidValue? courseId,
    _ihz1wd4b.Course? course = const _UndefinedReassessmentSession$course(),
    _is.UuidValue? recoveryPlanId = const _is.$UndefinedUuidValue(),
    _i8am23na.RecoveryPlan? recoveryPlan =
        const _UndefinedReassessmentSession$recoveryPlan(),
    _is.UuidValue? assessmentId = const _is.$UndefinedUuidValue(),
    _i746uw25.Assessment? assessment =
        const _UndefinedReassessmentSession$assessment(),
    _is.UuidValue? attemptId = const _is.$UndefinedUuidValue(),
    _i51i7e4f.AssessmentAttempt? attempt =
        const _UndefinedReassessmentSession$attempt(),
    String? title,
    _ilz15dj9.ReassessmentStatus? status,
    String? conceptSetFingerprint,
    String? planningVersion,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? submittedAt = const _is.$UndefinedDateTime(),
    DateTime? evaluatedAt = const _is.$UndefinedDateTime(),
  }) {
    return ReassessmentSession(
      id: id is _is.UndefinedSentinel ? this.id : id,
      studentAuthUserId: studentAuthUserId ?? this.studentAuthUserId,
      studentAuthUser: studentAuthUser is _is.UndefinedSentinel
          ? this.studentAuthUser?.copyWith()
          : studentAuthUser,
      courseId: courseId ?? this.courseId,
      course: course is _is.UndefinedSentinel
          ? this.course?.copyWith()
          : course,
      recoveryPlanId: recoveryPlanId is _is.UndefinedSentinel
          ? this.recoveryPlanId
          : recoveryPlanId,
      recoveryPlan: recoveryPlan is _is.UndefinedSentinel
          ? this.recoveryPlan?.copyWith()
          : recoveryPlan,
      assessmentId: assessmentId is _is.UndefinedSentinel
          ? this.assessmentId
          : assessmentId,
      assessment: assessment is _is.UndefinedSentinel
          ? this.assessment?.copyWith()
          : assessment,
      attemptId: attemptId is _is.UndefinedSentinel
          ? this.attemptId
          : attemptId,
      attempt: attempt is _is.UndefinedSentinel
          ? this.attempt?.copyWith()
          : attempt,
      title: title ?? this.title,
      status: status ?? this.status,
      conceptSetFingerprint:
          conceptSetFingerprint ?? this.conceptSetFingerprint,
      planningVersion: planningVersion ?? this.planningVersion,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      submittedAt: submittedAt is _is.UndefinedSentinel
          ? this.submittedAt
          : submittedAt,
      evaluatedAt: evaluatedAt is _is.UndefinedSentinel
          ? this.evaluatedAt
          : evaluatedAt,
    );
  }
}

class ReassessmentSessionUpdateTable
    extends _is.UpdateTable<ReassessmentSessionTable> {
  ReassessmentSessionUpdateTable(super.table);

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

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> recoveryPlanId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.recoveryPlanId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> assessmentId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.assessmentId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> attemptId(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.attemptId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<_ilz15dj9.ReassessmentStatus, _ilz15dj9.ReassessmentStatus>
  status(_ilz15dj9.ReassessmentStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> conceptSetFingerprint(String value) =>
      _is.ColumnValue(
        table.conceptSetFingerprint,
        value,
      );

  _is.ColumnValue<String, String> planningVersion(String value) =>
      _is.ColumnValue(
        table.planningVersion,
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

  _is.ColumnValue<DateTime, DateTime> submittedAt(DateTime? value) =>
      _is.ColumnValue(
        table.submittedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> evaluatedAt(DateTime? value) =>
      _is.ColumnValue(
        table.evaluatedAt,
        value,
      );
}

class ReassessmentSessionTable extends _is.Table<_is.UuidValue?> {
  ReassessmentSessionTable({super.tableRelation})
    : super(tableName: 'reassessment_session') {
    updateTable = ReassessmentSessionUpdateTable(this);
    studentAuthUserId = _is.ColumnUuid(
      'studentAuthUserId',
      this,
    );
    courseId = _is.ColumnUuid(
      'courseId',
      this,
    );
    recoveryPlanId = _is.ColumnUuid(
      'recoveryPlanId',
      this,
    );
    assessmentId = _is.ColumnUuid(
      'assessmentId',
      this,
    );
    attemptId = _is.ColumnUuid(
      'attemptId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    conceptSetFingerprint = _is.ColumnString(
      'conceptSetFingerprint',
      this,
    );
    planningVersion = _is.ColumnString(
      'planningVersion',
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
    submittedAt = _is.ColumnDateTime(
      'submittedAt',
      this,
    );
    evaluatedAt = _is.ColumnDateTime(
      'evaluatedAt',
      this,
    );
  }

  late final ReassessmentSessionUpdateTable updateTable;

  late final _is.ColumnUuid studentAuthUserId;

  _iacs.AuthUserTable? _studentAuthUser;

  late final _is.ColumnUuid courseId;

  _ihz1wd4b.CourseTable? _course;

  late final _is.ColumnUuid recoveryPlanId;

  _i8am23na.RecoveryPlanTable? _recoveryPlan;

  late final _is.ColumnUuid assessmentId;

  _i746uw25.AssessmentTable? _assessment;

  late final _is.ColumnUuid attemptId;

  _i51i7e4f.AssessmentAttemptTable? _attempt;

  late final _is.ColumnString title;

  late final _is.ColumnEnum<_ilz15dj9.ReassessmentStatus> status;

  late final _is.ColumnString conceptSetFingerprint;

  late final _is.ColumnString planningVersion;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  late final _is.ColumnDateTime submittedAt;

  late final _is.ColumnDateTime evaluatedAt;

  _iacs.AuthUserTable get studentAuthUser {
    if (_studentAuthUser != null) return _studentAuthUser!;
    _studentAuthUser = _is.createRelationTable(
      relationFieldName: 'studentAuthUser',
      field: ReassessmentSession.t.studentAuthUserId,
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
      field: ReassessmentSession.t.courseId,
      foreignField: _ihz1wd4b.Course.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ihz1wd4b.CourseTable(tableRelation: foreignTableRelation),
    );
    return _course!;
  }

  _i8am23na.RecoveryPlanTable get recoveryPlan {
    if (_recoveryPlan != null) return _recoveryPlan!;
    _recoveryPlan = _is.createRelationTable(
      relationFieldName: 'recoveryPlan',
      field: ReassessmentSession.t.recoveryPlanId,
      foreignField: _i8am23na.RecoveryPlan.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i8am23na.RecoveryPlanTable(tableRelation: foreignTableRelation),
    );
    return _recoveryPlan!;
  }

  _i746uw25.AssessmentTable get assessment {
    if (_assessment != null) return _assessment!;
    _assessment = _is.createRelationTable(
      relationFieldName: 'assessment',
      field: ReassessmentSession.t.assessmentId,
      foreignField: _i746uw25.Assessment.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i746uw25.AssessmentTable(tableRelation: foreignTableRelation),
    );
    return _assessment!;
  }

  _i51i7e4f.AssessmentAttemptTable get attempt {
    if (_attempt != null) return _attempt!;
    _attempt = _is.createRelationTable(
      relationFieldName: 'attempt',
      field: ReassessmentSession.t.attemptId,
      foreignField: _i51i7e4f.AssessmentAttempt.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i51i7e4f.AssessmentAttemptTable(tableRelation: foreignTableRelation),
    );
    return _attempt!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    studentAuthUserId,
    courseId,
    recoveryPlanId,
    assessmentId,
    attemptId,
    title,
    status,
    conceptSetFingerprint,
    planningVersion,
    createdAt,
    updatedAt,
    submittedAt,
    evaluatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'studentAuthUser') {
      return studentAuthUser;
    }
    if (relationField == 'course') {
      return course;
    }
    if (relationField == 'recoveryPlan') {
      return recoveryPlan;
    }
    if (relationField == 'assessment') {
      return assessment;
    }
    if (relationField == 'attempt') {
      return attempt;
    }
    return null;
  }
}

class ReassessmentSessionInclude extends _is.IncludeObject {
  ReassessmentSessionInclude._({
    _iacs.AuthUserInclude? studentAuthUser,
    _ihz1wd4b.CourseInclude? course,
    _i8am23na.RecoveryPlanInclude? recoveryPlan,
    _i746uw25.AssessmentInclude? assessment,
    _i51i7e4f.AssessmentAttemptInclude? attempt,
  }) {
    _studentAuthUser = studentAuthUser;
    _course = course;
    _recoveryPlan = recoveryPlan;
    _assessment = assessment;
    _attempt = attempt;
  }

  _iacs.AuthUserInclude? _studentAuthUser;

  _ihz1wd4b.CourseInclude? _course;

  _i8am23na.RecoveryPlanInclude? _recoveryPlan;

  _i746uw25.AssessmentInclude? _assessment;

  _i51i7e4f.AssessmentAttemptInclude? _attempt;

  @override
  Map<String, _is.Include?> get includes => {
    'studentAuthUser': _studentAuthUser,
    'course': _course,
    'recoveryPlan': _recoveryPlan,
    'assessment': _assessment,
    'attempt': _attempt,
  };

  @override
  _is.Table<_is.UuidValue?> get table => ReassessmentSession.t;
}

class ReassessmentSessionIncludeList extends _is.IncludeList {
  ReassessmentSessionIncludeList._({
    _is.WhereExpressionBuilder<ReassessmentSessionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ReassessmentSession.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => ReassessmentSession.t;
}

class ReassessmentSessionRepository {
  const ReassessmentSessionRepository._();

  final attachRow = const ReassessmentSessionAttachRowRepository._();

  final detachRow = const ReassessmentSessionDetachRowRepository._();

  /// Returns a list of [ReassessmentSession]s matching the given query parameters.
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
  Future<List<ReassessmentSession>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReassessmentSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReassessmentSessionTable>? orderBy,
    _is.OrderByListBuilder<ReassessmentSessionTable>? orderByList,
    _is.Transaction? transaction,
    ReassessmentSessionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ReassessmentSession>(
      where: where?.call(ReassessmentSession.t),
      orderBy: orderBy?.call(ReassessmentSession.t),
      orderByList: orderByList?.call(ReassessmentSession.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ReassessmentSession]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ReassessmentSession.t`.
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
  _ida.Stream<List<ReassessmentSession>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReassessmentSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReassessmentSessionTable>? orderBy,
    _is.OrderByListBuilder<ReassessmentSessionTable>? orderByList,
    ReassessmentSessionInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ReassessmentSession>(
      where: where?.call(ReassessmentSession.t),
      orderBy: orderBy?.call(ReassessmentSession.t),
      orderByList: orderByList?.call(ReassessmentSession.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ReassessmentSession] matching the given query parameters.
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
  Future<ReassessmentSession?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReassessmentSessionTable>? where,
    int? offset,
    _is.OrderByBuilder<ReassessmentSessionTable>? orderBy,
    _is.OrderByListBuilder<ReassessmentSessionTable>? orderByList,
    _is.Transaction? transaction,
    ReassessmentSessionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ReassessmentSession>(
      where: where?.call(ReassessmentSession.t),
      orderBy: orderBy?.call(ReassessmentSession.t),
      orderByList: orderByList?.call(ReassessmentSession.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ReassessmentSession] by its [id] or null if no such row exists.
  Future<ReassessmentSession?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    ReassessmentSessionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ReassessmentSession>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ReassessmentSession]s in the list and returns the inserted rows.
  ///
  /// The returned [ReassessmentSession]s will have their `id` fields set.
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
  Future<List<ReassessmentSession>> insert(
    _is.DatabaseSession session,
    List<ReassessmentSession> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ReassessmentSession>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ReassessmentSession] and returns the inserted row.
  ///
  /// The returned [ReassessmentSession] will have its `id` field set.
  Future<ReassessmentSession> insertRow(
    _is.DatabaseSession session,
    ReassessmentSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ReassessmentSession>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ReassessmentSession]s in the list and returns the resulting rows.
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
  /// The returned [ReassessmentSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReassessmentSession>> upsert(
    _is.DatabaseSession session,
    List<ReassessmentSession> rows, {
    required _is.ColumnSelections<ReassessmentSessionTable> conflictColumns,
    _is.ColumnSelections<ReassessmentSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<ReassessmentSessionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ReassessmentSession>(
      rows,
      conflictColumns: conflictColumns(ReassessmentSession.t),
      updateColumns: updateColumns?.call(ReassessmentSession.t),
      updateWhere: updateWhere?.call(ReassessmentSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ReassessmentSession] and returns the resulting row.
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
  /// The returned [ReassessmentSession] will have its `id` field set.
  Future<ReassessmentSession?> upsertRow(
    _is.DatabaseSession session,
    ReassessmentSession row, {
    required _is.ColumnSelections<ReassessmentSessionTable> conflictColumns,
    _is.ColumnSelections<ReassessmentSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<ReassessmentSessionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ReassessmentSession>(
      row,
      conflictColumns: conflictColumns(ReassessmentSession.t),
      updateColumns: updateColumns?.call(ReassessmentSession.t),
      updateWhere: updateWhere?.call(ReassessmentSession.t),
      transaction: transaction,
    );
  }

  /// Updates all [ReassessmentSession]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReassessmentSession>> update(
    _is.DatabaseSession session,
    List<ReassessmentSession> rows, {
    _is.ColumnSelections<ReassessmentSessionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ReassessmentSession>(
      rows,
      columns: columns?.call(ReassessmentSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ReassessmentSession]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ReassessmentSession> updateRow(
    _is.DatabaseSession session,
    ReassessmentSession row, {
    _is.ColumnSelections<ReassessmentSessionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ReassessmentSession>(
      row,
      columns: columns?.call(ReassessmentSession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ReassessmentSession] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ReassessmentSession?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<ReassessmentSessionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ReassessmentSession>(
      id,
      columnValues: columnValues(ReassessmentSession.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ReassessmentSession]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReassessmentSession>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ReassessmentSessionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ReassessmentSessionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReassessmentSessionTable>? orderBy,
    _is.OrderByListBuilder<ReassessmentSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ReassessmentSession>(
      columnValues: columnValues(ReassessmentSession.t.updateTable),
      where: where(ReassessmentSession.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ReassessmentSession.t),
      orderByList: orderByList?.call(ReassessmentSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ReassessmentSession]s in the list and returns the deleted rows.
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
  Future<List<ReassessmentSession>> delete(
    _is.DatabaseSession session,
    List<ReassessmentSession> rows, {
    _is.OrderByBuilder<ReassessmentSessionTable>? orderBy,
    _is.OrderByListBuilder<ReassessmentSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ReassessmentSession>(
      rows,
      orderBy: orderBy?.call(ReassessmentSession.t),
      orderByList: orderByList?.call(ReassessmentSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ReassessmentSession].
  Future<ReassessmentSession> deleteRow(
    _is.DatabaseSession session,
    ReassessmentSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ReassessmentSession>(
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
  Future<List<ReassessmentSession>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReassessmentSessionTable> where,
    _is.OrderByBuilder<ReassessmentSessionTable>? orderBy,
    _is.OrderByListBuilder<ReassessmentSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ReassessmentSession>(
      where: where(ReassessmentSession.t),
      orderBy: orderBy?.call(ReassessmentSession.t),
      orderByList: orderByList?.call(ReassessmentSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReassessmentSessionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ReassessmentSession>(
      where: where?.call(ReassessmentSession.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ReassessmentSession] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReassessmentSessionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ReassessmentSession>(
      where: where(ReassessmentSession.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ReassessmentSessionAttachRowRepository {
  const ReassessmentSessionAttachRowRepository._();

  /// Creates a relation between the given [ReassessmentSession] and [AuthUser]
  /// by setting the [ReassessmentSession]'s foreign key `studentAuthUserId` to refer to the [AuthUser].
  Future<void> studentAuthUser(
    _is.DatabaseSession session,
    ReassessmentSession reassessmentSession,
    _iacs.AuthUser studentAuthUser, {
    _is.Transaction? transaction,
  }) async {
    if (reassessmentSession.id == null) {
      throw ArgumentError.notNull('reassessmentSession.id');
    }
    if (studentAuthUser.id == null) {
      throw ArgumentError.notNull('studentAuthUser.id');
    }

    var $reassessmentSession = reassessmentSession.copyWith(
      studentAuthUserId: studentAuthUser.id,
    );
    await session.db.updateRow<ReassessmentSession>(
      $reassessmentSession,
      columns: [ReassessmentSession.t.studentAuthUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ReassessmentSession] and [Course]
  /// by setting the [ReassessmentSession]'s foreign key `courseId` to refer to the [Course].
  Future<void> course(
    _is.DatabaseSession session,
    ReassessmentSession reassessmentSession,
    _ihz1wd4b.Course course, {
    _is.Transaction? transaction,
  }) async {
    if (reassessmentSession.id == null) {
      throw ArgumentError.notNull('reassessmentSession.id');
    }
    if (course.id == null) {
      throw ArgumentError.notNull('course.id');
    }

    var $reassessmentSession = reassessmentSession.copyWith(
      courseId: course.id,
    );
    await session.db.updateRow<ReassessmentSession>(
      $reassessmentSession,
      columns: [ReassessmentSession.t.courseId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ReassessmentSession] and [RecoveryPlan]
  /// by setting the [ReassessmentSession]'s foreign key `recoveryPlanId` to refer to the [RecoveryPlan].
  Future<void> recoveryPlan(
    _is.DatabaseSession session,
    ReassessmentSession reassessmentSession,
    _i8am23na.RecoveryPlan recoveryPlan, {
    _is.Transaction? transaction,
  }) async {
    if (reassessmentSession.id == null) {
      throw ArgumentError.notNull('reassessmentSession.id');
    }
    if (recoveryPlan.id == null) {
      throw ArgumentError.notNull('recoveryPlan.id');
    }

    var $reassessmentSession = reassessmentSession.copyWith(
      recoveryPlanId: recoveryPlan.id,
    );
    await session.db.updateRow<ReassessmentSession>(
      $reassessmentSession,
      columns: [ReassessmentSession.t.recoveryPlanId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ReassessmentSession] and [Assessment]
  /// by setting the [ReassessmentSession]'s foreign key `assessmentId` to refer to the [Assessment].
  Future<void> assessment(
    _is.DatabaseSession session,
    ReassessmentSession reassessmentSession,
    _i746uw25.Assessment assessment, {
    _is.Transaction? transaction,
  }) async {
    if (reassessmentSession.id == null) {
      throw ArgumentError.notNull('reassessmentSession.id');
    }
    if (assessment.id == null) {
      throw ArgumentError.notNull('assessment.id');
    }

    var $reassessmentSession = reassessmentSession.copyWith(
      assessmentId: assessment.id,
    );
    await session.db.updateRow<ReassessmentSession>(
      $reassessmentSession,
      columns: [ReassessmentSession.t.assessmentId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ReassessmentSession] and [AssessmentAttempt]
  /// by setting the [ReassessmentSession]'s foreign key `attemptId` to refer to the [AssessmentAttempt].
  Future<void> attempt(
    _is.DatabaseSession session,
    ReassessmentSession reassessmentSession,
    _i51i7e4f.AssessmentAttempt attempt, {
    _is.Transaction? transaction,
  }) async {
    if (reassessmentSession.id == null) {
      throw ArgumentError.notNull('reassessmentSession.id');
    }
    if (attempt.id == null) {
      throw ArgumentError.notNull('attempt.id');
    }

    var $reassessmentSession = reassessmentSession.copyWith(
      attemptId: attempt.id,
    );
    await session.db.updateRow<ReassessmentSession>(
      $reassessmentSession,
      columns: [ReassessmentSession.t.attemptId],
      transaction: transaction,
    );
  }
}

class ReassessmentSessionDetachRowRepository {
  const ReassessmentSessionDetachRowRepository._();

  /// Detaches the relation between this [ReassessmentSession] and the [RecoveryPlan] set in `recoveryPlan`
  /// by setting the [ReassessmentSession]'s foreign key `recoveryPlanId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> recoveryPlan(
    _is.DatabaseSession session,
    ReassessmentSession reassessmentSession, {
    _is.Transaction? transaction,
  }) async {
    if (reassessmentSession.id == null) {
      throw ArgumentError.notNull('reassessmentSession.id');
    }

    var $reassessmentSession = reassessmentSession.copyWith(
      recoveryPlanId: null,
    );
    await session.db.updateRow<ReassessmentSession>(
      $reassessmentSession,
      columns: [ReassessmentSession.t.recoveryPlanId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [ReassessmentSession] and the [Assessment] set in `assessment`
  /// by setting the [ReassessmentSession]'s foreign key `assessmentId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> assessment(
    _is.DatabaseSession session,
    ReassessmentSession reassessmentSession, {
    _is.Transaction? transaction,
  }) async {
    if (reassessmentSession.id == null) {
      throw ArgumentError.notNull('reassessmentSession.id');
    }

    var $reassessmentSession = reassessmentSession.copyWith(assessmentId: null);
    await session.db.updateRow<ReassessmentSession>(
      $reassessmentSession,
      columns: [ReassessmentSession.t.assessmentId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [ReassessmentSession] and the [AssessmentAttempt] set in `attempt`
  /// by setting the [ReassessmentSession]'s foreign key `attemptId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> attempt(
    _is.DatabaseSession session,
    ReassessmentSession reassessmentSession, {
    _is.Transaction? transaction,
  }) async {
    if (reassessmentSession.id == null) {
      throw ArgumentError.notNull('reassessmentSession.id');
    }

    var $reassessmentSession = reassessmentSession.copyWith(attemptId: null);
    await session.db.updateRow<ReassessmentSession>(
      $reassessmentSession,
      columns: [ReassessmentSession.t.attemptId],
      transaction: transaction,
    );
  }
}
