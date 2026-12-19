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
import 'package:learnpulse_server/src/generated/assessments/models/assessment_generation_config.dart'
    as _iln41kqf;
import 'package:learnpulse_server/src/generated/assessments/models/save_answer_request.dart'
    as _icij18y9;
import 'package:learnpulse_server/src/generated/concepts/models/concept_review_request.dart'
    as _ipj5xpbz;
import 'package:learnpulse_server/src/generated/concepts/models/concept_status.dart'
    as _ikbnh5of;
import 'package:learnpulse_server/src/generated/courses/models/course_request.dart'
    as _izpdtklx;
import 'package:learnpulse_server/src/generated/courses/models/subject_request.dart'
    as _i6ssl6m4;
import 'package:learnpulse_server/src/generated/future_calls.dart' as _i0lvfn1e;
import 'package:learnpulse_server/src/generated/profile/models/student_profile_request.dart'
    as _iyr0gffu;
import 'package:learnpulse_server/src/generated/recovery/models/assign_intervention_request.dart'
    as _iibjgjh0;
import 'package:learnpulse_server/src/generated/recovery/models/recovery_plan_status.dart'
    as _ielpr4lx;
import 'package:learnpulse_server/src/generated/recovery/models/teacher_activity_override_request.dart'
    as _izxbu82v;
import 'package:learnpulse_server/src/generated/recovery/models/teacher_plan_note_request.dart'
    as _i2p0pr9j;
import 'package:learnpulse_server/src/generated/recovery/models/update_recovery_task_request.dart'
    as _iwxjc5eu;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../assessments/assessment_endpoint.dart' as _ianmcjcg;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../auth/teacher_invite_endpoint.dart' as _iblz7nyq;
