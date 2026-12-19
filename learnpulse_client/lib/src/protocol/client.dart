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
import 'package:http/http.dart' as _i85jenna;
import 'package:learnpulse_client/src/protocol/assessments/models/assessment_generation_config.dart'
    as _i0uy7a67;
import 'package:learnpulse_client/src/protocol/assessments/models/assessment_summary_dto.dart'
    as _ilv8743q;
import 'package:learnpulse_client/src/protocol/assessments/models/attempt_result_dto.dart'
    as _i40zw82a;
import 'package:learnpulse_client/src/protocol/assessments/models/attempt_session_dto.dart'
    as _ib398jk9;
import 'package:learnpulse_client/src/protocol/assessments/models/attempt_summary_dto.dart'
    as _ip3dlqeg;
import 'package:learnpulse_client/src/protocol/assessments/models/save_answer_request.dart'
    as _i8o9otfn;
import 'package:learnpulse_client/src/protocol/assessments/models/saved_answer_dto.dart'
    as _iy31s7d7;
import 'package:learnpulse_client/src/protocol/assessments/models/student_assessment_dto.dart'
    as _i1vmb9cj;
import 'package:learnpulse_client/src/protocol/assessments/models/teacher_assessment_detail_dto.dart'
    as _i2cmk9av;
import 'package:learnpulse_client/src/protocol/auth/models/teacher_invite_acceptance_dto.dart'
    as _i7zpfesx;
import 'package:learnpulse_client/src/protocol/concepts/models/ai_job_dto.dart'
    as _i9ija4im;
import 'package:learnpulse_client/src/protocol/concepts/models/concept_dto.dart'
    as _ild7lzom;
import 'package:learnpulse_client/src/protocol/concepts/models/concept_graph_dto.dart'
    as _ihj299y1;
import 'package:learnpulse_client/src/protocol/concepts/models/concept_prerequisite_edge_dto.dart'
    as _iqg0mtfu;
import 'package:learnpulse_client/src/protocol/concepts/models/concept_review_request.dart'
    as _iw6ewp46;
import 'package:learnpulse_client/src/protocol/concepts/models/concept_status.dart'
    as _i9jmiug9;
import 'package:learnpulse_client/src/protocol/courses/models/course_catalog_item_dto.dart'
    as _iv4wonca;
import 'package:learnpulse_client/src/protocol/courses/models/course_detail_dto.dart'
    as _ixvdht0j;
import 'package:learnpulse_client/src/protocol/courses/models/course_request.dart'
    as _ixw19bdv;
import 'package:learnpulse_client/src/protocol/courses/models/enrolled_course_summary_dto.dart'
    as _irjwvtlp;
import 'package:learnpulse_client/src/protocol/courses/models/enrollment_dto.dart'
    as _iqm6izxj;
import 'package:learnpulse_client/src/protocol/courses/models/subject_dto.dart'
    as _izzve7ho;
import 'package:learnpulse_client/src/protocol/courses/models/subject_request.dart'
    as _i13p1kni;
import 'package:learnpulse_client/src/protocol/courses/models/teacher_course_summary_dto.dart'
    as _ie0bqgrr;
import 'package:learnpulse_client/src/protocol/dashboard/models/learning_overview_metrics_dto.dart'
    as _ij4pb7yn;
import 'package:learnpulse_client/src/protocol/dashboard/models/paginated_activities_dto.dart'
    as _iydmcv7i;
import 'package:learnpulse_client/src/protocol/dashboard/models/progress_trend_point_dto.dart'
    as _ir498t68;
import 'package:learnpulse_client/src/protocol/dashboard/models/student_dashboard_dto.dart'
    as _ii7zu008;
import 'package:learnpulse_client/src/protocol/dashboard/models/upcoming_assessment_dto.dart'
    as _i2rr3amn;
import 'package:learnpulse_client/src/protocol/dashboard/models/weak_concept_item_dto.dart'
    as _i37a9m1o;
import 'package:learnpulse_client/src/protocol/diagnosis/models/diagnosis_summary_dto.dart'
    as _i2islohk;
import 'package:learnpulse_client/src/protocol/diagnosis/models/knowledge_gap_dto.dart'
    as _ibcym8v7;
import 'package:learnpulse_client/src/protocol/diagnosis/models/teacher_course_gap_summary_dto.dart'
    as _i14t8exb;
import 'package:learnpulse_client/src/protocol/documents/models/course_document_dto.dart'
    as _i19fi97t;
import 'package:learnpulse_client/src/protocol/documents/models/document_download_url_dto.dart'
    as _ifqnnzku;
import 'package:learnpulse_client/src/protocol/documents/models/document_status_dto.dart'
    as _ineoukkm;
import 'package:learnpulse_client/src/protocol/documents/models/document_upload_ticket_dto.dart'
    as _izpyfc1v;
import 'package:learnpulse_client/src/protocol/greetings/greeting.dart'
    as _ilb86evw;
import 'package:learnpulse_client/src/protocol/profile/models/current_user_state.dart'
    as _iovsnyni;
import 'package:learnpulse_client/src/protocol/profile/models/student_profile_dto.dart'
    as _isp1nj2x;
import 'package:learnpulse_client/src/protocol/profile/models/student_profile_request.dart'
    as _i5hjput8;
import 'package:learnpulse_client/src/protocol/reassessment/models/concept_improvement_dto.dart'
    as _i18ewfnh;
import 'package:learnpulse_client/src/protocol/reassessment/models/course_improvement_summary_dto.dart'
    as _ihffl25g;
import 'package:learnpulse_client/src/protocol/reassessment/models/improvement_trend_dto.dart'
    as _i0do5liu;
