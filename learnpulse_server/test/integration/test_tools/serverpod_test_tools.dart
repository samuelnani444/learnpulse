/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: no_leading_underscores_for_local_identifiers

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'dart:io' as _idi;
import 'package:learnpulse_server/src/generated/assessments/models/assessment_generation_config.dart'
    as _iln41kqf;
import 'package:learnpulse_server/src/generated/assessments/models/assessment_summary_dto.dart'
    as _ipt0u0xy;
import 'package:learnpulse_server/src/generated/assessments/models/attempt_result_dto.dart'
    as _if343wwm;
import 'package:learnpulse_server/src/generated/assessments/models/attempt_session_dto.dart'
    as _ihcw2bjb;
import 'package:learnpulse_server/src/generated/assessments/models/attempt_summary_dto.dart'
    as _ivwmavgt;
import 'package:learnpulse_server/src/generated/assessments/models/save_answer_request.dart'
    as _icij18y9;
import 'package:learnpulse_server/src/generated/assessments/models/saved_answer_dto.dart'
    as _io70ztkj;
import 'package:learnpulse_server/src/generated/assessments/models/student_assessment_dto.dart'
    as _ijuqgmc0;
import 'package:learnpulse_server/src/generated/assessments/models/teacher_assessment_detail_dto.dart'
    as _iw8onlqt;
import 'package:learnpulse_server/src/generated/auth/models/teacher_invite_acceptance_dto.dart'
    as _iem7i4za;
import 'package:learnpulse_server/src/generated/concepts/models/ai_job_dto.dart'
    as _ik92pdce;
import 'package:learnpulse_server/src/generated/concepts/models/concept_dto.dart'
    as _iiygzutv;
import 'package:learnpulse_server/src/generated/concepts/models/concept_graph_dto.dart'
    as _i9fxw3yp;
import 'package:learnpulse_server/src/generated/concepts/models/concept_prerequisite_edge_dto.dart'
    as _i6uax46x;
import 'package:learnpulse_server/src/generated/concepts/models/concept_review_request.dart'
    as _ipj5xpbz;
import 'package:learnpulse_server/src/generated/concepts/models/concept_status.dart'
    as _ikbnh5of;
import 'package:learnpulse_server/src/generated/courses/models/course_catalog_item_dto.dart'
    as _iaynd7qy;
import 'package:learnpulse_server/src/generated/courses/models/course_detail_dto.dart'
    as _iasyj1r6;
import 'package:learnpulse_server/src/generated/courses/models/course_request.dart'
    as _izpdtklx;
import 'package:learnpulse_server/src/generated/courses/models/enrolled_course_summary_dto.dart'
    as _iscthxpk;
import 'package:learnpulse_server/src/generated/courses/models/enrollment_dto.dart'
    as _i3i8bec4;
import 'package:learnpulse_server/src/generated/courses/models/subject_dto.dart'
    as _i8hlkcxf;
import 'package:learnpulse_server/src/generated/courses/models/subject_request.dart'
    as _i6ssl6m4;
import 'package:learnpulse_server/src/generated/courses/models/teacher_course_summary_dto.dart'
    as _ifrmov9i;
import 'package:learnpulse_server/src/generated/dashboard/models/learning_overview_metrics_dto.dart'
    as _iyxajf10;
import 'package:learnpulse_server/src/generated/dashboard/models/paginated_activities_dto.dart'
    as _iffm5kom;
import 'package:learnpulse_server/src/generated/dashboard/models/progress_trend_point_dto.dart'
    as _ioh9opg1;
import 'package:learnpulse_server/src/generated/dashboard/models/student_dashboard_dto.dart'
    as _ifpnmzkj;
import 'package:learnpulse_server/src/generated/dashboard/models/upcoming_assessment_dto.dart'
    as _i0ngc9ia;
import 'package:learnpulse_server/src/generated/dashboard/models/weak_concept_item_dto.dart'
    as _iwqryqzx;
import 'package:learnpulse_server/src/generated/diagnosis/models/diagnosis_summary_dto.dart'
    as _iyyf9t90;
import 'package:learnpulse_server/src/generated/diagnosis/models/knowledge_gap_dto.dart'
    as _iqslcqi9;
import 'package:learnpulse_server/src/generated/diagnosis/models/teacher_course_gap_summary_dto.dart'
    as _ich8unei;
import 'package:learnpulse_server/src/generated/documents/models/course_document_dto.dart'
    as _irf8n75z;
import 'package:learnpulse_server/src/generated/documents/models/document_download_url_dto.dart'
    as _i1bkmghq;
import 'package:learnpulse_server/src/generated/documents/models/document_status_dto.dart'
    as _ipvmj1lm;
import 'package:learnpulse_server/src/generated/documents/models/document_upload_ticket_dto.dart'
    as _iozkaog5;
import 'package:learnpulse_server/src/generated/future_calls.dart' as _i0lvfn1e;
import 'package:learnpulse_server/src/generated/future_calls_generated_models/concept_extraction_future_call_extract_for_job_model.dart'
    as _ixd4t4jr;
import 'package:learnpulse_server/src/generated/future_calls_generated_models/pdf_ingestion_future_call_process_document_model.dart'
    as _i3lz5oqs;
import 'package:learnpulse_server/src/generated/greetings/greeting.dart'
    as _ir0t56hu;
import 'package:learnpulse_server/src/generated/profile/models/current_user_state.dart'
    as _ib7gec9y;
import 'package:learnpulse_server/src/generated/profile/models/student_profile_dto.dart'
    as _imemdi81;
import 'package:learnpulse_server/src/generated/profile/models/student_profile_request.dart'
    as _iyr0gffu;
import 'package:learnpulse_server/src/generated/reassessment/models/concept_improvement_dto.dart'
    as _ijy36jih;
import 'package:learnpulse_server/src/generated/reassessment/models/course_improvement_summary_dto.dart'
    as _ihroeza7;
import 'package:learnpulse_server/src/generated/reassessment/models/improvement_trend_dto.dart'
    as _i3h6m9x0;
import 'package:learnpulse_server/src/generated/reassessment/models/reassessment_detail_dto.dart'
    as _ix961rxh;
import 'package:learnpulse_server/src/generated/reassessment/models/reassessment_summary_dto.dart'
    as _irq9h1aq;
import 'package:learnpulse_server/src/generated/reassessment/models/student_improvement_history_dto.dart'
    as _ig5om9f8;
import 'package:learnpulse_server/src/generated/recovery/models/assign_intervention_request.dart'
    as _iibjgjh0;
import 'package:learnpulse_server/src/generated/recovery/models/paginated_teacher_recovery_plans_dto.dart'
    as _ig6wbzac;
import 'package:learnpulse_server/src/generated/recovery/models/recovery_activity_dto.dart'
    as _iwy4jgji;
import 'package:learnpulse_server/src/generated/recovery/models/recovery_plan_detail_dto.dart'
    as _iep6wjhr;
import 'package:learnpulse_server/src/generated/recovery/models/recovery_plan_status.dart'
    as _ielpr4lx;