import '../concepts/concept_endpoint.dart' as _i0h10o36;
import '../courses/course_endpoint.dart' as _il8zw2zc;
import '../courses/enrollment_endpoint.dart' as _ibo213uk;
import '../dashboard/learning_progress_endpoint.dart' as _idq3uif8;
import '../dashboard/student_dashboard_endpoint.dart' as _ir00zz95;
import '../diagnosis/knowledge_gap_endpoint.dart' as _ixbx070h;
import '../documents/document_endpoint.dart' as _i6slyhtr;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../profile/student_profile_endpoint.dart' as _iw1kgtf8;
import '../reassessment/reassessment_endpoint.dart' as _ie9tr2ur;
import '../recovery/recovery_plan_endpoint.dart' as _inw51600;
import '../recovery/teacher_recovery_endpoint.dart' as _izwmj8n6;
import '../teacher_analytics/teacher_dashboard_endpoint.dart' as _i0w47ak3;
export 'future_calls.dart' show ServerpodFutureCallsGetter;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'assessment': _ianmcjcg.AssessmentEndpoint()
        ..initialize(
          server,
          'assessment',
          null,
        ),
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'teacherInvite': _iblz7nyq.TeacherInviteEndpoint()
        ..initialize(
          server,
          'teacherInvite',
          null,
        ),
      'concept': _i0h10o36.ConceptEndpoint()
        ..initialize(
          server,
          'concept',
          null,
        ),
      'course': _il8zw2zc.CourseEndpoint()
        ..initialize(
          server,
          'course',
          null,
        ),
      'enrollment': _ibo213uk.EnrollmentEndpoint()
        ..initialize(
          server,
          'enrollment',
          null,
        ),
      'learningProgress': _idq3uif8.LearningProgressEndpoint()
        ..initialize(
          server,
          'learningProgress',
          null,
        ),
      'studentDashboard': _ir00zz95.StudentDashboardEndpoint()
        ..initialize(
          server,
          'studentDashboard',
          null,
        ),
      'knowledgeGap': _ixbx070h.KnowledgeGapEndpoint()
        ..initialize(
          server,
          'knowledgeGap',
          null,
        ),
      'document': _i6slyhtr.DocumentEndpoint()
        ..initialize(
          server,
          'document',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'studentProfile': _iw1kgtf8.StudentProfileEndpoint()
        ..initialize(
          server,
          'studentProfile',
          null,
        ),
      'reassessment': _ie9tr2ur.ReassessmentEndpoint()
        ..initialize(
          server,
          'reassessment',
          null,
        ),
      'recoveryPlan': _inw51600.RecoveryPlanEndpoint()
        ..initialize(
          server,
          'recoveryPlan',
          null,
        ),
      'teacherRecovery': _izwmj8n6.TeacherRecoveryEndpoint()
        ..initialize(
          server,
          'teacherRecovery',
          null,
        ),
      'teacherDashboard': _i0w47ak3.TeacherDashboardEndpoint()
        ..initialize(
          server,
          'teacherDashboard',
          null,
        ),
    };
    connectors['assessment'] = _is.EndpointConnector(
      name: 'assessment',
      endpoint: endpoints['assessment']!,
      methodConnectors: {
        'createDiagnosticAssessment': _is.MethodConnector(
          name: 'createDiagnosticAssessment',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'config': _is.ParameterDescription(
              name: 'config',
              type: _is.getType<_iln41kqf.AssessmentGenerationConfig>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _ianmcjcg.AssessmentEndpoint)
                      .createDiagnosticAssessment(
                        session,
                        params['courseId'],
                        params['config'],
                      ),
        ),
        'createPracticeAssessment': _is.MethodConnector(
          name: 'createPracticeAssessment',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'config': _is.ParameterDescription(
              name: 'config',
              type: _is.getType<_iln41kqf.AssessmentGenerationConfig>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _ianmcjcg.AssessmentEndpoint)
                      .createPracticeAssessment(
                        session,
                        params['courseId'],
                        params['config'],
                      ),
        ),
        'getTeacherAssessmentDetail': _is.MethodConnector(
          name: 'getTeacherAssessmentDetail',
          params: {
            'assessmentId': _is.ParameterDescription(
              name: 'assessmentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _ianmcjcg.AssessmentEndpoint)
                      .getTeacherAssessmentDetail(
                        session,
                        params['assessmentId'],
                      ),
        ),
        'publishAssessment': _is.MethodConnector(
          name: 'publishAssessment',
          params: {
            'assessmentId': _is.ParameterDescription(
              name: 'assessmentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _ianmcjcg.AssessmentEndpoint)
                      .publishAssessment(
                        session,
                        params['assessmentId'],
                      ),
        ),
        'archiveAssessment': _is.MethodConnector(
          name: 'archiveAssessment',
          params: {
            'assessmentId': _is.ParameterDescription(
              name: 'assessmentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _ianmcjcg.AssessmentEndpoint)
                      .archiveAssessment(
                        session,
                        params['assessmentId'],
                      ),
        ),
        'getCourseAssessments': _is.MethodConnector(
          name: 'getCourseAssessments',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _ianmcjcg.AssessmentEndpoint)
                      .getCourseAssessments(
                        session,
                        params['courseId'],
                      ),
        ),
        'getAssessment': _is.MethodConnector(
          name: 'getAssessment',
          params: {
            'assessmentId': _is.ParameterDescription(
              name: 'assessmentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _ianmcjcg.AssessmentEndpoint)
                      .getAssessment(
                        session,
                        params['assessmentId'],
                      ),
        ),
        'startAttempt': _is.MethodConnector(
          name: 'startAttempt',
          params: {
            'assessmentId': _is.ParameterDescription(
              name: 'assessmentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _ianmcjcg.AssessmentEndpoint)
                      .startAttempt(
                        session,
                        params['assessmentId'],
                      ),
        ),
        'saveAnswer': _is.MethodConnector(
          name: 'saveAnswer',
          params: {
            'attemptId': _is.ParameterDescription(
              name: 'attemptId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'questionId': _is.ParameterDescription(
              name: 'questionId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'answer': _is.ParameterDescription(
              name: 'answer',
              type: _is.getType<_icij18y9.SaveAnswerRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _ianmcjcg.AssessmentEndpoint)
                      .saveAnswer(
                        session,
                        params['attemptId'],
                        params['questionId'],
                        params['answer'],
                      ),
        ),
        'submitAssessment': _is.MethodConnector(
          name: 'submitAssessment',
          params: {
            'attemptId': _is.ParameterDescription(
              name: 'attemptId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _ianmcjcg.AssessmentEndpoint)
                      .submitAssessment(
                        session,
                        params['attemptId'],
                      ),
        ),
        'getMyAttempts': _is.MethodConnector(
          name: 'getMyAttempts',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _ianmcjcg.AssessmentEndpoint)
                      .getMyAttempts(
                        session,
                        params['courseId'],
                      ),
        ),
        'getAttemptResult': _is.MethodConnector(
          name: 'getAttemptResult',
          params: {
            'attemptId': _is.ParameterDescription(
              name: 'attemptId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['assessment'] as _ianmcjcg.AssessmentEndpoint)
                      .getAttemptResult(
                        session,
                        params['attemptId'],
                      ),
        ),
      },
    );
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['teacherInvite'] = _is.EndpointConnector(
      name: 'teacherInvite',
      endpoint: endpoints['teacherInvite']!,
      methodConnectors: {
        'acceptInvite': _is.MethodConnector(
          name: 'acceptInvite',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teacherInvite']
                          as _iblz7nyq.TeacherInviteEndpoint)
                      .acceptInvite(
                        session,
                        params['token'],
                      ),
        ),
      },
    );
    connectors['concept'] = _is.EndpointConnector(
      name: 'concept',
      endpoint: endpoints['concept']!,
      methodConnectors: {
        'triggerExtraction': _is.MethodConnector(
          name: 'triggerExtraction',
          params: {
            'documentId': _is.ParameterDescription(
              name: 'documentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['concept'] as _i0h10o36.ConceptEndpoint)
                  .triggerExtraction(
                    session,
                    params['documentId'],
                  ),
        ),
        'getCourseConcepts': _is.MethodConnector(
          name: 'getCourseConcepts',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'includeDrafts': _is.ParameterDescription(
              name: 'includeDrafts',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['concept'] as _i0h10o36.ConceptEndpoint)
                  .getCourseConcepts(
                    session,
                    params['courseId'],
                    includeDrafts: params['includeDrafts'],
                  ),
        ),
        'getConceptGraph': _is.MethodConnector(
          name: 'getConceptGraph',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['concept'] as _i0h10o36.ConceptEndpoint)
                  .getConceptGraph(
                    session,
                    params['courseId'],
                  ),
        ),
        'reviewConcept': _is.MethodConnector(
          name: 'reviewConcept',
          params: {
            'conceptId': _is.ParameterDescription(
              name: 'conceptId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_ikbnh5of.ConceptStatus>(),
              nullable: false,
            ),
            'edits': _is.ParameterDescription(
              name: 'edits',
              type: _is.getType<_ipj5xpbz.ConceptReviewRequest?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['concept'] as _i0h10o36.ConceptEndpoint)
                  .reviewConcept(
                    session,
                    params['conceptId'],
                    params['status'],
                    edits: params['edits'],
                  ),
        ),
        'addPrerequisite': _is.MethodConnector(
          name: 'addPrerequisite',
          params: {
            'conceptId': _is.ParameterDescription(
              name: 'conceptId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'prerequisiteConceptId': _is.ParameterDescription(
              name: 'prerequisiteConceptId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'rationale': _is.ParameterDescription(
              name: 'rationale',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['concept'] as _i0h10o36.ConceptEndpoint)
                  .addPrerequisite(
                    session,
                    params['conceptId'],
                    params['prerequisiteConceptId'],
                    rationale: params['rationale'],
                  ),
        ),
        'removePrerequisite': _is.MethodConnector(
          name: 'removePrerequisite',
          params: {
            'edgeId': _is.ParameterDescription(
              name: 'edgeId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['concept'] as _i0h10o36.ConceptEndpoint)
                  .removePrerequisite(
                    session,
                    params['edgeId'],
                  ),
        ),
      },
    );
    connectors['course'] = _is.EndpointConnector(
      name: 'course',
      endpoint: endpoints['course']!,
      methodConnectors: {
        'createCourse': _is.MethodConnector(
          name: 'createCourse',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_izpdtklx.CourseRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['course'] as _il8zw2zc.CourseEndpoint)
                  .createCourse(
                    session,
                    params['request'],
                  ),
        ),
        'updateCourse': _is.MethodConnector(
          name: 'updateCourse',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_izpdtklx.CourseRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['course'] as _il8zw2zc.CourseEndpoint)
                  .updateCourse(
                    session,
                    params['courseId'],
                    params['request'],
                  ),
        ),
        'publishCourse': _is.MethodConnector(
          name: 'publishCourse',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'isPublished': _is.ParameterDescription(
              name: 'isPublished',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['course'] as _il8zw2zc.CourseEndpoint)
                  .publishCourse(
                    session,
                    params['courseId'],
                    params['isPublished'],
                  ),
        ),
        'createSubject': _is.MethodConnector(
          name: 'createSubject',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i6ssl6m4.SubjectRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['course'] as _il8zw2zc.CourseEndpoint)
                  .createSubject(
                    session,
                    params['courseId'],
                    params['request'],
                  ),
        ),
        'updateSubject': _is.MethodConnector(
          name: 'updateSubject',
          params: {
            'subjectId': _is.ParameterDescription(
              name: 'subjectId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i6ssl6m4.SubjectRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['course'] as _il8zw2zc.CourseEndpoint)
                  .updateSubject(
                    session,
                    params['subjectId'],
                    params['request'],
                  ),
        ),
        'listAvailableCourses': _is.MethodConnector(
          name: 'listAvailableCourses',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['course'] as _il8zw2zc.CourseEndpoint)
                  .listAvailableCourses(session),
        ),
        'getMyCourses': _is.MethodConnector(
          name: 'getMyCourses',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['course'] as _il8zw2zc.CourseEndpoint)
                  .getMyCourses(session),
        ),
        'getTeacherCourses': _is.MethodConnector(
          name: 'getTeacherCourses',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['course'] as _il8zw2zc.CourseEndpoint)
                  .getTeacherCourses(session),
        ),
        'getCourseDetails': _is.MethodConnector(
          name: 'getCourseDetails',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['course'] as _il8zw2zc.CourseEndpoint)
                  .getCourseDetails(
                    session,
                    params['courseId'],
                  ),
        ),
        'getCourseSubjects': _is.MethodConnector(
          name: 'getCourseSubjects',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['course'] as _il8zw2zc.CourseEndpoint)
                  .getCourseSubjects(
                    session,
                    params['courseId'],
                  ),
        ),
      },
    );
    connectors['enrollment'] = _is.EndpointConnector(
      name: 'enrollment',
      endpoint: endpoints['enrollment']!,
      methodConnectors: {
        'enrollInCourse': _is.MethodConnector(
          name: 'enrollInCourse',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['enrollment'] as _ibo213uk.EnrollmentEndpoint)
                      .enrollInCourse(
                        session,
                        params['courseId'],
                      ),
        ),
        'withdrawFromCourse': _is.MethodConnector(
          name: 'withdrawFromCourse',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['enrollment'] as _ibo213uk.EnrollmentEndpoint)
                      .withdrawFromCourse(
                        session,
                        params['courseId'],
                      ),
        ),
        'getMyEnrollments': _is.MethodConnector(
          name: 'getMyEnrollments',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['enrollment'] as _ibo213uk.EnrollmentEndpoint)
                      .getMyEnrollments(session),
        ),
      },
    );
    connectors['learningProgress'] = _is.EndpointConnector(
      name: 'learningProgress',
      endpoint: endpoints['learningProgress']!,
      methodConnectors: {
        'getMyMastery': _is.MethodConnector(
          name: 'getMyMastery',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['learningProgress']
                          as _idq3uif8.LearningProgressEndpoint)
                      .getMyMastery(session),
        ),
        'getProgressTrends': _is.MethodConnector(
          name: 'getProgressTrends',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['learningProgress']
                          as _idq3uif8.LearningProgressEndpoint)
                      .getProgressTrends(session),
        ),
        'getWeakConcepts': _is.MethodConnector(
          name: 'getWeakConcepts',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['learningProgress']
                          as _idq3uif8.LearningProgressEndpoint)
                      .getWeakConcepts(session),
        ),
      },
    );
    connectors['studentDashboard'] = _is.EndpointConnector(
      name: 'studentDashboard',
      endpoint: endpoints['studentDashboard']!,
      methodConnectors: {
        'getDashboard': _is.MethodConnector(
          name: 'getDashboard',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['studentDashboard']
                          as _ir00zz95.StudentDashboardEndpoint)
                      .getDashboard(session),
        ),
        'getRecentActivities': _is.MethodConnector(
          name: 'getRecentActivities',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['studentDashboard']
                          as _ir00zz95.StudentDashboardEndpoint)
                      .getRecentActivities(
                        session,
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'getUpcomingAssessments': _is.MethodConnector(
          name: 'getUpcomingAssessments',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['studentDashboard']
                          as _ir00zz95.StudentDashboardEndpoint)
                      .getUpcomingAssessments(session),
        ),
        'getLearningSummary': _is.MethodConnector(
          name: 'getLearningSummary',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['studentDashboard']
                          as _ir00zz95.StudentDashboardEndpoint)
                      .getLearningSummary(session),
        ),
      },
    );
    connectors['knowledgeGap'] = _is.EndpointConnector(
      name: 'knowledgeGap',
      endpoint: endpoints['knowledgeGap']!,
      methodConnectors: {
        'diagnoseMyCourse': _is.MethodConnector(
          name: 'diagnoseMyCourse',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['knowledgeGap'] as _ixbx070h.KnowledgeGapEndpoint)
                      .diagnoseMyCourse(
                        session,
                        params['courseId'],
                      ),
        ),
        'refreshDiagnosis': _is.MethodConnector(
          name: 'refreshDiagnosis',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['knowledgeGap'] as _ixbx070h.KnowledgeGapEndpoint)
                      .refreshDiagnosis(
                        session,
                        params['courseId'],
                      ),
        ),
        'getMyKnowledgeGaps': _is.MethodConnector(
          name: 'getMyKnowledgeGaps',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['knowledgeGap'] as _ixbx070h.KnowledgeGapEndpoint)
                      .getMyKnowledgeGaps(
                        session,
                        params['courseId'],
                      ),
        ),
        'getMyConceptDiagnosis': _is.MethodConnector(
          name: 'getMyConceptDiagnosis',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'conceptId': _is.ParameterDescription(
              name: 'conceptId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['knowledgeGap'] as _ixbx070h.KnowledgeGapEndpoint)
                      .getMyConceptDiagnosis(
                        session,
                        params['courseId'],
                        params['conceptId'],
                      ),
        ),
        'getMyDiagnosisSummary': _is.MethodConnector(
          name: 'getMyDiagnosisSummary',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['knowledgeGap'] as _ixbx070h.KnowledgeGapEndpoint)
                      .getMyDiagnosisSummary(
                        session,
                        params['courseId'],
                      ),
        ),
        'getTeacherCourseGapSummary': _is.MethodConnector(
          name: 'getTeacherCourseGapSummary',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['knowledgeGap'] as _ixbx070h.KnowledgeGapEndpoint)
                      .getTeacherCourseGapSummary(
                        session,
                        params['courseId'],
                      ),
        ),
        'getTeacherStudentGaps': _is.MethodConnector(
          name: 'getTeacherStudentGaps',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'studentEnrollmentId': _is.ParameterDescription(
              name: 'studentEnrollmentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['knowledgeGap'] as _ixbx070h.KnowledgeGapEndpoint)
                      .getTeacherStudentGaps(
                        session,
                        params['courseId'],
                        params['studentEnrollmentId'],
                      ),
        ),
      },
    );
    connectors['document'] = _is.EndpointConnector(
      name: 'document',
      endpoint: endpoints['document']!,
      methodConnectors: {
        'requestUpload': _is.MethodConnector(
          name: 'requestUpload',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'subjectId': _is.ParameterDescription(
              name: 'subjectId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'byteSize': _is.ParameterDescription(
              name: 'byteSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sha256Hex': _is.ParameterDescription(
              name: 'sha256Hex',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['document'] as _i6slyhtr.DocumentEndpoint)
                  .requestUpload(
                    session,
                    courseId: params['courseId'],
                    subjectId: params['subjectId'],
                    fileName: params['fileName'],
                    byteSize: params['byteSize'],
                    sha256Hex: params['sha256Hex'],
                  ),
        ),
        'finalizeUpload': _is.MethodConnector(
          name: 'finalizeUpload',
          params: {
            'documentId': _is.ParameterDescription(
              name: 'documentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['document'] as _i6slyhtr.DocumentEndpoint)
                  .finalizeUpload(
                    session,
                    params['documentId'],
                  ),
        ),
        'getCourseDocuments': _is.MethodConnector(
          name: 'getCourseDocuments',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['document'] as _i6slyhtr.DocumentEndpoint)
                  .getCourseDocuments(
                    session,
                    params['courseId'],
                  ),
        ),
        'getDocumentStatus': _is.MethodConnector(
          name: 'getDocumentStatus',
          params: {
            'documentId': _is.ParameterDescription(
              name: 'documentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['document'] as _i6slyhtr.DocumentEndpoint)
                  .getDocumentStatus(
                    session,
                    params['documentId'],
                  ),
        ),
        'getDownloadUrl': _is.MethodConnector(
          name: 'getDownloadUrl',
          params: {
            'documentId': _is.ParameterDescription(
              name: 'documentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['document'] as _i6slyhtr.DocumentEndpoint)
                  .getDownloadUrl(
                    session,
                    params['documentId'],
                  ),
        ),
        'deleteDocument': _is.MethodConnector(
          name: 'deleteDocument',
          params: {
            'documentId': _is.ParameterDescription(
              name: 'documentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['document'] as _i6slyhtr.DocumentEndpoint)
                  .deleteDocument(
                    session,
                    params['documentId'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['studentProfile'] = _is.EndpointConnector(
      name: 'studentProfile',
      endpoint: endpoints['studentProfile']!,
      methodConnectors: {
        'getCurrentUser': _is.MethodConnector(
          name: 'getCurrentUser',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['studentProfile']
                          as _iw1kgtf8.StudentProfileEndpoint)
                      .getCurrentUser(session),
        ),
        'getMyProfile': _is.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['studentProfile']
                          as _iw1kgtf8.StudentProfileEndpoint)
                      .getMyProfile(session),
        ),
        'completeProfile': _is.MethodConnector(
          name: 'completeProfile',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_iyr0gffu.StudentProfileRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['studentProfile']
                          as _iw1kgtf8.StudentProfileEndpoint)
                      .completeProfile(
                        session,
                        params['request'],
                      ),
        ),
        'updateMyProfile': _is.MethodConnector(
          name: 'updateMyProfile',
          params: {
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_iyr0gffu.StudentProfileRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['studentProfile']
                          as _iw1kgtf8.StudentProfileEndpoint)
                      .updateMyProfile(
                        session,
                        params['request'],
                      ),
        ),
      },
    );
    connectors['reassessment'] = _is.EndpointConnector(
      name: 'reassessment',
      endpoint: endpoints['reassessment']!,
      methodConnectors: {
        'createMyReassessment': _is.MethodConnector(
          name: 'createMyReassessment',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['reassessment'] as _ie9tr2ur.ReassessmentEndpoint)
                      .createMyReassessment(
                        session,
                        params['courseId'],
                      ),
        ),
        'getMyReassessments': _is.MethodConnector(
          name: 'getMyReassessments',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['reassessment'] as _ie9tr2ur.ReassessmentEndpoint)
                      .getMyReassessments(
                        session,
                        params['courseId'],
                      ),
        ),
        'getMyReassessmentDetails': _is.MethodConnector(
          name: 'getMyReassessmentDetails',
          params: {
            'reassessmentId': _is.ParameterDescription(
              name: 'reassessmentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['reassessment'] as _ie9tr2ur.ReassessmentEndpoint)
                      .getMyReassessmentDetails(
                        session,
                        params['reassessmentId'],
                      ),
        ),
        'startReassessment': _is.MethodConnector(
          name: 'startReassessment',
          params: {
            'reassessmentId': _is.ParameterDescription(
              name: 'reassessmentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['reassessment'] as _ie9tr2ur.ReassessmentEndpoint)
                      .startReassessment(
                        session,
                        params['reassessmentId'],
                      ),
        ),
        'submitReassessment': _is.MethodConnector(
          name: 'submitReassessment',
          params: {
            'attemptId': _is.ParameterDescription(
              name: 'attemptId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['reassessment'] as _ie9tr2ur.ReassessmentEndpoint)
                      .submitReassessment(
                        session,
                        params['attemptId'],
                      ),
        ),
        'getMyImprovementSummary': _is.MethodConnector(
          name: 'getMyImprovementSummary',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['reassessment'] as _ie9tr2ur.ReassessmentEndpoint)
                      .getMyImprovementSummary(
                        session,
                        params['courseId'],
                      ),
        ),
        'getMyConceptImprovement': _is.MethodConnector(
          name: 'getMyConceptImprovement',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'conceptId': _is.ParameterDescription(
              name: 'conceptId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['reassessment'] as _ie9tr2ur.ReassessmentEndpoint)
                      .getMyConceptImprovement(
                        session,
                        params['courseId'],
                        params['conceptId'],
                      ),
        ),
        'getMyImprovementHistory': _is.MethodConnector(
          name: 'getMyImprovementHistory',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['reassessment'] as _ie9tr2ur.ReassessmentEndpoint)
                      .getMyImprovementHistory(
                        session,
                        params['courseId'],
                      ),
        ),
        'getMyImprovementTrends': _is.MethodConnector(
          name: 'getMyImprovementTrends',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['reassessment'] as _ie9tr2ur.ReassessmentEndpoint)
                      .getMyImprovementTrends(
                        session,
                        params['courseId'],
                      ),
        ),
      },
    );
    connectors['recoveryPlan'] = _is.EndpointConnector(
      name: 'recoveryPlan',
      endpoint: endpoints['recoveryPlan']!,
      methodConnectors: {
        'generateMyRecoveryPlan': _is.MethodConnector(
          name: 'generateMyRecoveryPlan',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recoveryPlan'] as _inw51600.RecoveryPlanEndpoint)
                      .generateMyRecoveryPlan(
                        session,
                        params['courseId'],
                      ),
        ),
        'getMyActiveRecoveryPlan': _is.MethodConnector(
          name: 'getMyActiveRecoveryPlan',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recoveryPlan'] as _inw51600.RecoveryPlanEndpoint)
                      .getMyActiveRecoveryPlan(
                        session,
                        params['courseId'],
                      ),
        ),
        'getMyRecoveryPlans': _is.MethodConnector(
          name: 'getMyRecoveryPlans',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recoveryPlan'] as _inw51600.RecoveryPlanEndpoint)
                      .getMyRecoveryPlans(
                        session,
                        params['courseId'],
                      ),
        ),
        'getRecoveryPlanDetails': _is.MethodConnector(
          name: 'getRecoveryPlanDetails',
          params: {
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recoveryPlan'] as _inw51600.RecoveryPlanEndpoint)
                      .getRecoveryPlanDetails(
                        session,
                        params['planId'],
                      ),
        ),
        'completeRecoveryActivity': _is.MethodConnector(
          name: 'completeRecoveryActivity',
          params: {
            'activityId': _is.ParameterDescription(
              name: 'activityId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recoveryPlan'] as _inw51600.RecoveryPlanEndpoint)
                      .completeRecoveryActivity(
                        session,
                        params['activityId'],
                      ),
        ),
        'getRecoveryProgress': _is.MethodConnector(
          name: 'getRecoveryProgress',
          params: {
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recoveryPlan'] as _inw51600.RecoveryPlanEndpoint)
                      .getRecoveryProgress(
                        session,
                        params['planId'],
                      ),
        ),
        'cancelRecoveryPlan': _is.MethodConnector(
          name: 'cancelRecoveryPlan',
          params: {
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recoveryPlan'] as _inw51600.RecoveryPlanEndpoint)
                      .cancelRecoveryPlan(
                        session,
                        params['planId'],
                      ),
        ),
        'getMyStudyBudget': _is.MethodConnector(
          name: 'getMyStudyBudget',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recoveryPlan'] as _inw51600.RecoveryPlanEndpoint)
                      .getMyStudyBudget(session),
        ),
        'updateMyStudyBudget': _is.MethodConnector(
          name: 'updateMyStudyBudget',
          params: {
            'dailyStudyBudgetMinutes': _is.ParameterDescription(
              name: 'dailyStudyBudgetMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recoveryPlan'] as _inw51600.RecoveryPlanEndpoint)
                      .updateMyStudyBudget(
                        session,
                        params['dailyStudyBudgetMinutes'],
                      ),
        ),
        'updateRecoveryActivityStatus': _is.MethodConnector(
          name: 'updateRecoveryActivityStatus',
          params: {
            'activityId': _is.ParameterDescription(
              name: 'activityId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_iwxjc5eu.UpdateRecoveryTaskRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recoveryPlan'] as _inw51600.RecoveryPlanEndpoint)
                      .updateRecoveryActivityStatus(
                        session,
                        params['activityId'],
                        params['request'],
                      ),
        ),
        'getTeacherRecoverySummary': _is.MethodConnector(
          name: 'getTeacherRecoverySummary',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['recoveryPlan'] as _inw51600.RecoveryPlanEndpoint)
                      .getTeacherRecoverySummary(
                        session,
                        params['courseId'],
                      ),
        ),
      },
    );
    connectors['teacherRecovery'] = _is.EndpointConnector(
      name: 'teacherRecovery',
      endpoint: endpoints['teacherRecovery']!,
      methodConnectors: {
        'getCourseRecoverySummary': _is.MethodConnector(
          name: 'getCourseRecoverySummary',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teacherRecovery']
                          as _izwmj8n6.TeacherRecoveryEndpoint)
                      .getCourseRecoverySummary(
                        session,
                        params['courseId'],
                      ),
        ),
        'getCohortRecoveryPlans': _is.MethodConnector(
          name: 'getCohortRecoveryPlans',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'page': _is.ParameterDescription(
              name: 'page',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_ielpr4lx.RecoveryPlanStatus?>(),
              nullable: true,
            ),
            'hasPinnedOrAssigned': _is.ParameterDescription(
              name: 'hasPinnedOrAssigned',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teacherRecovery']
                          as _izwmj8n6.TeacherRecoveryEndpoint)
                      .getCohortRecoveryPlans(
                        session,
                        params['courseId'],
                        page: params['page'],
                        pageSize: params['pageSize'],
                        status: params['status'],
                        hasPinnedOrAssigned: params['hasPinnedOrAssigned'],
                      ),
        ),
        'getStudentRecoveryPlan': _is.MethodConnector(
          name: 'getStudentRecoveryPlan',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'studentEnrollmentId': _is.ParameterDescription(
              name: 'studentEnrollmentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teacherRecovery']
                          as _izwmj8n6.TeacherRecoveryEndpoint)
                      .getStudentRecoveryPlan(
                        session,
                        params['courseId'],
                        params['studentEnrollmentId'],
                        planId: params['planId'],
                      ),
        ),
        'assignIntervention': _is.MethodConnector(
          name: 'assignIntervention',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'studentEnrollmentId': _is.ParameterDescription(
              name: 'studentEnrollmentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_iibjgjh0.AssignInterventionRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teacherRecovery']
                          as _izwmj8n6.TeacherRecoveryEndpoint)
                      .assignIntervention(
                        session,
                        params['courseId'],
                        params['studentEnrollmentId'],
                        params['request'],
                      ),
        ),
        'updateActivityOverride': _is.MethodConnector(
          name: 'updateActivityOverride',
          params: {
            'activityId': _is.ParameterDescription(
              name: 'activityId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_izxbu82v.TeacherActivityOverrideRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teacherRecovery']
                          as _izwmj8n6.TeacherRecoveryEndpoint)
                      .updateActivityOverride(
                        session,
                        params['activityId'],
                        params['request'],
                      ),
        ),
        'updatePlanNote': _is.MethodConnector(
          name: 'updatePlanNote',
          params: {
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'request': _is.ParameterDescription(
              name: 'request',
              type: _is.getType<_i2p0pr9j.TeacherPlanNoteRequest>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teacherRecovery']
                          as _izwmj8n6.TeacherRecoveryEndpoint)
                      .updatePlanNote(
                        session,
                        params['planId'],
                        params['request'],
                      ),
        ),
      },
    );
    connectors['teacherDashboard'] = _is.EndpointConnector(
      name: 'teacherDashboard',
      endpoint: endpoints['teacherDashboard']!,
      methodConnectors: {
        'getDashboardSummary': _is.MethodConnector(
          name: 'getDashboardSummary',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teacherDashboard']
                          as _i0w47ak3.TeacherDashboardEndpoint)
                      .getDashboardSummary(session),
        ),
        'getMyCoursesOverview': _is.MethodConnector(
          name: 'getMyCoursesOverview',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teacherDashboard']
                          as _i0w47ak3.TeacherDashboardEndpoint)
                      .getMyCoursesOverview(session),
        ),
        'getCourseAnalytics': _is.MethodConnector(
          name: 'getCourseAnalytics',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teacherDashboard']
                          as _i0w47ak3.TeacherDashboardEndpoint)
                      .getCourseAnalytics(
                        session,
                        params['courseId'],
                      ),
        ),
        'getCourseConceptAnalytics': _is.MethodConnector(
          name: 'getCourseConceptAnalytics',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teacherDashboard']
                          as _i0w47ak3.TeacherDashboardEndpoint)
                      .getCourseConceptAnalytics(
                        session,
                        params['courseId'],
                      ),
        ),
        'getCourseStudentProgress': _is.MethodConnector(
          name: 'getCourseStudentProgress',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'page': _is.ParameterDescription(
              name: 'page',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pageSize': _is.ParameterDescription(
              name: 'pageSize',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teacherDashboard']
                          as _i0w47ak3.TeacherDashboardEndpoint)
                      .getCourseStudentProgress(
                        session,
                        params['courseId'],
                        page: params['page'],
                        pageSize: params['pageSize'],
                      ),
        ),
        'getStudentCourseProgress': _is.MethodConnector(
          name: 'getStudentCourseProgress',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'studentEnrollmentId': _is.ParameterDescription(
              name: 'studentEnrollmentId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teacherDashboard']
                          as _i0w47ak3.TeacherDashboardEndpoint)
                      .getStudentCourseProgress(
                        session,
                        params['courseId'],
                        params['studentEnrollmentId'],
                      ),
        ),
        'getCourseImprovementAnalytics': _is.MethodConnector(
          name: 'getCourseImprovementAnalytics',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teacherDashboard']
                          as _i0w47ak3.TeacherDashboardEndpoint)
                      .getCourseImprovementAnalytics(
                        session,
                        params['courseId'],
                      ),
        ),
        'getCourseRecoveryAnalytics': _is.MethodConnector(
          name: 'getCourseRecoveryAnalytics',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teacherDashboard']
                          as _i0w47ak3.TeacherDashboardEndpoint)
                      .getCourseRecoveryAnalytics(
                        session,
                        params['courseId'],
                      ),
        ),
        'getCourseAssessmentAnalytics': _is.MethodConnector(
          name: 'getCourseAssessmentAnalytics',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teacherDashboard']
                          as _i0w47ak3.TeacherDashboardEndpoint)
                      .getCourseAssessmentAnalytics(
                        session,
                        params['courseId'],
                      ),
        ),
        'getRecentCourseActivities': _is.MethodConnector(
          name: 'getRecentCourseActivities',
          params: {
            'courseId': _is.ParameterDescription(
              name: 'courseId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['teacherDashboard']
                          as _i0w47ak3.TeacherDashboardEndpoint)
                      .getRecentCourseActivities(
                        session,
                        params['courseId'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
      },
    );
  }

  @override
  _is.FutureCallDispatch? get futureCalls {
    return _i0lvfn1e.FutureCalls();
  }
}