import 'package:learnpulse_client/src/protocol/reassessment/models/reassessment_detail_dto.dart'
    as _i8t7luid;
import 'package:learnpulse_client/src/protocol/reassessment/models/reassessment_summary_dto.dart'
    as _iemqt1zu;
import 'package:learnpulse_client/src/protocol/reassessment/models/student_improvement_history_dto.dart'
    as _i1jyuwrj;
import 'package:learnpulse_client/src/protocol/recovery/models/assign_intervention_request.dart'
    as _iuptou2e;
import 'package:learnpulse_client/src/protocol/recovery/models/paginated_teacher_recovery_plans_dto.dart'
    as _ieqzb3xq;
import 'package:learnpulse_client/src/protocol/recovery/models/recovery_activity_dto.dart'
    as _id7jxifv;
import 'package:learnpulse_client/src/protocol/recovery/models/recovery_plan_detail_dto.dart'
    as _ixecy03f;
import 'package:learnpulse_client/src/protocol/recovery/models/recovery_plan_status.dart'
    as _il75ppcp;
import 'package:learnpulse_client/src/protocol/recovery/models/recovery_plan_summary_dto.dart'
    as _ibd1guh8;
import 'package:learnpulse_client/src/protocol/recovery/models/recovery_progress_dto.dart'
    as _iud43m87;
import 'package:learnpulse_client/src/protocol/recovery/models/student_study_budget_dto.dart'
    as _ijtfudxi;
import 'package:learnpulse_client/src/protocol/recovery/models/teacher_activity_override_request.dart'
    as _iwjjfl50;
import 'package:learnpulse_client/src/protocol/recovery/models/teacher_plan_note_request.dart'
    as _im32k4vv;
import 'package:learnpulse_client/src/protocol/recovery/models/teacher_recovery_summary_dto.dart'
    as _i6yore5f;
import 'package:learnpulse_client/src/protocol/recovery/models/update_recovery_task_request.dart'
    as _i4cd3pyj;
import 'package:learnpulse_client/src/protocol/teacher_analytics/models/paginated_teacher_students_dto.dart'
    as _i1r43lw9;
import 'package:learnpulse_client/src/protocol/teacher_analytics/models/teacher_assessment_analytics_dto.dart'
    as _ihbmja9d;
import 'package:learnpulse_client/src/protocol/teacher_analytics/models/teacher_concept_analytics_dto.dart'
    as _i2mu6hjj;
import 'package:learnpulse_client/src/protocol/teacher_analytics/models/teacher_course_analytics_dto.dart'
    as _izbq929v;
import 'package:learnpulse_client/src/protocol/teacher_analytics/models/teacher_dashboard_dto.dart'
    as _i3iya2fe;
import 'package:learnpulse_client/src/protocol/teacher_analytics/models/teacher_improvement_analytics_dto.dart'
    as _is8bypng;
import 'package:learnpulse_client/src/protocol/teacher_analytics/models/teacher_student_detail_dto.dart'
    as _iqveuk91;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Authenticated endpoint for diagnostic/practice assessments, student attempts,