import 'package:learnpulse_server/src/generated/recovery/models/recovery_plan_summary_dto.dart'
    as _iaf1pw9b;
import 'package:learnpulse_server/src/generated/recovery/models/recovery_progress_dto.dart'
    as _imzdl6vd;
import 'package:learnpulse_server/src/generated/recovery/models/student_study_budget_dto.dart'
    as _i68usbr8;
import 'package:learnpulse_server/src/generated/recovery/models/teacher_activity_override_request.dart'
    as _izxbu82v;
import 'package:learnpulse_server/src/generated/recovery/models/teacher_plan_note_request.dart'
    as _i2p0pr9j;
import 'package:learnpulse_server/src/generated/recovery/models/teacher_recovery_summary_dto.dart'
    as _iwtaws6b;
import 'package:learnpulse_server/src/generated/recovery/models/update_recovery_task_request.dart'
    as _iwxjc5eu;
import 'package:learnpulse_server/src/generated/teacher_analytics/models/paginated_teacher_students_dto.dart'
    as _i11c1t61;
import 'package:learnpulse_server/src/generated/teacher_analytics/models/teacher_assessment_analytics_dto.dart'
    as _ijvf6tg7;
import 'package:learnpulse_server/src/generated/teacher_analytics/models/teacher_concept_analytics_dto.dart'
    as _iv398enh;
import 'package:learnpulse_server/src/generated/teacher_analytics/models/teacher_course_analytics_dto.dart'
    as _ij3ikteh;
import 'package:learnpulse_server/src/generated/teacher_analytics/models/teacher_dashboard_dto.dart'
    as _i7sjp4e9;
import 'package:learnpulse_server/src/generated/teacher_analytics/models/teacher_improvement_analytics_dto.dart'
    as _idt4u5l0;
import 'package:learnpulse_server/src/generated/teacher_analytics/models/teacher_student_detail_dto.dart'
    as _irsgj9o4;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:serverpod_test/serverpod_test.dart' as _ist;
import 'package:learnpulse_server/src/generated/protocol.dart';
import 'package:learnpulse_server/src/generated/endpoints.dart';
export 'package:serverpod_test/serverpod_test_public_exports.dart';

/// Creates a new test group that takes a callback that can be used to write tests.
/// The callback has two parameters: `sessionBuilder` and `endpoints`.
/// `sessionBuilder` is used to build a `Session` object that represents the server state during an endpoint call and is used to set up scenarios.
/// `endpoints` contains all your Serverpod endpoints and lets you call them:
/// ```dart
/// withServerpod('Given Example endpoint', (sessionBuilder, endpoints) {
///   test('when calling `hello` then should return greeting', () async {
///     final greeting = await endpoints.example.hello(sessionBuilder, 'Michael');
///     expect(greeting, 'Hello Michael');
///   });
/// });
/// ```
///
/// **Configuration options**
///
/// [applyMigrations] Whether pending migrations should be applied when starting Serverpod. Defaults to `true`
///
/// [enableSessionLogging] Whether session logging should be enabled. Defaults to `false`
///
/// [ephemeralDatabase] Whether this group gets its own empty database, created when the group starts and dropped when it finishes. Defaults to `true`.
/// Set this to `false` to use the database configured for [runMode], including a previously seeded database. [configOverride] can still replace that database. The configured database is not created or dropped, so groups that share it cannot run in parallel. [rollbackDatabase] still controls whether writes inside the group are rolled back.
///
/// [rollbackDatabase] Options for when to rollback the database during the test lifecycle.
/// By default `withServerpod` does all database operations inside a transaction that is rolled back after each `test` case.
/// Just like the following enum describes, the behavior of the automatic rollbacks can be configured:
/// ```dart
/// /// Options for when to rollback the database during the test lifecycle.
/// enum RollbackDatabase {
///   /// After each test. This is the default.
///   afterEach,
///
///   /// After all tests.
///   afterAll,
///
///   /// Disable rolling back the database.
///   disabled,
/// }
/// ```
///
/// [runMode] The run mode that Serverpod should be running in. Defaults to `test`.
///
/// [serverpodLoggingMode] The logging mode used when creating Serverpod. Defaults to `ServerpodLoggingMode.normal`
///
/// [serverpodStartTimeout] The timeout to use when starting Serverpod, which connects to the database among other things. Defaults to `Duration(seconds: 120)`.
///
/// [testServerOutputMode] Options for controlling test server output during test execution. Defaults to `TestServerOutputMode.normal`.
/// ```dart
/// /// Options for controlling test server output during test execution.
/// enum TestServerOutputMode {
///   /// Default mode - only stderr is printed (stdout suppressed).
///   /// This hides normal startup/shutdown logs while preserving error messages.
///   normal,
///
///   /// All logging - both stdout and stderr are printed.
///   /// Useful for debugging when you need to see all server output.
///   verbose,
///
///   /// No logging - both stdout and stderr are suppressed.
///   /// Completely silent mode, useful when you don't want any server output.
///   silent,
/// }
/// ```
///
/// [configOverride] A function to override the server configuration. This function is called with
/// the default server configuration after it is loaded from the config/ directory
/// and before it is used to start the server. Use this to override particular
/// settings in the server configuration.
///
/// [databaseInterceptor] Optional interceptor that replaces the default database for each session.
/// See [Serverpod.databaseInterceptor] for more information.
///
/// [testGroupTagsOverride] By default Serverpod test tools tags the `withServerpod` test group with `"integration"`.
/// This is to provide a simple way to only run unit or integration tests.
/// This property allows this tag to be overridden to something else. Defaults to `['integration']`.
///
/// [experimentalFeatures] Optionally specify experimental features. See [Serverpod] for more information.
///
/// [serverDirectory] The server package directory `config/<runMode>.yaml`, `config/passwords.yaml`,
/// and `migrations/<module>/...` are resolved against. Defaults to
/// [Directory.current] at the time the test boots. Pass this when the test
/// isolate's cwd is not the server package root (e.g. running tests from a
/// workspace parent directory) so config and migrations are still loaded
/// from the right place.
@_ist.isTestGroup
void withServerpod(
  String testGroupName,
  _ist.TestClosure<TestEndpoints> testClosure, {
  bool? applyMigrations,
  _is.ServerpodConfig Function(_is.ServerpodConfig)? configOverride,
  _is.DatabaseInterceptor? databaseInterceptor,
  bool? enableSessionLogging,
  bool? ephemeralDatabase,
  _is.ExperimentalFeatures? experimentalFeatures,
  _ist.RollbackDatabase? rollbackDatabase,
  String? runMode,
  _is.RuntimeParametersListBuilder? runtimeParametersBuilder,
  _idi.Directory? serverDirectory,
  _is.ServerpodLoggingMode? serverpodLoggingMode,
  Duration? serverpodStartTimeout,
  List<String>? testGroupTagsOverride,
  _ist.TestServerOutputMode? testServerOutputMode,
}) {
  _ist.buildWithServerpod<_InternalTestEndpoints>(
    testGroupName,
    _ist.TestServerpod(
      testEndpoints: _InternalTestEndpoints(),
      endpoints: Endpoints(),
      serializationManager: Protocol(),
      runMode: runMode,
      applyMigrations: applyMigrations,
      ephemeralDatabase: ephemeralDatabase,
      isDatabaseEnabled: true,
      serverpodLoggingMode: serverpodLoggingMode,
      testServerOutputMode: testServerOutputMode,
      serverDirectory: serverDirectory,
      experimentalFeatures: experimentalFeatures,
      configOverride: configOverride,
      runtimeParametersBuilder: runtimeParametersBuilder,
      databaseInterceptor: databaseInterceptor,
    ),
    maybeRollbackDatabase: rollbackDatabase,
    maybeEnableSessionLogging: enableSessionLogging,
    maybeTestGroupTagsOverride: testGroupTagsOverride,
    maybeServerpodStartTimeout: serverpodStartTimeout,
    maybeTestServerOutputMode: testServerOutputMode,
  )(testClosure);
}

class TestEndpoints {
  late final futureCalls = _FutureCalls();

  late final _AssessmentEndpoint assessment;

  late final _EmailIdpEndpoint emailIdp;

  late final _JwtRefreshEndpoint jwtRefresh;

  late final _TeacherInviteEndpoint teacherInvite;

  late final _ConceptEndpoint concept;

  late final _CourseEndpoint course;

  late final _EnrollmentEndpoint enrollment;

  late final _LearningProgressEndpoint learningProgress;

  late final _StudentDashboardEndpoint studentDashboard;

  late final _KnowledgeGapEndpoint knowledgeGap;

  late final _DocumentEndpoint document;

  late final _GreetingEndpoint greeting;

  late final _StudentProfileEndpoint studentProfile;

  late final _ReassessmentEndpoint reassessment;

  late final _RecoveryPlanEndpoint recoveryPlan;

  late final _TeacherRecoveryEndpoint teacherRecovery;

  late final _TeacherDashboardEndpoint teacherDashboard;
}

class _InternalTestEndpoints extends TestEndpoints
    implements _ist.InternalTestEndpoints {
  @override
  void initialize(
    _is.SerializationManager serializationManager,
    _is.EndpointDispatch endpoints,
  ) {
    assessment = _AssessmentEndpoint(
      endpoints,
      serializationManager,
    );
    emailIdp = _EmailIdpEndpoint(
      endpoints,
      serializationManager,
    );
    jwtRefresh = _JwtRefreshEndpoint(
      endpoints,
      serializationManager,
    );
    teacherInvite = _TeacherInviteEndpoint(
      endpoints,
      serializationManager,
    );
    concept = _ConceptEndpoint(
      endpoints,
      serializationManager,
    );
    course = _CourseEndpoint(
      endpoints,
      serializationManager,
    );
    enrollment = _EnrollmentEndpoint(
      endpoints,
      serializationManager,
    );
    learningProgress = _LearningProgressEndpoint(
      endpoints,
      serializationManager,
    );
    studentDashboard = _StudentDashboardEndpoint(
      endpoints,
      serializationManager,
    );
    knowledgeGap = _KnowledgeGapEndpoint(
      endpoints,
      serializationManager,
    );
    document = _DocumentEndpoint(
      endpoints,
      serializationManager,
    );
    greeting = _GreetingEndpoint(
      endpoints,
      serializationManager,
    );
    studentProfile = _StudentProfileEndpoint(
      endpoints,
      serializationManager,
    );
    reassessment = _ReassessmentEndpoint(
      endpoints,
      serializationManager,
    );
    recoveryPlan = _RecoveryPlanEndpoint(
      endpoints,
      serializationManager,
    );
    teacherRecovery = _TeacherRecoveryEndpoint(
      endpoints,
      serializationManager,
    );
    teacherDashboard = _TeacherDashboardEndpoint(
      endpoints,
      serializationManager,
    );
  }
}

class _FutureCalls {
  late final conceptExtraction = _ConceptExtractionFutureCall();

  late final pdfIngestion = _PdfIngestionFutureCall();
}