/// safe answer saving, submission, and post-submission results.
/// {@category Endpoint}
class EndpointAssessment extends _isc.EndpointRef {
  EndpointAssessment(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'assessment';

  _ida.Future<_i2cmk9av.TeacherAssessmentDetailDto> createDiagnosticAssessment(
    String courseId,
    _i0uy7a67.AssessmentGenerationConfig config,
  ) => caller.callServerEndpoint<_i2cmk9av.TeacherAssessmentDetailDto>(
    'assessment',
    'createDiagnosticAssessment',
    {
      'courseId': courseId,
      'config': config,
    },
  );

  _ida.Future<_i2cmk9av.TeacherAssessmentDetailDto> createPracticeAssessment(
    String courseId,
    _i0uy7a67.AssessmentGenerationConfig config,
  ) => caller.callServerEndpoint<_i2cmk9av.TeacherAssessmentDetailDto>(
    'assessment',
    'createPracticeAssessment',
    {
      'courseId': courseId,
      'config': config,
    },
  );

  _ida.Future<_i2cmk9av.TeacherAssessmentDetailDto> getTeacherAssessmentDetail(
    String assessmentId,
  ) => caller.callServerEndpoint<_i2cmk9av.TeacherAssessmentDetailDto>(
    'assessment',
    'getTeacherAssessmentDetail',
    {'assessmentId': assessmentId},
  );

  _ida.Future<_ilv8743q.AssessmentSummaryDto> publishAssessment(
    String assessmentId,
  ) => caller.callServerEndpoint<_ilv8743q.AssessmentSummaryDto>(
    'assessment',
    'publishAssessment',
    {'assessmentId': assessmentId},
  );

  _ida.Future<_ilv8743q.AssessmentSummaryDto> archiveAssessment(
    String assessmentId,
  ) => caller.callServerEndpoint<_ilv8743q.AssessmentSummaryDto>(
    'assessment',
    'archiveAssessment',
    {'assessmentId': assessmentId},
  );

  _ida.Future<List<_ilv8743q.AssessmentSummaryDto>> getCourseAssessments(
    String courseId,
  ) => caller.callServerEndpoint<List<_ilv8743q.AssessmentSummaryDto>>(
    'assessment',
    'getCourseAssessments',
    {'courseId': courseId},
  );

  _ida.Future<_i1vmb9cj.StudentAssessmentDto> getAssessment(
    String assessmentId,
  ) => caller.callServerEndpoint<_i1vmb9cj.StudentAssessmentDto>(
    'assessment',
    'getAssessment',
    {'assessmentId': assessmentId},
  );

  _ida.Future<_ib398jk9.AttemptSessionDto> startAttempt(String assessmentId) =>
      caller.callServerEndpoint<_ib398jk9.AttemptSessionDto>(
        'assessment',
        'startAttempt',
        {'assessmentId': assessmentId},
      );

  _ida.Future<_iy31s7d7.SavedAnswerDto> saveAnswer(
    String attemptId,
    String questionId,
    _i8o9otfn.SaveAnswerRequest answer,
  ) => caller.callServerEndpoint<_iy31s7d7.SavedAnswerDto>(
    'assessment',
    'saveAnswer',
    {
      'attemptId': attemptId,
      'questionId': questionId,
      'answer': answer,
    },
  );

  _ida.Future<_i40zw82a.AttemptResultDto> submitAssessment(String attemptId) =>
      caller.callServerEndpoint<_i40zw82a.AttemptResultDto>(
        'assessment',
        'submitAssessment',
        {'attemptId': attemptId},
      );

  _ida.Future<List<_ip3dlqeg.AttemptSummaryDto>> getMyAttempts(
    String courseId,
  ) => caller.callServerEndpoint<List<_ip3dlqeg.AttemptSummaryDto>>(
    'assessment',
    'getMyAttempts',
    {'courseId': courseId},
  );

  _ida.Future<_i40zw82a.AttemptResultDto> getAttemptResult(String attemptId) =>
      caller.callServerEndpoint<_i40zw82a.AttemptResultDto>(
        'assessment',
        'getAttemptResult',
        {'attemptId': attemptId},
      );
}

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Authenticated endpoint allowing an OTP-verified user to redeem a single-use,
/// email-bound teacher invitation issued by an authorized administrator or
/// trusted server provisioning process.
///
/// Security notes:
/// - Does NOT expose invitation issuance, revocation, listing, or any arbitrary
///   role-assignment operation.
/// - Does NOT expose the reserved `admin` role.
/// - Caller identity is strictly derived from `session.authenticated.authUserId`.
/// {@category Endpoint}
class EndpointTeacherInvite extends _isc.EndpointRef {
  EndpointTeacherInvite(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'teacherInvite';

  /// Consumes a valid teacher invitation [token] bound to the caller's verified
  /// email address and assigns [AppRole.teacher] via [RoleService.assignRole].
  _ida.Future<_i7zpfesx.TeacherInviteAcceptanceDto> acceptInvite(
    String token,
  ) => caller.callServerEndpoint<_i7zpfesx.TeacherInviteAcceptanceDto>(
    'teacherInvite',
    'acceptInvite',
    {'token': token},
  );
}

/// Authenticated endpoint for AI concept extraction, teacher concept review,
/// and prerequisite DAG management.
/// {@category Endpoint}
class EndpointConcept extends _isc.EndpointRef {
  EndpointConcept(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'concept';

  _ida.Future<_i9ija4im.AiJobDto> triggerExtraction(String documentId) =>
      caller.callServerEndpoint<_i9ija4im.AiJobDto>(
        'concept',
        'triggerExtraction',
        {'documentId': documentId},
      );

  _ida.Future<List<_ild7lzom.ConceptDto>> getCourseConcepts(
    String courseId, {
    required bool includeDrafts,
  }) => caller.callServerEndpoint<List<_ild7lzom.ConceptDto>>(
    'concept',
    'getCourseConcepts',
    {
      'courseId': courseId,
      'includeDrafts': includeDrafts,
    },
  );

  _ida.Future<_ihj299y1.ConceptGraphDto> getConceptGraph(String courseId) =>
      caller.callServerEndpoint<_ihj299y1.ConceptGraphDto>(
        'concept',
        'getConceptGraph',
        {'courseId': courseId},
      );

  _ida.Future<_ild7lzom.ConceptDto> reviewConcept(
    String conceptId,
    _i9jmiug9.ConceptStatus status, {
    _iw6ewp46.ConceptReviewRequest? edits,
  }) => caller.callServerEndpoint<_ild7lzom.ConceptDto>(
    'concept',
    'reviewConcept',
    {
      'conceptId': conceptId,
      'status': status,
      'edits': edits,
    },
  );

  _ida.Future<_iqg0mtfu.ConceptPrerequisiteEdgeDto> addPrerequisite(
    String conceptId,
    String prerequisiteConceptId, {
    String? rationale,
  }) => caller.callServerEndpoint<_iqg0mtfu.ConceptPrerequisiteEdgeDto>(
    'concept',
    'addPrerequisite',
    {
      'conceptId': conceptId,
      'prerequisiteConceptId': prerequisiteConceptId,
      'rationale': rationale,
    },
  );

  _ida.Future<void> removePrerequisite(String edgeId) =>
      caller.callServerEndpoint<void>(
        'concept',
        'removePrerequisite',
        {'edgeId': edgeId},
      );
}

/// Authenticated endpoint for teacher course/subject management and student
/// course discovery/viewing.
/// {@category Endpoint}
class EndpointCourse extends _isc.EndpointRef {
  EndpointCourse(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'course';

  _ida.Future<_ie0bqgrr.TeacherCourseSummaryDto> createCourse(
    _ixw19bdv.CourseRequest request,
  ) => caller.callServerEndpoint<_ie0bqgrr.TeacherCourseSummaryDto>(
    'course',
    'createCourse',
    {'request': request},
  );

  _ida.Future<_ie0bqgrr.TeacherCourseSummaryDto> updateCourse(
    String courseId,
    _ixw19bdv.CourseRequest request,
  ) => caller.callServerEndpoint<_ie0bqgrr.TeacherCourseSummaryDto>(
    'course',
    'updateCourse',
    {
      'courseId': courseId,
      'request': request,
    },
  );

  _ida.Future<_ie0bqgrr.TeacherCourseSummaryDto> publishCourse(
    String courseId,
    bool isPublished,
  ) => caller.callServerEndpoint<_ie0bqgrr.TeacherCourseSummaryDto>(
    'course',
    'publishCourse',
    {
      'courseId': courseId,
      'isPublished': isPublished,
    },
  );

  _ida.Future<_izzve7ho.SubjectDto> createSubject(
    String courseId,
    _i13p1kni.SubjectRequest request,
  ) => caller.callServerEndpoint<_izzve7ho.SubjectDto>(
    'course',
    'createSubject',
    {
      'courseId': courseId,
      'request': request,
    },
  );

  _ida.Future<_izzve7ho.SubjectDto> updateSubject(
    String subjectId,
    _i13p1kni.SubjectRequest request,
  ) => caller.callServerEndpoint<_izzve7ho.SubjectDto>(
    'course',
    'updateSubject',
    {
      'subjectId': subjectId,
      'request': request,
    },
  );

  _ida.Future<List<_iv4wonca.CourseCatalogItemDto>> listAvailableCourses() =>
      caller.callServerEndpoint<List<_iv4wonca.CourseCatalogItemDto>>(
        'course',
        'listAvailableCourses',
        {},
      );

  _ida.Future<List<_irjwvtlp.EnrolledCourseSummaryDto>> getMyCourses() =>
      caller.callServerEndpoint<List<_irjwvtlp.EnrolledCourseSummaryDto>>(
        'course',
        'getMyCourses',
        {},
      );

  _ida.Future<List<_ie0bqgrr.TeacherCourseSummaryDto>> getTeacherCourses() =>
      caller.callServerEndpoint<List<_ie0bqgrr.TeacherCourseSummaryDto>>(
        'course',
        'getTeacherCourses',
        {},
      );

  _ida.Future<_ixvdht0j.CourseDetailDto> getCourseDetails(String courseId) =>
      caller.callServerEndpoint<_ixvdht0j.CourseDetailDto>(
        'course',
        'getCourseDetails',
        {'courseId': courseId},
      );

  _ida.Future<List<_izzve7ho.SubjectDto>> getCourseSubjects(String courseId) =>
      caller.callServerEndpoint<List<_izzve7ho.SubjectDto>>(
        'course',
        'getCourseSubjects',
        {'courseId': courseId},
      );
}

/// Authenticated endpoint for student self-enrollment in published courses.
/// {@category Endpoint}
class EndpointEnrollment extends _isc.EndpointRef {
  EndpointEnrollment(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'enrollment';

  _ida.Future<_iqm6izxj.EnrollmentDto> enrollInCourse(String courseId) =>
      caller.callServerEndpoint<_iqm6izxj.EnrollmentDto>(
        'enrollment',
        'enrollInCourse',
        {'courseId': courseId},
      );

  _ida.Future<_iqm6izxj.EnrollmentDto> withdrawFromCourse(String courseId) =>
      caller.callServerEndpoint<_iqm6izxj.EnrollmentDto>(
        'enrollment',
        'withdrawFromCourse',
        {'courseId': courseId},
      );

  _ida.Future<List<_iqm6izxj.EnrollmentDto>> getMyEnrollments() =>
      caller.callServerEndpoint<List<_iqm6izxj.EnrollmentDto>>(
        'enrollment',
        'getMyEnrollments',
        {},
      );
}

/// Authenticated endpoint exposing server-computed learning progress metrics
/// aligned with `student_dashboard_contracts.md`.
/// {@category Endpoint}
class EndpointLearningProgress extends _isc.EndpointRef {
  EndpointLearningProgress(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'learningProgress';

  _ida.Future<_ij4pb7yn.LearningOverviewMetricsDto> getMyMastery() =>
      caller.callServerEndpoint<_ij4pb7yn.LearningOverviewMetricsDto>(
        'learningProgress',
        'getMyMastery',
        {},
      );

  _ida.Future<List<_ir498t68.ProgressTrendPointDto>> getProgressTrends() =>
      caller.callServerEndpoint<List<_ir498t68.ProgressTrendPointDto>>(
        'learningProgress',
        'getProgressTrends',
        {},
      );

  _ida.Future<List<_i37a9m1o.WeakConceptItemDto>> getWeakConcepts() =>
      caller.callServerEndpoint<List<_i37a9m1o.WeakConceptItemDto>>(
        'learningProgress',
        'getWeakConcepts',
        {},
      );
}

/// Authenticated endpoint powering the Flutter Student Dashboard.
///
/// Always derives student identity from `session.authenticated.authUserId`.
/// {@category Endpoint}
class EndpointStudentDashboard extends _isc.EndpointRef {
  EndpointStudentDashboard(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'studentDashboard';

  _ida.Future<_ii7zu008.StudentDashboardDto> getDashboard() =>
      caller.callServerEndpoint<_ii7zu008.StudentDashboardDto>(
        'studentDashboard',
        'getDashboard',
        {},
      );

  _ida.Future<_iydmcv7i.PaginatedActivitiesDto> getRecentActivities({
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<_iydmcv7i.PaginatedActivitiesDto>(
    'studentDashboard',
    'getRecentActivities',
    {
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<List<_i2rr3amn.UpcomingAssessmentDto>> getUpcomingAssessments() =>
      caller.callServerEndpoint<List<_i2rr3amn.UpcomingAssessmentDto>>(
        'studentDashboard',
        'getUpcomingAssessments',
        {},
      );

  _ida.Future<_ij4pb7yn.LearningOverviewMetricsDto> getLearningSummary() =>
      caller.callServerEndpoint<_ij4pb7yn.LearningOverviewMetricsDto>(
        'studentDashboard',
        'getLearningSummary',
        {},
      );
}

/// Authenticated endpoint for deterministic knowledge gap diagnosis.
///
/// Students always derive identity from `session.authenticated.authUserId`.
/// Teachers access only courses they own and reference students strictly by
/// opaque `studentEnrollmentId` (never exposing raw `authUserId`).
/// {@category Endpoint}
class EndpointKnowledgeGap extends _isc.EndpointRef {
  EndpointKnowledgeGap(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'knowledgeGap';

  _ida.Future<_i2islohk.DiagnosisSummaryDto> diagnoseMyCourse(
    String courseId,
  ) => caller.callServerEndpoint<_i2islohk.DiagnosisSummaryDto>(
    'knowledgeGap',
    'diagnoseMyCourse',
    {'courseId': courseId},
  );

  _ida.Future<_i2islohk.DiagnosisSummaryDto> refreshDiagnosis(
    String courseId,
  ) => caller.callServerEndpoint<_i2islohk.DiagnosisSummaryDto>(
    'knowledgeGap',
    'refreshDiagnosis',
    {'courseId': courseId},
  );

  _ida.Future<List<_ibcym8v7.KnowledgeGapDto>> getMyKnowledgeGaps(
    String courseId,
  ) => caller.callServerEndpoint<List<_ibcym8v7.KnowledgeGapDto>>(
    'knowledgeGap',
    'getMyKnowledgeGaps',
    {'courseId': courseId},
  );

  _ida.Future<_ibcym8v7.KnowledgeGapDto> getMyConceptDiagnosis(
    String courseId,
    String conceptId,
  ) => caller.callServerEndpoint<_ibcym8v7.KnowledgeGapDto>(
    'knowledgeGap',
    'getMyConceptDiagnosis',
    {
      'courseId': courseId,
      'conceptId': conceptId,
    },
  );

  _ida.Future<_i2islohk.DiagnosisSummaryDto> getMyDiagnosisSummary(
    String courseId,
  ) => caller.callServerEndpoint<_i2islohk.DiagnosisSummaryDto>(
    'knowledgeGap',
    'getMyDiagnosisSummary',
    {'courseId': courseId},
  );

  _ida.Future<_i14t8exb.TeacherCourseGapSummaryDto> getTeacherCourseGapSummary(
    String courseId,
  ) => caller.callServerEndpoint<_i14t8exb.TeacherCourseGapSummaryDto>(
    'knowledgeGap',
    'getTeacherCourseGapSummary',
    {'courseId': courseId},
  );

  _ida.Future<List<_ibcym8v7.KnowledgeGapDto>> getTeacherStudentGaps(
    String courseId,
    String studentEnrollmentId,
  ) => caller.callServerEndpoint<List<_ibcym8v7.KnowledgeGapDto>>(
    'knowledgeGap',
    'getTeacherStudentGaps',
    {
      'courseId': courseId,
      'studentEnrollmentId': studentEnrollmentId,
    },
  );
}

/// Authenticated endpoint for secure course PDF uploads, status tracking,
/// private temporary downloads, and deletion.
/// {@category Endpoint}
class EndpointDocument extends _isc.EndpointRef {
  EndpointDocument(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'document';

  _ida.Future<_izpyfc1v.DocumentUploadTicketDto> requestUpload({
    required String courseId,
    String? subjectId,
    required String fileName,
    required int byteSize,
    required String sha256Hex,
  }) => caller.callServerEndpoint<_izpyfc1v.DocumentUploadTicketDto>(
    'document',
    'requestUpload',
    {
      'courseId': courseId,
      'subjectId': subjectId,
      'fileName': fileName,
      'byteSize': byteSize,
      'sha256Hex': sha256Hex,
    },
  );

  _ida.Future<_ineoukkm.DocumentStatusDto> finalizeUpload(String documentId) =>
      caller.callServerEndpoint<_ineoukkm.DocumentStatusDto>(
        'document',
        'finalizeUpload',
        {'documentId': documentId},
      );

  _ida.Future<List<_i19fi97t.CourseDocumentDto>> getCourseDocuments(
    String courseId,
  ) => caller.callServerEndpoint<List<_i19fi97t.CourseDocumentDto>>(
    'document',
    'getCourseDocuments',
    {'courseId': courseId},
  );

  _ida.Future<_ineoukkm.DocumentStatusDto> getDocumentStatus(
    String documentId,
  ) => caller.callServerEndpoint<_ineoukkm.DocumentStatusDto>(
    'document',
    'getDocumentStatus',
    {'documentId': documentId},
  );

  _ida.Future<_ifqnnzku.DocumentDownloadUrlDto> getDownloadUrl(
    String documentId,
  ) => caller.callServerEndpoint<_ifqnnzku.DocumentDownloadUrlDto>(
    'document',
    'getDownloadUrl',
    {'documentId': documentId},
  );

  _ida.Future<void> deleteDocument(String documentId) =>
      caller.callServerEndpoint<void>(
        'document',
        'deleteDocument',
        {'documentId': documentId},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ilb86evw.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ilb86evw.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Authenticated endpoint for the current user's role/onboarding state and
/// self-service student profile management.
///
/// Ownership is always derived from `session.authenticated.authUserId`. No
/// method accepts a target user ID or role field.
/// {@category Endpoint}
class EndpointStudentProfile extends _isc.EndpointRef {
  EndpointStudentProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'studentProfile';

  /// Returns the authenticated caller's server-controlled role, onboarding
  /// status, and student profile (if created).
  ///
  /// Does not expose `authUserId`.
  _ida.Future<_iovsnyni.CurrentUserState> getCurrentUser() =>
      caller.callServerEndpoint<_iovsnyni.CurrentUserState>(
        'studentProfile',
        'getCurrentUser',
        {},
      );

  /// Returns the authenticated student's own profile.
  _ida.Future<_isp1nj2x.StudentProfileDto> getMyProfile() =>
      caller.callServerEndpoint<_isp1nj2x.StudentProfileDto>(
        'studentProfile',
        'getMyProfile',
        {},
      );

  /// Creates the authenticated student's profile during onboarding.
  ///
  /// Restricted to users with [AppRole.student]. Fails with
  /// [ProfileErrorReason.alreadyExists] if a profile already exists.
  _ida.Future<_isp1nj2x.StudentProfileDto> completeProfile(
    _i5hjput8.StudentProfileRequest request,
  ) => caller.callServerEndpoint<_isp1nj2x.StudentProfileDto>(
    'studentProfile',
    'completeProfile',
    {'request': request},
  );

  /// Updates only the permitted academic fields on the authenticated student's
  /// own profile.
  ///
  /// Restricted to users with [AppRole.student]. Never alters `authUserId`,
  /// `createdAt`, `app_user.role`, or authentication scopes.
  _ida.Future<_isp1nj2x.StudentProfileDto> updateMyProfile(
    _i5hjput8.StudentProfileRequest request,
  ) => caller.callServerEndpoint<_isp1nj2x.StudentProfileDto>(
    'studentProfile',
    'updateMyProfile',
    {'request': request},
  );
}

/// Authenticated endpoint for personalized reassessments and deterministic
/// mastery improvement analytics.
/// {@category Endpoint}
class EndpointReassessment extends _isc.EndpointRef {
  EndpointReassessment(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'reassessment';

  _ida.Future<_i8t7luid.ReassessmentDetailDto> createMyReassessment(
    String courseId,
  ) => caller.callServerEndpoint<_i8t7luid.ReassessmentDetailDto>(
    'reassessment',
    'createMyReassessment',
    {'courseId': courseId},
  );

  _ida.Future<List<_iemqt1zu.ReassessmentSummaryDto>> getMyReassessments(
    String courseId,
  ) => caller.callServerEndpoint<List<_iemqt1zu.ReassessmentSummaryDto>>(
    'reassessment',
    'getMyReassessments',
    {'courseId': courseId},
  );

  _ida.Future<_i8t7luid.ReassessmentDetailDto> getMyReassessmentDetails(
    String reassessmentId,
  ) => caller.callServerEndpoint<_i8t7luid.ReassessmentDetailDto>(
    'reassessment',
    'getMyReassessmentDetails',
    {'reassessmentId': reassessmentId},
  );

  _ida.Future<_ib398jk9.AttemptSessionDto> startReassessment(
    String reassessmentId,
  ) => caller.callServerEndpoint<_ib398jk9.AttemptSessionDto>(
    'reassessment',
    'startReassessment',
    {'reassessmentId': reassessmentId},
  );

  _ida.Future<_i40zw82a.AttemptResultDto> submitReassessment(
    String attemptId,
  ) => caller.callServerEndpoint<_i40zw82a.AttemptResultDto>(
    'reassessment',
    'submitReassessment',
    {'attemptId': attemptId},
  );

  _ida.Future<_ihffl25g.CourseImprovementSummaryDto> getMyImprovementSummary(
    String courseId,
  ) => caller.callServerEndpoint<_ihffl25g.CourseImprovementSummaryDto>(
    'reassessment',
    'getMyImprovementSummary',
    {'courseId': courseId},
  );

  _ida.Future<_i18ewfnh.ConceptImprovementDto> getMyConceptImprovement(
    String courseId,
    String conceptId,
  ) => caller.callServerEndpoint<_i18ewfnh.ConceptImprovementDto>(
    'reassessment',
    'getMyConceptImprovement',
    {
      'courseId': courseId,
      'conceptId': conceptId,
    },
  );

  _ida.Future<_i1jyuwrj.StudentImprovementHistoryDto> getMyImprovementHistory(
    String courseId,
  ) => caller.callServerEndpoint<_i1jyuwrj.StudentImprovementHistoryDto>(
    'reassessment',
    'getMyImprovementHistory',
    {'courseId': courseId},
  );

  _ida.Future<List<_i0do5liu.ImprovementTrendDto>> getMyImprovementTrends(
    String courseId,
  ) => caller.callServerEndpoint<List<_i0do5liu.ImprovementTrendDto>>(
    'reassessment',
    'getMyImprovementTrends',
    {'courseId': courseId},
  );
}

/// Authenticated endpoint for personalized recovery plans, verified activity
/// completion, and anonymized teacher recovery summaries.
/// {@category Endpoint}
class EndpointRecoveryPlan extends _isc.EndpointRef {
  EndpointRecoveryPlan(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'recoveryPlan';

  _ida.Future<_ixecy03f.RecoveryPlanDetailDto?> generateMyRecoveryPlan(
    String courseId,
  ) => caller.callServerEndpoint<_ixecy03f.RecoveryPlanDetailDto?>(
    'recoveryPlan',
    'generateMyRecoveryPlan',
    {'courseId': courseId},
  );

  _ida.Future<_ixecy03f.RecoveryPlanDetailDto?> getMyActiveRecoveryPlan(
    String courseId,
  ) => caller.callServerEndpoint<_ixecy03f.RecoveryPlanDetailDto?>(
    'recoveryPlan',
    'getMyActiveRecoveryPlan',
    {'courseId': courseId},
  );

  _ida.Future<List<_ibd1guh8.RecoveryPlanSummaryDto>> getMyRecoveryPlans(
    String courseId,
  ) => caller.callServerEndpoint<List<_ibd1guh8.RecoveryPlanSummaryDto>>(
    'recoveryPlan',
    'getMyRecoveryPlans',
    {'courseId': courseId},
  );

  _ida.Future<_ixecy03f.RecoveryPlanDetailDto> getRecoveryPlanDetails(
    String planId,
  ) => caller.callServerEndpoint<_ixecy03f.RecoveryPlanDetailDto>(
    'recoveryPlan',
    'getRecoveryPlanDetails',
    {'planId': planId},
  );

  _ida.Future<_iud43m87.RecoveryProgressDto> completeRecoveryActivity(
    String activityId,
  ) => caller.callServerEndpoint<_iud43m87.RecoveryProgressDto>(
    'recoveryPlan',
    'completeRecoveryActivity',
    {'activityId': activityId},
  );

  _ida.Future<_iud43m87.RecoveryProgressDto> getRecoveryProgress(
    String planId,
  ) => caller.callServerEndpoint<_iud43m87.RecoveryProgressDto>(
    'recoveryPlan',
    'getRecoveryProgress',
    {'planId': planId},
  );

  _ida.Future<_ibd1guh8.RecoveryPlanSummaryDto> cancelRecoveryPlan(
    String planId,
  ) => caller.callServerEndpoint<_ibd1guh8.RecoveryPlanSummaryDto>(
    'recoveryPlan',
    'cancelRecoveryPlan',
    {'planId': planId},
  );

  _ida.Future<_ijtfudxi.StudentStudyBudgetDto> getMyStudyBudget() =>
      caller.callServerEndpoint<_ijtfudxi.StudentStudyBudgetDto>(
        'recoveryPlan',
        'getMyStudyBudget',
        {},
      );

  _ida.Future<_ijtfudxi.StudentStudyBudgetDto> updateMyStudyBudget(
    int dailyStudyBudgetMinutes,
  ) => caller.callServerEndpoint<_ijtfudxi.StudentStudyBudgetDto>(
    'recoveryPlan',
    'updateMyStudyBudget',
    {'dailyStudyBudgetMinutes': dailyStudyBudgetMinutes},
  );

  _ida.Future<_iud43m87.RecoveryProgressDto> updateRecoveryActivityStatus(
    String activityId,
    _i4cd3pyj.UpdateRecoveryTaskRequest request,
  ) => caller.callServerEndpoint<_iud43m87.RecoveryProgressDto>(
    'recoveryPlan',
    'updateRecoveryActivityStatus',
    {
      'activityId': activityId,
      'request': request,
    },
  );

  _ida.Future<_i6yore5f.TeacherRecoverySummaryDto> getTeacherRecoverySummary(
    String courseId,
  ) => caller.callServerEndpoint<_i6yore5f.TeacherRecoverySummaryDto>(
    'recoveryPlan',
    'getTeacherRecoverySummary',
    {'courseId': courseId},
  );
}

/// Authenticated teacher endpoint for cohort recovery plan monitoring,
/// intervention assignment, priority/pin overrides, and guidance notes.
///
/// Teachers can never mark student tasks completed or modify evidence/mastery.
/// {@category Endpoint}
class EndpointTeacherRecovery extends _isc.EndpointRef {
  EndpointTeacherRecovery(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'teacherRecovery';

  _ida.Future<_i6yore5f.TeacherRecoverySummaryDto> getCourseRecoverySummary(
    String courseId,
  ) => caller.callServerEndpoint<_i6yore5f.TeacherRecoverySummaryDto>(
    'teacherRecovery',
    'getCourseRecoverySummary',
    {'courseId': courseId},
  );

  _ida.Future<_ieqzb3xq.PaginatedTeacherRecoveryPlansDto>
  getCohortRecoveryPlans(
    String courseId, {
    required int page,
    required int pageSize,
    _il75ppcp.RecoveryPlanStatus? status,
    bool? hasPinnedOrAssigned,
  }) => caller.callServerEndpoint<_ieqzb3xq.PaginatedTeacherRecoveryPlansDto>(
    'teacherRecovery',
    'getCohortRecoveryPlans',
    {
      'courseId': courseId,
      'page': page,
      'pageSize': pageSize,
      'status': status,
      'hasPinnedOrAssigned': hasPinnedOrAssigned,
    },
  );

  _ida.Future<_ixecy03f.RecoveryPlanDetailDto?> getStudentRecoveryPlan(
    String courseId,
    String studentEnrollmentId, {
    String? planId,
  }) => caller.callServerEndpoint<_ixecy03f.RecoveryPlanDetailDto?>(
    'teacherRecovery',
    'getStudentRecoveryPlan',
    {
      'courseId': courseId,
      'studentEnrollmentId': studentEnrollmentId,
      'planId': planId,
    },
  );

  _ida.Future<_id7jxifv.RecoveryActivityDto> assignIntervention(
    String courseId,
    String studentEnrollmentId,
    _iuptou2e.AssignInterventionRequest request,
  ) => caller.callServerEndpoint<_id7jxifv.RecoveryActivityDto>(
    'teacherRecovery',
    'assignIntervention',
    {
      'courseId': courseId,
      'studentEnrollmentId': studentEnrollmentId,
      'request': request,
    },
  );

  _ida.Future<_id7jxifv.RecoveryActivityDto> updateActivityOverride(
    String activityId,
    _iwjjfl50.TeacherActivityOverrideRequest request,
  ) => caller.callServerEndpoint<_id7jxifv.RecoveryActivityDto>(
    'teacherRecovery',
    'updateActivityOverride',
    {
      'activityId': activityId,
      'request': request,
    },
  );

  _ida.Future<_ibd1guh8.RecoveryPlanSummaryDto> updatePlanNote(
    String planId,
    _im32k4vv.TeacherPlanNoteRequest request,
  ) => caller.callServerEndpoint<_ibd1guh8.RecoveryPlanSummaryDto>(
    'teacherRecovery',
    'updatePlanNote',
    {
      'planId': planId,
      'request': request,
    },
  );
}

/// Authenticated endpoint providing teacher-scoped dashboard summaries, course
/// analytics, concept bottlenecks, and enrolled student progress views.
/// {@category Endpoint}
class EndpointTeacherDashboard extends _isc.EndpointRef {
  EndpointTeacherDashboard(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'teacherDashboard';

  _ida.Future<_i3iya2fe.TeacherDashboardDto> getDashboardSummary() =>
      caller.callServerEndpoint<_i3iya2fe.TeacherDashboardDto>(
        'teacherDashboard',
        'getDashboardSummary',
        {},
      );

  _ida.Future<List<_ie0bqgrr.TeacherCourseSummaryDto>> getMyCoursesOverview() =>
      caller.callServerEndpoint<List<_ie0bqgrr.TeacherCourseSummaryDto>>(
        'teacherDashboard',
        'getMyCoursesOverview',
        {},
      );

  _ida.Future<_izbq929v.TeacherCourseAnalyticsDto> getCourseAnalytics(
    String courseId,
  ) => caller.callServerEndpoint<_izbq929v.TeacherCourseAnalyticsDto>(
    'teacherDashboard',
    'getCourseAnalytics',
    {'courseId': courseId},
  );

  _ida.Future<List<_i2mu6hjj.TeacherConceptAnalyticsDto>>
  getCourseConceptAnalytics(String courseId) =>
      caller.callServerEndpoint<List<_i2mu6hjj.TeacherConceptAnalyticsDto>>(
        'teacherDashboard',
        'getCourseConceptAnalytics',
        {'courseId': courseId},
      );

  _ida.Future<_i1r43lw9.PaginatedTeacherStudentsDto> getCourseStudentProgress(
    String courseId, {
    required int page,
    required int pageSize,
  }) => caller.callServerEndpoint<_i1r43lw9.PaginatedTeacherStudentsDto>(
    'teacherDashboard',
    'getCourseStudentProgress',
    {
      'courseId': courseId,
      'page': page,
      'pageSize': pageSize,
    },
  );

  _ida.Future<_iqveuk91.TeacherStudentDetailDto> getStudentCourseProgress(
    String courseId,
    String studentEnrollmentId,
  ) => caller.callServerEndpoint<_iqveuk91.TeacherStudentDetailDto>(
    'teacherDashboard',
    'getStudentCourseProgress',
    {
      'courseId': courseId,
      'studentEnrollmentId': studentEnrollmentId,
    },
  );

  _ida.Future<_is8bypng.TeacherImprovementAnalyticsDto>
  getCourseImprovementAnalytics(String courseId) =>
      caller.callServerEndpoint<_is8bypng.TeacherImprovementAnalyticsDto>(
        'teacherDashboard',
        'getCourseImprovementAnalytics',
        {'courseId': courseId},
      );

  _ida.Future<_i6yore5f.TeacherRecoverySummaryDto> getCourseRecoveryAnalytics(
    String courseId,
  ) => caller.callServerEndpoint<_i6yore5f.TeacherRecoverySummaryDto>(
    'teacherDashboard',
    'getCourseRecoveryAnalytics',
    {'courseId': courseId},
  );

  _ida.Future<_ihbmja9d.TeacherAssessmentAnalyticsDto>
  getCourseAssessmentAnalytics(String courseId) =>
      caller.callServerEndpoint<_ihbmja9d.TeacherAssessmentAnalyticsDto>(
        'teacherDashboard',
        'getCourseAssessmentAnalytics',
        {'courseId': courseId},
      );

  _ida.Future<_iydmcv7i.PaginatedActivitiesDto> getRecentCourseActivities(
    String courseId, {
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<_iydmcv7i.PaginatedActivitiesDto>(
    'teacherDashboard',
    'getRecentCourseActivities',
    {
      'courseId': courseId,
      'limit': limit,
      'offset': offset,
    },
  );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointAssessment assessment = EndpointAssessment(this);

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointTeacherInvite teacherInvite = EndpointTeacherInvite(this);

  late final EndpointConcept concept = EndpointConcept(this);

  late final EndpointCourse course = EndpointCourse(this);

  late final EndpointEnrollment enrollment = EndpointEnrollment(this);

  late final EndpointLearningProgress learningProgress =
      EndpointLearningProgress(this);

  late final EndpointStudentDashboard studentDashboard =
      EndpointStudentDashboard(this);

  late final EndpointKnowledgeGap knowledgeGap = EndpointKnowledgeGap(this);

  late final EndpointDocument document = EndpointDocument(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointStudentProfile studentProfile = EndpointStudentProfile(
    this,
  );

  late final EndpointReassessment reassessment = EndpointReassessment(this);

  late final EndpointRecoveryPlan recoveryPlan = EndpointRecoveryPlan(this);

  late final EndpointTeacherRecovery teacherRecovery = EndpointTeacherRecovery(
    this,
  );

  late final EndpointTeacherDashboard teacherDashboard =
      EndpointTeacherDashboard(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'assessment': assessment,
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'teacherInvite': teacherInvite,
    'concept': concept,
    'course': course,
    'enrollment': enrollment,
    'learningProgress': learningProgress,
    'studentDashboard': studentDashboard,
    'knowledgeGap': knowledgeGap,
    'document': document,
    'greeting': greeting,
    'studentProfile': studentProfile,
    'reassessment': reassessment,
    'recoveryPlan': recoveryPlan,
    'teacherRecovery': teacherRecovery,
    'teacherDashboard': teacherDashboard,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