class _AssessmentEndpoint {
  _AssessmentEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_iw8onlqt.TeacherAssessmentDetailDto> createDiagnosticAssessment(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
    _iln41kqf.AssessmentGenerationConfig config,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'assessment',
            method: 'createDiagnosticAssessment',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'assessment',
          methodName: 'createDiagnosticAssessment',
          parameters: _ist.testObjectToJson({
            'courseId': courseId,
            'config': config,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iw8onlqt.TeacherAssessmentDetailDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iw8onlqt.TeacherAssessmentDetailDto> createPracticeAssessment(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
    _iln41kqf.AssessmentGenerationConfig config,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'assessment',
            method: 'createPracticeAssessment',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'assessment',
          methodName: 'createPracticeAssessment',
          parameters: _ist.testObjectToJson({
            'courseId': courseId,
            'config': config,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iw8onlqt.TeacherAssessmentDetailDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iw8onlqt.TeacherAssessmentDetailDto> getTeacherAssessmentDetail(
    _ist.TestSessionBuilder sessionBuilder,
    String assessmentId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'assessment',
            method: 'getTeacherAssessmentDetail',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'assessment',
          methodName: 'getTeacherAssessmentDetail',
          parameters: _ist.testObjectToJson({'assessmentId': assessmentId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iw8onlqt.TeacherAssessmentDetailDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ipt0u0xy.AssessmentSummaryDto> publishAssessment(
    _ist.TestSessionBuilder sessionBuilder,
    String assessmentId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'assessment',
            method: 'publishAssessment',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'assessment',
          methodName: 'publishAssessment',
          parameters: _ist.testObjectToJson({'assessmentId': assessmentId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ipt0u0xy.AssessmentSummaryDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ipt0u0xy.AssessmentSummaryDto> archiveAssessment(
    _ist.TestSessionBuilder sessionBuilder,
    String assessmentId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'assessment',
            method: 'archiveAssessment',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'assessment',
          methodName: 'archiveAssessment',
          parameters: _ist.testObjectToJson({'assessmentId': assessmentId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ipt0u0xy.AssessmentSummaryDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_ipt0u0xy.AssessmentSummaryDto>> getCourseAssessments(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'assessment',
            method: 'getCourseAssessments',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'assessment',
          methodName: 'getCourseAssessments',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_ipt0u0xy.AssessmentSummaryDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ijuqgmc0.StudentAssessmentDto> getAssessment(
    _ist.TestSessionBuilder sessionBuilder,
    String assessmentId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'assessment',
            method: 'getAssessment',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'assessment',
          methodName: 'getAssessment',
          parameters: _ist.testObjectToJson({'assessmentId': assessmentId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ijuqgmc0.StudentAssessmentDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ihcw2bjb.AttemptSessionDto> startAttempt(
    _ist.TestSessionBuilder sessionBuilder,
    String assessmentId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'assessment',
            method: 'startAttempt',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'assessment',
          methodName: 'startAttempt',
          parameters: _ist.testObjectToJson({'assessmentId': assessmentId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ihcw2bjb.AttemptSessionDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_io70ztkj.SavedAnswerDto> saveAnswer(
    _ist.TestSessionBuilder sessionBuilder,
    String attemptId,
    String questionId,
    _icij18y9.SaveAnswerRequest answer,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'assessment',
            method: 'saveAnswer',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'assessment',
          methodName: 'saveAnswer',
          parameters: _ist.testObjectToJson({
            'attemptId': attemptId,
            'questionId': questionId,
            'answer': answer,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_io70ztkj.SavedAnswerDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_if343wwm.AttemptResultDto> submitAssessment(
    _ist.TestSessionBuilder sessionBuilder,
    String attemptId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'assessment',
            method: 'submitAssessment',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'assessment',
          methodName: 'submitAssessment',
          parameters: _ist.testObjectToJson({'attemptId': attemptId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_if343wwm.AttemptResultDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_ivwmavgt.AttemptSummaryDto>> getMyAttempts(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'assessment',
            method: 'getMyAttempts',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'assessment',
          methodName: 'getMyAttempts',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_ivwmavgt.AttemptSummaryDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_if343wwm.AttemptResultDto> getAttemptResult(
    _ist.TestSessionBuilder sessionBuilder,
    String attemptId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'assessment',
            method: 'getAttemptResult',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'assessment',
          methodName: 'getAttemptResult',
          parameters: _ist.testObjectToJson({'attemptId': attemptId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_if343wwm.AttemptResultDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _EmailIdpEndpoint {
  _EmailIdpEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_is.UuidValue> startOtpLogin(
    _ist.TestSessionBuilder sessionBuilder, {
    required String email,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'startOtpLogin',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'startOtpLogin',
          parameters: _ist.testObjectToJson({'email': email}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_is.UuidValue>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iais.EmailAccountOtpVerificationResult> verifyOtpLoginCode(
    _ist.TestSessionBuilder sessionBuilder, {
    required _is.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'verifyOtpLoginCode',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'verifyOtpLoginCode',
          parameters: _ist.testObjectToJson({
            'otpLoginRequestId': otpLoginRequestId,
            'verificationCode': verificationCode,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iais.EmailAccountOtpVerificationResult>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iacs.AuthSuccess> finishOtpLogin(
    _ist.TestSessionBuilder sessionBuilder, {
    required String otpLoginToken,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'finishOtpLogin',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'finishOtpLogin',
          parameters: _ist.testObjectToJson({'otpLoginToken': otpLoginToken}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iacs.AuthSuccess>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iacs.AuthSuccess> finishOtpRegistration(
    _ist.TestSessionBuilder sessionBuilder, {
    required String otpLoginToken,
    String? password,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'finishOtpRegistration',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'finishOtpRegistration',
          parameters: _ist.testObjectToJson({
            'otpLoginToken': otpLoginToken,
            'password': password,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iacs.AuthSuccess>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iacs.AuthSuccess> login(
    _ist.TestSessionBuilder sessionBuilder, {
    required String email,
    required String password,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'login',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'login',
          parameters: _ist.testObjectToJson({
            'email': email,
            'password': password,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iacs.AuthSuccess>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_is.UuidValue> startRegistration(
    _ist.TestSessionBuilder sessionBuilder, {
    required String email,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'startRegistration',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'startRegistration',
          parameters: _ist.testObjectToJson({'email': email}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_is.UuidValue>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<String> verifyRegistrationCode(
    _ist.TestSessionBuilder sessionBuilder, {
    required _is.UuidValue accountRequestId,
    required String verificationCode,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'verifyRegistrationCode',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'verifyRegistrationCode',
          parameters: _ist.testObjectToJson({
            'accountRequestId': accountRequestId,
            'verificationCode': verificationCode,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<String>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iacs.AuthSuccess> finishRegistration(
    _ist.TestSessionBuilder sessionBuilder, {
    required String registrationToken,
    required String password,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'finishRegistration',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'finishRegistration',
          parameters: _ist.testObjectToJson({
            'registrationToken': registrationToken,
            'password': password,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iacs.AuthSuccess>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_is.UuidValue> startPasswordReset(
    _ist.TestSessionBuilder sessionBuilder, {
    required String email,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'startPasswordReset',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'startPasswordReset',
          parameters: _ist.testObjectToJson({'email': email}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_is.UuidValue>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<String> verifyPasswordResetCode(
    _ist.TestSessionBuilder sessionBuilder, {
    required _is.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'verifyPasswordResetCode',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'verifyPasswordResetCode',
          parameters: _ist.testObjectToJson({
            'passwordResetRequestId': passwordResetRequestId,
            'verificationCode': verificationCode,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<String>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<void> finishPasswordReset(
    _ist.TestSessionBuilder sessionBuilder, {
    required String finishPasswordResetToken,
    required String newPassword,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'finishPasswordReset',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'finishPasswordReset',
          parameters: _ist.testObjectToJson({
            'finishPasswordResetToken': finishPasswordResetToken,
            'newPassword': newPassword,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<void>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<bool> hasAccount(_ist.TestSessionBuilder sessionBuilder) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'emailIdp',
            method: 'hasAccount',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'emailIdp',
          methodName: 'hasAccount',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<bool>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _JwtRefreshEndpoint {
  _JwtRefreshEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_iacs.AuthSuccess> refreshAccessToken(
    _ist.TestSessionBuilder sessionBuilder, {
    String? refreshToken,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'jwtRefresh',
            method: 'refreshAccessToken',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'jwtRefresh',
          methodName: 'refreshAccessToken',
          parameters: _ist.testObjectToJson({'refreshToken': refreshToken}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iacs.AuthSuccess>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _TeacherInviteEndpoint {
  _TeacherInviteEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_iem7i4za.TeacherInviteAcceptanceDto> acceptInvite(
    _ist.TestSessionBuilder sessionBuilder,
    String token,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'teacherInvite',
            method: 'acceptInvite',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'teacherInvite',
          methodName: 'acceptInvite',
          parameters: _ist.testObjectToJson({'token': token}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iem7i4za.TeacherInviteAcceptanceDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _ConceptEndpoint {
  _ConceptEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_ik92pdce.AiJobDto> triggerExtraction(
    _ist.TestSessionBuilder sessionBuilder,
    String documentId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'concept',
            method: 'triggerExtraction',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'concept',
          methodName: 'triggerExtraction',
          parameters: _ist.testObjectToJson({'documentId': documentId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ik92pdce.AiJobDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iiygzutv.ConceptDto>> getCourseConcepts(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId, {
    required bool includeDrafts,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'concept',
            method: 'getCourseConcepts',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'concept',
          methodName: 'getCourseConcepts',
          parameters: _ist.testObjectToJson({
            'courseId': courseId,
            'includeDrafts': includeDrafts,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iiygzutv.ConceptDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i9fxw3yp.ConceptGraphDto> getConceptGraph(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'concept',
            method: 'getConceptGraph',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'concept',
          methodName: 'getConceptGraph',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i9fxw3yp.ConceptGraphDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iiygzutv.ConceptDto> reviewConcept(
    _ist.TestSessionBuilder sessionBuilder,
    String conceptId,
    _ikbnh5of.ConceptStatus status, {
    _ipj5xpbz.ConceptReviewRequest? edits,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'concept',
            method: 'reviewConcept',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'concept',
          methodName: 'reviewConcept',
          parameters: _ist.testObjectToJson({
            'conceptId': conceptId,
            'status': status,
            'edits': edits,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iiygzutv.ConceptDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i6uax46x.ConceptPrerequisiteEdgeDto> addPrerequisite(
    _ist.TestSessionBuilder sessionBuilder,
    String conceptId,
    String prerequisiteConceptId, {
    String? rationale,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'concept',
            method: 'addPrerequisite',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'concept',
          methodName: 'addPrerequisite',
          parameters: _ist.testObjectToJson({
            'conceptId': conceptId,
            'prerequisiteConceptId': prerequisiteConceptId,
            'rationale': rationale,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i6uax46x.ConceptPrerequisiteEdgeDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<void> removePrerequisite(
    _ist.TestSessionBuilder sessionBuilder,
    String edgeId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'concept',
            method: 'removePrerequisite',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'concept',
          methodName: 'removePrerequisite',
          parameters: _ist.testObjectToJson({'edgeId': edgeId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<void>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _CourseEndpoint {
  _CourseEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_ifrmov9i.TeacherCourseSummaryDto> createCourse(
    _ist.TestSessionBuilder sessionBuilder,
    _izpdtklx.CourseRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'course',
            method: 'createCourse',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'course',
          methodName: 'createCourse',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ifrmov9i.TeacherCourseSummaryDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ifrmov9i.TeacherCourseSummaryDto> updateCourse(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
    _izpdtklx.CourseRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'course',
            method: 'updateCourse',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'course',
          methodName: 'updateCourse',
          parameters: _ist.testObjectToJson({
            'courseId': courseId,
            'request': request,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ifrmov9i.TeacherCourseSummaryDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ifrmov9i.TeacherCourseSummaryDto> publishCourse(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
    bool isPublished,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'course',
            method: 'publishCourse',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'course',
          methodName: 'publishCourse',
          parameters: _ist.testObjectToJson({
            'courseId': courseId,
            'isPublished': isPublished,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ifrmov9i.TeacherCourseSummaryDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i8hlkcxf.SubjectDto> createSubject(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
    _i6ssl6m4.SubjectRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'course',
            method: 'createSubject',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'course',
          methodName: 'createSubject',
          parameters: _ist.testObjectToJson({
            'courseId': courseId,
            'request': request,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i8hlkcxf.SubjectDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i8hlkcxf.SubjectDto> updateSubject(
    _ist.TestSessionBuilder sessionBuilder,
    String subjectId,
    _i6ssl6m4.SubjectRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'course',
            method: 'updateSubject',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'course',
          methodName: 'updateSubject',
          parameters: _ist.testObjectToJson({
            'subjectId': subjectId,
            'request': request,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i8hlkcxf.SubjectDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iaynd7qy.CourseCatalogItemDto>> listAvailableCourses(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'course',
            method: 'listAvailableCourses',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'course',
          methodName: 'listAvailableCourses',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iaynd7qy.CourseCatalogItemDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iscthxpk.EnrolledCourseSummaryDto>> getMyCourses(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'course',
            method: 'getMyCourses',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'course',
          methodName: 'getMyCourses',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iscthxpk.EnrolledCourseSummaryDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_ifrmov9i.TeacherCourseSummaryDto>> getTeacherCourses(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'course',
            method: 'getTeacherCourses',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'course',
          methodName: 'getTeacherCourses',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_ifrmov9i.TeacherCourseSummaryDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iasyj1r6.CourseDetailDto> getCourseDetails(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'course',
            method: 'getCourseDetails',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'course',
          methodName: 'getCourseDetails',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iasyj1r6.CourseDetailDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_i8hlkcxf.SubjectDto>> getCourseSubjects(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'course',
            method: 'getCourseSubjects',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'course',
          methodName: 'getCourseSubjects',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_i8hlkcxf.SubjectDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _EnrollmentEndpoint {
  _EnrollmentEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_i3i8bec4.EnrollmentDto> enrollInCourse(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'enrollment',
            method: 'enrollInCourse',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'enrollment',
          methodName: 'enrollInCourse',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i3i8bec4.EnrollmentDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i3i8bec4.EnrollmentDto> withdrawFromCourse(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'enrollment',
            method: 'withdrawFromCourse',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'enrollment',
          methodName: 'withdrawFromCourse',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i3i8bec4.EnrollmentDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_i3i8bec4.EnrollmentDto>> getMyEnrollments(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'enrollment',
            method: 'getMyEnrollments',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'enrollment',
          methodName: 'getMyEnrollments',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_i3i8bec4.EnrollmentDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _LearningProgressEndpoint {
  _LearningProgressEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_iyxajf10.LearningOverviewMetricsDto> getMyMastery(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'learningProgress',
            method: 'getMyMastery',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'learningProgress',
          methodName: 'getMyMastery',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iyxajf10.LearningOverviewMetricsDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_ioh9opg1.ProgressTrendPointDto>> getProgressTrends(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'learningProgress',
            method: 'getProgressTrends',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'learningProgress',
          methodName: 'getProgressTrends',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_ioh9opg1.ProgressTrendPointDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iwqryqzx.WeakConceptItemDto>> getWeakConcepts(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'learningProgress',
            method: 'getWeakConcepts',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'learningProgress',
          methodName: 'getWeakConcepts',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iwqryqzx.WeakConceptItemDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _StudentDashboardEndpoint {
  _StudentDashboardEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_ifpnmzkj.StudentDashboardDto> getDashboard(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'studentDashboard',
            method: 'getDashboard',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'studentDashboard',
          methodName: 'getDashboard',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ifpnmzkj.StudentDashboardDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iffm5kom.PaginatedActivitiesDto> getRecentActivities(
    _ist.TestSessionBuilder sessionBuilder, {
    required int limit,
    required int offset,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'studentDashboard',
            method: 'getRecentActivities',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'studentDashboard',
          methodName: 'getRecentActivities',
          parameters: _ist.testObjectToJson({
            'limit': limit,
            'offset': offset,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iffm5kom.PaginatedActivitiesDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_i0ngc9ia.UpcomingAssessmentDto>> getUpcomingAssessments(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'studentDashboard',
            method: 'getUpcomingAssessments',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'studentDashboard',
          methodName: 'getUpcomingAssessments',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_i0ngc9ia.UpcomingAssessmentDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iyxajf10.LearningOverviewMetricsDto> getLearningSummary(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'studentDashboard',
            method: 'getLearningSummary',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'studentDashboard',
          methodName: 'getLearningSummary',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iyxajf10.LearningOverviewMetricsDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _KnowledgeGapEndpoint {
  _KnowledgeGapEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_iyyf9t90.DiagnosisSummaryDto> diagnoseMyCourse(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'knowledgeGap',
            method: 'diagnoseMyCourse',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'knowledgeGap',
          methodName: 'diagnoseMyCourse',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iyyf9t90.DiagnosisSummaryDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iyyf9t90.DiagnosisSummaryDto> refreshDiagnosis(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'knowledgeGap',
            method: 'refreshDiagnosis',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'knowledgeGap',
          methodName: 'refreshDiagnosis',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iyyf9t90.DiagnosisSummaryDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iqslcqi9.KnowledgeGapDto>> getMyKnowledgeGaps(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'knowledgeGap',
            method: 'getMyKnowledgeGaps',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'knowledgeGap',
          methodName: 'getMyKnowledgeGaps',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iqslcqi9.KnowledgeGapDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iqslcqi9.KnowledgeGapDto> getMyConceptDiagnosis(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
    String conceptId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'knowledgeGap',
            method: 'getMyConceptDiagnosis',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'knowledgeGap',
          methodName: 'getMyConceptDiagnosis',
          parameters: _ist.testObjectToJson({
            'courseId': courseId,
            'conceptId': conceptId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iqslcqi9.KnowledgeGapDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iyyf9t90.DiagnosisSummaryDto> getMyDiagnosisSummary(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'knowledgeGap',
            method: 'getMyDiagnosisSummary',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'knowledgeGap',
          methodName: 'getMyDiagnosisSummary',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iyyf9t90.DiagnosisSummaryDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ich8unei.TeacherCourseGapSummaryDto> getTeacherCourseGapSummary(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'knowledgeGap',
            method: 'getTeacherCourseGapSummary',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'knowledgeGap',
          methodName: 'getTeacherCourseGapSummary',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ich8unei.TeacherCourseGapSummaryDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iqslcqi9.KnowledgeGapDto>> getTeacherStudentGaps(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
    String studentEnrollmentId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'knowledgeGap',
            method: 'getTeacherStudentGaps',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'knowledgeGap',
          methodName: 'getTeacherStudentGaps',
          parameters: _ist.testObjectToJson({
            'courseId': courseId,
            'studentEnrollmentId': studentEnrollmentId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iqslcqi9.KnowledgeGapDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _DocumentEndpoint {
  _DocumentEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_iozkaog5.DocumentUploadTicketDto> requestUpload(
    _ist.TestSessionBuilder sessionBuilder, {
    required String courseId,
    String? subjectId,
    required String fileName,
    required int byteSize,
    required String sha256Hex,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'document',
            method: 'requestUpload',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'document',
          methodName: 'requestUpload',
          parameters: _ist.testObjectToJson({
            'courseId': courseId,
            'subjectId': subjectId,
            'fileName': fileName,
            'byteSize': byteSize,
            'sha256Hex': sha256Hex,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iozkaog5.DocumentUploadTicketDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ipvmj1lm.DocumentStatusDto> finalizeUpload(
    _ist.TestSessionBuilder sessionBuilder,
    String documentId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'document',
            method: 'finalizeUpload',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'document',
          methodName: 'finalizeUpload',
          parameters: _ist.testObjectToJson({'documentId': documentId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ipvmj1lm.DocumentStatusDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_irf8n75z.CourseDocumentDto>> getCourseDocuments(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'document',
            method: 'getCourseDocuments',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'document',
          methodName: 'getCourseDocuments',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_irf8n75z.CourseDocumentDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ipvmj1lm.DocumentStatusDto> getDocumentStatus(
    _ist.TestSessionBuilder sessionBuilder,
    String documentId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'document',
            method: 'getDocumentStatus',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'document',
          methodName: 'getDocumentStatus',
          parameters: _ist.testObjectToJson({'documentId': documentId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ipvmj1lm.DocumentStatusDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i1bkmghq.DocumentDownloadUrlDto> getDownloadUrl(
    _ist.TestSessionBuilder sessionBuilder,
    String documentId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'document',
            method: 'getDownloadUrl',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'document',
          methodName: 'getDownloadUrl',
          parameters: _ist.testObjectToJson({'documentId': documentId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i1bkmghq.DocumentDownloadUrlDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<void> deleteDocument(
    _ist.TestSessionBuilder sessionBuilder,
    String documentId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'document',
            method: 'deleteDocument',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'document',
          methodName: 'deleteDocument',
          parameters: _ist.testObjectToJson({'documentId': documentId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<void>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _GreetingEndpoint {
  _GreetingEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_ir0t56hu.Greeting> hello(
    _ist.TestSessionBuilder sessionBuilder,
    String name,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'greeting',
            method: 'hello',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'greeting',
          methodName: 'hello',
          parameters: _ist.testObjectToJson({'name': name}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ir0t56hu.Greeting>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _StudentProfileEndpoint {
  _StudentProfileEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_ib7gec9y.CurrentUserState> getCurrentUser(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'studentProfile',
            method: 'getCurrentUser',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'studentProfile',
          methodName: 'getCurrentUser',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ib7gec9y.CurrentUserState>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_imemdi81.StudentProfileDto> getMyProfile(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'studentProfile',
            method: 'getMyProfile',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'studentProfile',
          methodName: 'getMyProfile',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_imemdi81.StudentProfileDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_imemdi81.StudentProfileDto> completeProfile(
    _ist.TestSessionBuilder sessionBuilder,
    _iyr0gffu.StudentProfileRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'studentProfile',
            method: 'completeProfile',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'studentProfile',
          methodName: 'completeProfile',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_imemdi81.StudentProfileDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_imemdi81.StudentProfileDto> updateMyProfile(
    _ist.TestSessionBuilder sessionBuilder,
    _iyr0gffu.StudentProfileRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'studentProfile',
            method: 'updateMyProfile',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'studentProfile',
          methodName: 'updateMyProfile',
          parameters: _ist.testObjectToJson({'request': request}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_imemdi81.StudentProfileDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _ReassessmentEndpoint {
  _ReassessmentEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_ix961rxh.ReassessmentDetailDto> createMyReassessment(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'reassessment',
            method: 'createMyReassessment',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'reassessment',
          methodName: 'createMyReassessment',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ix961rxh.ReassessmentDetailDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_irq9h1aq.ReassessmentSummaryDto>> getMyReassessments(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'reassessment',
            method: 'getMyReassessments',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'reassessment',
          methodName: 'getMyReassessments',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_irq9h1aq.ReassessmentSummaryDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ix961rxh.ReassessmentDetailDto> getMyReassessmentDetails(
    _ist.TestSessionBuilder sessionBuilder,
    String reassessmentId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'reassessment',
            method: 'getMyReassessmentDetails',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'reassessment',
          methodName: 'getMyReassessmentDetails',
          parameters: _ist.testObjectToJson({'reassessmentId': reassessmentId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ix961rxh.ReassessmentDetailDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ihcw2bjb.AttemptSessionDto> startReassessment(
    _ist.TestSessionBuilder sessionBuilder,
    String reassessmentId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'reassessment',
            method: 'startReassessment',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'reassessment',
          methodName: 'startReassessment',
          parameters: _ist.testObjectToJson({'reassessmentId': reassessmentId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ihcw2bjb.AttemptSessionDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_if343wwm.AttemptResultDto> submitReassessment(
    _ist.TestSessionBuilder sessionBuilder,
    String attemptId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'reassessment',
            method: 'submitReassessment',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'reassessment',
          methodName: 'submitReassessment',
          parameters: _ist.testObjectToJson({'attemptId': attemptId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_if343wwm.AttemptResultDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ihroeza7.CourseImprovementSummaryDto> getMyImprovementSummary(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'reassessment',
            method: 'getMyImprovementSummary',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'reassessment',
          methodName: 'getMyImprovementSummary',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ihroeza7.CourseImprovementSummaryDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ijy36jih.ConceptImprovementDto> getMyConceptImprovement(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
    String conceptId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'reassessment',
            method: 'getMyConceptImprovement',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'reassessment',
          methodName: 'getMyConceptImprovement',
          parameters: _ist.testObjectToJson({
            'courseId': courseId,
            'conceptId': conceptId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ijy36jih.ConceptImprovementDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ig5om9f8.StudentImprovementHistoryDto> getMyImprovementHistory(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'reassessment',
            method: 'getMyImprovementHistory',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'reassessment',
          methodName: 'getMyImprovementHistory',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ig5om9f8.StudentImprovementHistoryDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_i3h6m9x0.ImprovementTrendDto>> getMyImprovementTrends(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'reassessment',
            method: 'getMyImprovementTrends',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'reassessment',
          methodName: 'getMyImprovementTrends',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_i3h6m9x0.ImprovementTrendDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _RecoveryPlanEndpoint {
  _RecoveryPlanEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_iep6wjhr.RecoveryPlanDetailDto?> generateMyRecoveryPlan(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'recoveryPlan',
            method: 'generateMyRecoveryPlan',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'recoveryPlan',
          methodName: 'generateMyRecoveryPlan',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iep6wjhr.RecoveryPlanDetailDto?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iep6wjhr.RecoveryPlanDetailDto?> getMyActiveRecoveryPlan(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'recoveryPlan',
            method: 'getMyActiveRecoveryPlan',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'recoveryPlan',
          methodName: 'getMyActiveRecoveryPlan',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iep6wjhr.RecoveryPlanDetailDto?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iaf1pw9b.RecoveryPlanSummaryDto>> getMyRecoveryPlans(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'recoveryPlan',
            method: 'getMyRecoveryPlans',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'recoveryPlan',
          methodName: 'getMyRecoveryPlans',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iaf1pw9b.RecoveryPlanSummaryDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iep6wjhr.RecoveryPlanDetailDto> getRecoveryPlanDetails(
    _ist.TestSessionBuilder sessionBuilder,
    String planId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'recoveryPlan',
            method: 'getRecoveryPlanDetails',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'recoveryPlan',
          methodName: 'getRecoveryPlanDetails',
          parameters: _ist.testObjectToJson({'planId': planId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iep6wjhr.RecoveryPlanDetailDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_imzdl6vd.RecoveryProgressDto> completeRecoveryActivity(
    _ist.TestSessionBuilder sessionBuilder,
    String activityId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'recoveryPlan',
            method: 'completeRecoveryActivity',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'recoveryPlan',
          methodName: 'completeRecoveryActivity',
          parameters: _ist.testObjectToJson({'activityId': activityId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_imzdl6vd.RecoveryProgressDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_imzdl6vd.RecoveryProgressDto> getRecoveryProgress(
    _ist.TestSessionBuilder sessionBuilder,
    String planId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'recoveryPlan',
            method: 'getRecoveryProgress',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'recoveryPlan',
          methodName: 'getRecoveryProgress',
          parameters: _ist.testObjectToJson({'planId': planId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_imzdl6vd.RecoveryProgressDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iaf1pw9b.RecoveryPlanSummaryDto> cancelRecoveryPlan(
    _ist.TestSessionBuilder sessionBuilder,
    String planId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'recoveryPlan',
            method: 'cancelRecoveryPlan',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'recoveryPlan',
          methodName: 'cancelRecoveryPlan',
          parameters: _ist.testObjectToJson({'planId': planId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iaf1pw9b.RecoveryPlanSummaryDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i68usbr8.StudentStudyBudgetDto> getMyStudyBudget(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'recoveryPlan',
            method: 'getMyStudyBudget',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'recoveryPlan',
          methodName: 'getMyStudyBudget',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i68usbr8.StudentStudyBudgetDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i68usbr8.StudentStudyBudgetDto> updateMyStudyBudget(
    _ist.TestSessionBuilder sessionBuilder,
    int dailyStudyBudgetMinutes,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'recoveryPlan',
            method: 'updateMyStudyBudget',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'recoveryPlan',
          methodName: 'updateMyStudyBudget',
          parameters: _ist.testObjectToJson({
            'dailyStudyBudgetMinutes': dailyStudyBudgetMinutes,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i68usbr8.StudentStudyBudgetDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_imzdl6vd.RecoveryProgressDto> updateRecoveryActivityStatus(
    _ist.TestSessionBuilder sessionBuilder,
    String activityId,
    _iwxjc5eu.UpdateRecoveryTaskRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'recoveryPlan',
            method: 'updateRecoveryActivityStatus',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'recoveryPlan',
          methodName: 'updateRecoveryActivityStatus',
          parameters: _ist.testObjectToJson({
            'activityId': activityId,
            'request': request,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_imzdl6vd.RecoveryProgressDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iwtaws6b.TeacherRecoverySummaryDto> getTeacherRecoverySummary(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'recoveryPlan',
            method: 'getTeacherRecoverySummary',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'recoveryPlan',
          methodName: 'getTeacherRecoverySummary',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iwtaws6b.TeacherRecoverySummaryDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _TeacherRecoveryEndpoint {
  _TeacherRecoveryEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_iwtaws6b.TeacherRecoverySummaryDto> getCourseRecoverySummary(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'teacherRecovery',
            method: 'getCourseRecoverySummary',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'teacherRecovery',
          methodName: 'getCourseRecoverySummary',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iwtaws6b.TeacherRecoverySummaryDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ig6wbzac.PaginatedTeacherRecoveryPlansDto>
  getCohortRecoveryPlans(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId, {
    required int page,
    required int pageSize,
    _ielpr4lx.RecoveryPlanStatus? status,
    bool? hasPinnedOrAssigned,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'teacherRecovery',
            method: 'getCohortRecoveryPlans',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'teacherRecovery',
          methodName: 'getCohortRecoveryPlans',
          parameters: _ist.testObjectToJson({
            'courseId': courseId,
            'page': page,
            'pageSize': pageSize,
            'status': status,
            'hasPinnedOrAssigned': hasPinnedOrAssigned,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ig6wbzac.PaginatedTeacherRecoveryPlansDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iep6wjhr.RecoveryPlanDetailDto?> getStudentRecoveryPlan(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
    String studentEnrollmentId, {
    String? planId,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'teacherRecovery',
            method: 'getStudentRecoveryPlan',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'teacherRecovery',
          methodName: 'getStudentRecoveryPlan',
          parameters: _ist.testObjectToJson({
            'courseId': courseId,
            'studentEnrollmentId': studentEnrollmentId,
            'planId': planId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iep6wjhr.RecoveryPlanDetailDto?>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iwy4jgji.RecoveryActivityDto> assignIntervention(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
    String studentEnrollmentId,
    _iibjgjh0.AssignInterventionRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'teacherRecovery',
            method: 'assignIntervention',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'teacherRecovery',
          methodName: 'assignIntervention',
          parameters: _ist.testObjectToJson({
            'courseId': courseId,
            'studentEnrollmentId': studentEnrollmentId,
            'request': request,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iwy4jgji.RecoveryActivityDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iwy4jgji.RecoveryActivityDto> updateActivityOverride(
    _ist.TestSessionBuilder sessionBuilder,
    String activityId,
    _izxbu82v.TeacherActivityOverrideRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'teacherRecovery',
            method: 'updateActivityOverride',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'teacherRecovery',
          methodName: 'updateActivityOverride',
          parameters: _ist.testObjectToJson({
            'activityId': activityId,
            'request': request,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iwy4jgji.RecoveryActivityDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iaf1pw9b.RecoveryPlanSummaryDto> updatePlanNote(
    _ist.TestSessionBuilder sessionBuilder,
    String planId,
    _i2p0pr9j.TeacherPlanNoteRequest request,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'teacherRecovery',
            method: 'updatePlanNote',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'teacherRecovery',
          methodName: 'updatePlanNote',
          parameters: _ist.testObjectToJson({
            'planId': planId,
            'request': request,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iaf1pw9b.RecoveryPlanSummaryDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _TeacherDashboardEndpoint {
  _TeacherDashboardEndpoint(
    this._endpointDispatch,
    this._serializationManager,
  );

  final _is.EndpointDispatch _endpointDispatch;

  final _is.SerializationManager _serializationManager;

  _ida.Future<_i7sjp4e9.TeacherDashboardDto> getDashboardSummary(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'teacherDashboard',
            method: 'getDashboardSummary',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'teacherDashboard',
          methodName: 'getDashboardSummary',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i7sjp4e9.TeacherDashboardDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_ifrmov9i.TeacherCourseSummaryDto>> getMyCoursesOverview(
    _ist.TestSessionBuilder sessionBuilder,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'teacherDashboard',
            method: 'getMyCoursesOverview',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'teacherDashboard',
          methodName: 'getMyCoursesOverview',
          parameters: _ist.testObjectToJson({}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_ifrmov9i.TeacherCourseSummaryDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ij3ikteh.TeacherCourseAnalyticsDto> getCourseAnalytics(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'teacherDashboard',
            method: 'getCourseAnalytics',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'teacherDashboard',
          methodName: 'getCourseAnalytics',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ij3ikteh.TeacherCourseAnalyticsDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<List<_iv398enh.TeacherConceptAnalyticsDto>>
  getCourseConceptAnalytics(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'teacherDashboard',
            method: 'getCourseConceptAnalytics',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'teacherDashboard',
          methodName: 'getCourseConceptAnalytics',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<List<_iv398enh.TeacherConceptAnalyticsDto>>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_i11c1t61.PaginatedTeacherStudentsDto> getCourseStudentProgress(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId, {
    required int page,
    required int pageSize,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'teacherDashboard',
            method: 'getCourseStudentProgress',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'teacherDashboard',
          methodName: 'getCourseStudentProgress',
          parameters: _ist.testObjectToJson({
            'courseId': courseId,
            'page': page,
            'pageSize': pageSize,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_i11c1t61.PaginatedTeacherStudentsDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_irsgj9o4.TeacherStudentDetailDto> getStudentCourseProgress(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
    String studentEnrollmentId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'teacherDashboard',
            method: 'getStudentCourseProgress',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'teacherDashboard',
          methodName: 'getStudentCourseProgress',
          parameters: _ist.testObjectToJson({
            'courseId': courseId,
            'studentEnrollmentId': studentEnrollmentId,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_irsgj9o4.TeacherStudentDetailDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_idt4u5l0.TeacherImprovementAnalyticsDto>
  getCourseImprovementAnalytics(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'teacherDashboard',
            method: 'getCourseImprovementAnalytics',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'teacherDashboard',
          methodName: 'getCourseImprovementAnalytics',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_idt4u5l0.TeacherImprovementAnalyticsDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iwtaws6b.TeacherRecoverySummaryDto> getCourseRecoveryAnalytics(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'teacherDashboard',
            method: 'getCourseRecoveryAnalytics',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'teacherDashboard',
          methodName: 'getCourseRecoveryAnalytics',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iwtaws6b.TeacherRecoverySummaryDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_ijvf6tg7.TeacherAssessmentAnalyticsDto>
  getCourseAssessmentAnalytics(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId,
  ) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'teacherDashboard',
            method: 'getCourseAssessmentAnalytics',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'teacherDashboard',
          methodName: 'getCourseAssessmentAnalytics',
          parameters: _ist.testObjectToJson({'courseId': courseId}),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_ijvf6tg7.TeacherAssessmentAnalyticsDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }

  _ida.Future<_iffm5kom.PaginatedActivitiesDto> getRecentCourseActivities(
    _ist.TestSessionBuilder sessionBuilder,
    String courseId, {
    required int limit,
    required int offset,
  }) async {
    return _ist.callAwaitableFunctionAndHandleExceptions(() async {
      var _localUniqueSession =
          (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild(
            endpoint: 'teacherDashboard',
            method: 'getRecentCourseActivities',
          );
      try {
        var _localCallContext = await _endpointDispatch.getMethodCallContext(
          createSessionCallback: (_) => _localUniqueSession,
          endpointPath: 'teacherDashboard',
          methodName: 'getRecentCourseActivities',
          parameters: _ist.testObjectToJson({
            'courseId': courseId,
            'limit': limit,
            'offset': offset,
          }),
          serializationManager: _serializationManager,
        );
        var _localReturnValue =
            await (_localCallContext.method.call(
                  _localUniqueSession,
                  _localCallContext.arguments,
                )
                as _ida.Future<_iffm5kom.PaginatedActivitiesDto>);
        return _localReturnValue;
      } finally {
        await _localUniqueSession.close();
      }
    });
  }
}

class _ConceptExtractionFutureCall {
  Future<void> extractForJob(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue jobId,
  ) async {
    var object = _ixd4t4jr.ConceptExtractionFutureCallExtractForJobModel(
      jobId: jobId,
    );
    var _localUniqueSession =
        (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild();
    try {
      await _i0lvfn1e.ConceptExtractionExtractForJobFutureCall().invoke(
        _localUniqueSession,
        object,
      );
    } finally {
      await _localUniqueSession.close();
    }
  }
}

class _PdfIngestionFutureCall {
  Future<void> processDocument(
    _ist.TestSessionBuilder sessionBuilder,
    _is.UuidValue documentId,
  ) async {
    var object = _i3lz5oqs.PdfIngestionFutureCallProcessDocumentModel(
      documentId: documentId,
    );
    var _localUniqueSession =
        (sessionBuilder as _ist.InternalTestSessionBuilder).internalBuild();
    try {
      await _i0lvfn1e.PdfIngestionProcessDocumentFutureCall().invoke(
        _localUniqueSession,
        object,
      );
    } finally {
      await _localUniqueSession.close();
    }
  }
}
