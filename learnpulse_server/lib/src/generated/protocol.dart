/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:learnpulse_server/src/generated/assessments/models/assessment_summary_dto.dart'
    as _ipt0u0xy;
import 'package:learnpulse_server/src/generated/assessments/models/attempt_summary_dto.dart'
    as _ivwmavgt;
import 'package:learnpulse_server/src/generated/concepts/models/concept_dto.dart'
    as _iiygzutv;
import 'package:learnpulse_server/src/generated/courses/models/course_catalog_item_dto.dart'
    as _iaynd7qy;
import 'package:learnpulse_server/src/generated/courses/models/enrolled_course_summary_dto.dart'
    as _iscthxpk;
import 'package:learnpulse_server/src/generated/courses/models/enrollment_dto.dart'
    as _i3i8bec4;
import 'package:learnpulse_server/src/generated/courses/models/subject_dto.dart'
    as _i8hlkcxf;
import 'package:learnpulse_server/src/generated/courses/models/teacher_course_summary_dto.dart'
    as _ifrmov9i;
import 'package:learnpulse_server/src/generated/dashboard/models/progress_trend_point_dto.dart'
    as _ioh9opg1;
import 'package:learnpulse_server/src/generated/dashboard/models/upcoming_assessment_dto.dart'
    as _i0ngc9ia;
import 'package:learnpulse_server/src/generated/dashboard/models/weak_concept_item_dto.dart'
    as _iwqryqzx;
import 'package:learnpulse_server/src/generated/diagnosis/models/knowledge_gap_dto.dart'
    as _iqslcqi9;
import 'package:learnpulse_server/src/generated/documents/models/course_document_dto.dart'
    as _irf8n75z;
import 'package:learnpulse_server/src/generated/reassessment/models/improvement_trend_dto.dart'
    as _i3h6m9x0;
import 'package:learnpulse_server/src/generated/reassessment/models/reassessment_summary_dto.dart'
    as _irq9h1aq;
import 'package:learnpulse_server/src/generated/recovery/models/recovery_plan_summary_dto.dart'
    as _iaf1pw9b;
import 'package:learnpulse_server/src/generated/teacher_analytics/models/teacher_concept_analytics_dto.dart'
    as _iv398enh;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'assessments/models/assessment.dart' as _iiy5fmx3;
import 'assessments/models/assessment_attempt.dart' as _iclu3dkg;
import 'assessments/models/assessment_error_reason.dart' as _iw3dq9zb;
import 'assessments/models/assessment_exception.dart' as _it5nsc11;
import 'assessments/models/assessment_generation_config.dart' as _i2f22ew0;
import 'assessments/models/assessment_question.dart' as _i1om7b3r;
import 'assessments/models/assessment_status.dart' as _if9yfd0s;
import 'assessments/models/assessment_summary_dto.dart' as _ir4c8tyt;
import 'assessments/models/assessment_type.dart' as _i7fio9nv;
import 'assessments/models/attempt_answer.dart' as _ijz8ddgv;
import 'assessments/models/attempt_result_dto.dart' as _ie9zz31e;
import 'assessments/models/attempt_session_dto.dart' as _ime1wqxp;
import 'assessments/models/attempt_status.dart' as _iytmljcm;
import 'assessments/models/attempt_summary_dto.dart' as _ixti8zzg;
import 'assessments/models/graded_answer_dto.dart' as _iptp22ci;
import 'assessments/models/grading_status.dart' as _iw269xg0;
import 'assessments/models/question.dart' as _i9qay5fk;
import 'assessments/models/question_option.dart' as _iumw7lsz;
import 'assessments/models/question_type.dart' as _if81j4yg;
import 'assessments/models/save_answer_request.dart' as _i7lkicla;
import 'assessments/models/saved_answer_dto.dart' as _icnfo8ar;
import 'assessments/models/student_assessment_dto.dart' as _i4susujs;
import 'assessments/models/student_question_dto.dart' as _i9vhnns0;
import 'assessments/models/student_question_option_dto.dart' as _i4gsj746;
import 'assessments/models/teacher_assessment_detail_dto.dart' as _ifqr3v4l;
import 'assessments/models/teacher_question_dto.dart' as _iibd0sxa;
import 'assessments/models/teacher_question_option_dto.dart' as _i637aucf;
import 'auth/models/app_role.dart' as _iqmamw72;
import 'auth/models/app_user.dart' as _im7oiih1;
import 'auth/models/audit_log.dart' as _ikxs84tj;
import 'auth/models/teacher_invite.dart' as _ibowb1g8;
import 'auth/models/teacher_invite_acceptance_dto.dart' as _i5q9gf3p;
import 'auth/models/teacher_invite_error_reason.dart' as _inv5u5ki;
import 'auth/models/teacher_invite_exception.dart' as _io9k8gv3;
import 'auth/models/teacher_invite_issue_result_dto.dart' as _ipjkiofy;
import 'auth/models/teacher_invite_status.dart' as _iojn8553;
import 'auth/models/teacher_invite_summary_dto.dart' as _i59dku0x;
import 'concepts/models/ai_job.dart' as _itrsxcka;
import 'concepts/models/ai_job_dto.dart' as _iqvs9cgv;
import 'concepts/models/ai_job_status.dart' as _i81a1c5j;
import 'concepts/models/ai_usage_ledger.dart' as _i0a1zl0c;
import 'concepts/models/concept.dart' as _i3agvwpm;
import 'concepts/models/concept_dto.dart' as _i8vvg7r5;
import 'concepts/models/concept_error_reason.dart' as _i6gxd1ah;
import 'concepts/models/concept_exception.dart' as _iwtetehz;
import 'concepts/models/concept_graph_dto.dart' as _i4325ict;
import 'concepts/models/concept_prerequisite.dart' as _iij7jxlx;
import 'concepts/models/concept_prerequisite_edge_dto.dart' as _ietp8xso;
import 'concepts/models/concept_review_request.dart' as _i910q4f4;
import 'concepts/models/concept_source_ref_dto.dart' as _i3e9kz02;
import 'concepts/models/concept_source_reference.dart' as _i5n9xs4b;
import 'concepts/models/concept_status.dart' as _ibmze91u;
import 'concepts/models/difficulty_level.dart' as _iovql1xu;
import 'courses/models/course.dart' as _imxyezco;
import 'courses/models/course_catalog_item_dto.dart' as _iuijhtna;
import 'courses/models/course_detail_dto.dart' as _irbyrwct;
import 'courses/models/course_enrollment.dart' as _i74gf0zt;
import 'courses/models/course_error_reason.dart' as _iy4l7uu8;
import 'courses/models/course_exception.dart' as _iprl2rlu;
import 'courses/models/course_request.dart' as _iykuo6mr;
import 'courses/models/enrolled_course_summary_dto.dart' as _ia7nyq7e;
import 'courses/models/enrollment_dto.dart' as _ih5yox61;
import 'courses/models/enrollment_status.dart' as _itq1p8lk;
import 'courses/models/subject.dart' as _ifxmstrh;
import 'courses/models/subject_dto.dart' as _izh658qz;
import 'courses/models/subject_request.dart' as _i7nhprtn;
import 'courses/models/teacher_course_summary_dto.dart' as _ix8x3p4s;
import 'dashboard/models/assessment_schedule_status.dart' as _iqk03zbk;
import 'dashboard/models/dashboard_error_reason.dart' as _ig9kalt5;
import 'dashboard/models/dashboard_exception.dart' as _i2k2r1kg;
import 'dashboard/models/learning_activity.dart' as _iamxozg5;
import 'dashboard/models/learning_activity_dto.dart' as _i4dix5dq;
import 'dashboard/models/learning_activity_type.dart' as _ikpq7mdx;
import 'dashboard/models/learning_overview_metrics_dto.dart' as _inbx9fvb;
import 'dashboard/models/paginated_activities_dto.dart' as _iowl8cus;
import 'dashboard/models/progress_trend_point_dto.dart' as _ik6pfex9;
import 'dashboard/models/recommendation_priority.dart' as _icoo0upr;
import 'dashboard/models/recommended_activity_dto.dart' as _igpy2bks;
import 'dashboard/models/recommended_activity_kind.dart' as _iltenmaw;
import 'dashboard/models/student_dashboard_dto.dart' as _irtdcjzk;
import 'dashboard/models/upcoming_assessment_dto.dart' as _ie4doe03;
import 'dashboard/models/weak_concept_item_dto.dart' as _irtmexvu;
import 'diagnosis/models/diagnosis_error_reason.dart' as _ic09kbk7;
import 'diagnosis/models/diagnosis_exception.dart' as _ilk6kymd;
import 'diagnosis/models/diagnosis_summary_dto.dart' as _i8ch5yox;
import 'diagnosis/models/gap_evidence_type.dart' as _iwb8ug8h;
import 'diagnosis/models/gap_severity.dart' as _iieq5yjw;
import 'diagnosis/models/gap_status.dart' as _ieultaxp;
import 'diagnosis/models/knowledge_gap.dart' as _icdwbzm9;
import 'diagnosis/models/knowledge_gap_dto.dart' as _iueen71m;
import 'diagnosis/models/knowledge_gap_evidence.dart' as _ikopb5z6;
import 'diagnosis/models/knowledge_gap_evidence_dto.dart' as _ic3felaj;
import 'diagnosis/models/knowledge_gap_relationship.dart' as _ijpp2w9f;
import 'diagnosis/models/prerequisite_gap_link_dto.dart' as _iximk9ms;
import 'diagnosis/models/teacher_concept_gap_stat_dto.dart' as _ixow1iu4;
import 'diagnosis/models/teacher_course_gap_summary_dto.dart' as _ikt51usp;
import 'documents/models/course_document.dart' as _ie7rwf01;
import 'documents/models/course_document_dto.dart' as _imodvbdx;
import 'documents/models/document_chunk.dart' as _ikjplifs;
import 'documents/models/document_download_url_dto.dart' as _it4ng9cm;
import 'documents/models/document_error_reason.dart' as _insa7xzl;
import 'documents/models/document_exception.dart' as _i35in0ti;
import 'documents/models/document_status.dart' as _ir72qft0;
import 'documents/models/document_status_dto.dart' as _i5afs3up;
import 'documents/models/document_upload_ticket_dto.dart' as _iruds8cw;
import 'future_calls_generated_models/concept_extraction_future_call_extract_for_job_model.dart'
    as _innw3y6z;
import 'future_calls_generated_models/pdf_ingestion_future_call_process_document_model.dart'
    as _ilb7y3p2;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'mastery/models/mastery_band.dart' as _iwiuy48v;
import 'mastery/models/mastery_evidence_input.dart' as _ia72u10n;
import 'mastery/models/mastery_snapshot.dart' as _ium0pwmw;
import 'profile/models/current_user_state.dart' as _i8dhwgez;
import 'profile/models/profile_error_reason.dart' as _i038fbqq;
import 'profile/models/profile_exception.dart' as _iv98knmr;
import 'profile/models/student_profile.dart' as _ikrs0b0p;
import 'profile/models/student_profile_dto.dart' as _is801upg;
import 'profile/models/student_profile_request.dart' as _itruxixi;
import 'reassessment/models/concept_improvement_dto.dart' as _iwcb7vqi;
import 'reassessment/models/course_improvement_summary_dto.dart' as _ipu7wgsx;
import 'reassessment/models/improvement_category.dart' as _infabbk1;
import 'reassessment/models/improvement_snapshot.dart' as _iircr373;
import 'reassessment/models/improvement_trend_dto.dart' as _ipo7b67k;
import 'reassessment/models/reassessment_concept.dart' as _iy9r1gxw;
import 'reassessment/models/reassessment_detail_dto.dart' as _iub7fv0m;
import 'reassessment/models/reassessment_error_reason.dart' as _is4pk8ua;
import 'reassessment/models/reassessment_exception.dart' as _iyvldmjk;
import 'reassessment/models/reassessment_session.dart' as _isq4i3hq;
import 'reassessment/models/reassessment_status.dart' as _ihvzya19;
import 'reassessment/models/reassessment_summary_dto.dart' as _ihjq46oo;
import 'reassessment/models/student_improvement_history_dto.dart' as _i4ci5lk9;
import 'recovery/models/assign_intervention_request.dart' as _i6hjwpja;
import 'recovery/models/paginated_teacher_recovery_plans_dto.dart' as _iodlc1nw;
import 'recovery/models/recovery_activity.dart' as _iqy746v1;
import 'recovery/models/recovery_activity_dto.dart' as _iox65pzp;
import 'recovery/models/recovery_activity_evidence.dart' as _iet0ps63;
import 'recovery/models/recovery_activity_status.dart' as _iderlv2t;
import 'recovery/models/recovery_activity_type.dart' as _ieg4v9jd;
import 'recovery/models/recovery_error_reason.dart' as _iuiu01y5;
import 'recovery/models/recovery_exception.dart' as _i9ymesvc;
import 'recovery/models/recovery_plan.dart' as _imkhz9gq;
import 'recovery/models/recovery_plan_detail_dto.dart' as _ij8ppnct;
import 'recovery/models/recovery_plan_status.dart' as _i99cjf3m;
import 'recovery/models/recovery_plan_summary_dto.dart' as _iuu4yot2;
import 'recovery/models/recovery_progress_dto.dart' as _ier3q1yk;
import 'recovery/models/student_study_budget_dto.dart' as _i6vyml3j;
import 'recovery/models/teacher_activity_override_request.dart' as _iy2h8688;
import 'recovery/models/teacher_cohort_recovery_plan_item_dto.dart'
    as _iift43pd;
import 'recovery/models/teacher_plan_note_request.dart' as _i2skjfzi;
import 'recovery/models/teacher_recovery_summary_dto.dart' as _i6hkpnkb;
import 'recovery/models/update_recovery_task_request.dart' as _iny6rl74;
import 'teacher_analytics/models/paginated_teacher_students_dto.dart'
    as _isozjkv8;
import 'teacher_analytics/models/teacher_analytics_error_reason.dart'
    as _ioa15ewl;
import 'teacher_analytics/models/teacher_analytics_exception.dart' as _iajcjm52;
import 'teacher_analytics/models/teacher_assessment_analytics_dto.dart'
    as _i47y743f;
import 'teacher_analytics/models/teacher_concept_analytics_dto.dart'
    as _iigmxx38;
import 'teacher_analytics/models/teacher_course_analytics_dto.dart'
    as _ipj5uwh4;
import 'teacher_analytics/models/teacher_dashboard_dto.dart' as _i276uiim;
import 'teacher_analytics/models/teacher_improvement_analytics_dto.dart'
    as _i65b33t6;
import 'teacher_analytics/models/teacher_student_detail_dto.dart' as _i8enarw1;
import 'teacher_analytics/models/teacher_student_row_dto.dart' as _i4f4p3cb;
export 'assessments/models/assessment.dart';
export 'assessments/models/assessment_attempt.dart';
export 'assessments/models/assessment_error_reason.dart';
export 'assessments/models/assessment_exception.dart';
export 'assessments/models/assessment_generation_config.dart';
export 'assessments/models/assessment_question.dart';
export 'assessments/models/assessment_status.dart';
export 'assessments/models/assessment_summary_dto.dart';
export 'assessments/models/assessment_type.dart';
export 'assessments/models/attempt_answer.dart';
export 'assessments/models/attempt_result_dto.dart';
export 'assessments/models/attempt_session_dto.dart';
export 'assessments/models/attempt_status.dart';
export 'assessments/models/attempt_summary_dto.dart';
export 'assessments/models/graded_answer_dto.dart';
export 'assessments/models/grading_status.dart';
export 'assessments/models/question.dart';
export 'assessments/models/question_option.dart';
export 'assessments/models/question_type.dart';
export 'assessments/models/save_answer_request.dart';
export 'assessments/models/saved_answer_dto.dart';
export 'assessments/models/student_assessment_dto.dart';
export 'assessments/models/student_question_dto.dart';
export 'assessments/models/student_question_option_dto.dart';
export 'assessments/models/teacher_assessment_detail_dto.dart';
export 'assessments/models/teacher_question_dto.dart';
export 'assessments/models/teacher_question_option_dto.dart';
export 'auth/models/app_role.dart';
export 'auth/models/app_user.dart';
export 'auth/models/audit_log.dart';
export 'auth/models/teacher_invite.dart';
export 'auth/models/teacher_invite_acceptance_dto.dart';
export 'auth/models/teacher_invite_error_reason.dart';
export 'auth/models/teacher_invite_exception.dart';
export 'auth/models/teacher_invite_issue_result_dto.dart';
export 'auth/models/teacher_invite_status.dart';
export 'auth/models/teacher_invite_summary_dto.dart';
export 'concepts/models/ai_job.dart';
export 'concepts/models/ai_job_dto.dart';
export 'concepts/models/ai_job_status.dart';
export 'concepts/models/ai_usage_ledger.dart';
export 'concepts/models/concept.dart';
export 'concepts/models/concept_dto.dart';
export 'concepts/models/concept_error_reason.dart';
export 'concepts/models/concept_exception.dart';
export 'concepts/models/concept_graph_dto.dart';
export 'concepts/models/concept_prerequisite.dart';
export 'concepts/models/concept_prerequisite_edge_dto.dart';
export 'concepts/models/concept_review_request.dart';
export 'concepts/models/concept_source_ref_dto.dart';
export 'concepts/models/concept_source_reference.dart';
export 'concepts/models/concept_status.dart';
export 'concepts/models/difficulty_level.dart';
export 'courses/models/course.dart';
export 'courses/models/course_catalog_item_dto.dart';
export 'courses/models/course_detail_dto.dart';
export 'courses/models/course_enrollment.dart';
export 'courses/models/course_error_reason.dart';
export 'courses/models/course_exception.dart';
export 'courses/models/course_request.dart';
export 'courses/models/enrolled_course_summary_dto.dart';
export 'courses/models/enrollment_dto.dart';
export 'courses/models/enrollment_status.dart';
export 'courses/models/subject.dart';
export 'courses/models/subject_dto.dart';
export 'courses/models/subject_request.dart';
export 'courses/models/teacher_course_summary_dto.dart';
export 'dashboard/models/assessment_schedule_status.dart';
export 'dashboard/models/dashboard_error_reason.dart';
export 'dashboard/models/dashboard_exception.dart';
export 'dashboard/models/learning_activity.dart';
export 'dashboard/models/learning_activity_dto.dart';
export 'dashboard/models/learning_activity_type.dart';
export 'dashboard/models/learning_overview_metrics_dto.dart';
export 'dashboard/models/paginated_activities_dto.dart';
export 'dashboard/models/progress_trend_point_dto.dart';
export 'dashboard/models/recommendation_priority.dart';
export 'dashboard/models/recommended_activity_dto.dart';
export 'dashboard/models/recommended_activity_kind.dart';
export 'dashboard/models/student_dashboard_dto.dart';
export 'dashboard/models/upcoming_assessment_dto.dart';
export 'dashboard/models/weak_concept_item_dto.dart';
export 'diagnosis/models/diagnosis_error_reason.dart';
export 'diagnosis/models/diagnosis_exception.dart';
export 'diagnosis/models/diagnosis_summary_dto.dart';
export 'diagnosis/models/gap_evidence_type.dart';
export 'diagnosis/models/gap_severity.dart';
export 'diagnosis/models/gap_status.dart';
export 'diagnosis/models/knowledge_gap.dart';
export 'diagnosis/models/knowledge_gap_dto.dart';
export 'diagnosis/models/knowledge_gap_evidence.dart';
export 'diagnosis/models/knowledge_gap_evidence_dto.dart';
export 'diagnosis/models/knowledge_gap_relationship.dart';
export 'diagnosis/models/prerequisite_gap_link_dto.dart';
export 'diagnosis/models/teacher_concept_gap_stat_dto.dart';
export 'diagnosis/models/teacher_course_gap_summary_dto.dart';
export 'documents/models/course_document.dart';
export 'documents/models/course_document_dto.dart';
export 'documents/models/document_chunk.dart';
export 'documents/models/document_download_url_dto.dart';
export 'documents/models/document_error_reason.dart';
export 'documents/models/document_exception.dart';
export 'documents/models/document_status.dart';
export 'documents/models/document_status_dto.dart';
export 'documents/models/document_upload_ticket_dto.dart';
export 'greetings/greeting.dart';
export 'mastery/models/mastery_band.dart';
export 'mastery/models/mastery_evidence_input.dart';
export 'mastery/models/mastery_snapshot.dart';
export 'profile/models/current_user_state.dart';
export 'profile/models/profile_error_reason.dart';
export 'profile/models/profile_exception.dart';
export 'profile/models/student_profile.dart';
export 'profile/models/student_profile_dto.dart';
export 'profile/models/student_profile_request.dart';
export 'reassessment/models/concept_improvement_dto.dart';
export 'reassessment/models/course_improvement_summary_dto.dart';
export 'reassessment/models/improvement_category.dart';
export 'reassessment/models/improvement_snapshot.dart';
export 'reassessment/models/improvement_trend_dto.dart';
export 'reassessment/models/reassessment_concept.dart';
export 'reassessment/models/reassessment_detail_dto.dart';
export 'reassessment/models/reassessment_error_reason.dart';
export 'reassessment/models/reassessment_exception.dart';
export 'reassessment/models/reassessment_session.dart';
export 'reassessment/models/reassessment_status.dart';
export 'reassessment/models/reassessment_summary_dto.dart';
export 'reassessment/models/student_improvement_history_dto.dart';
export 'recovery/models/assign_intervention_request.dart';
export 'recovery/models/paginated_teacher_recovery_plans_dto.dart';
export 'recovery/models/recovery_activity.dart';
export 'recovery/models/recovery_activity_dto.dart';
export 'recovery/models/recovery_activity_evidence.dart';
export 'recovery/models/recovery_activity_status.dart';
export 'recovery/models/recovery_activity_type.dart';
export 'recovery/models/recovery_error_reason.dart';
export 'recovery/models/recovery_exception.dart';
export 'recovery/models/recovery_plan.dart';
export 'recovery/models/recovery_plan_detail_dto.dart';
export 'recovery/models/recovery_plan_status.dart';
export 'recovery/models/recovery_plan_summary_dto.dart';
export 'recovery/models/recovery_progress_dto.dart';
export 'recovery/models/student_study_budget_dto.dart';
export 'recovery/models/teacher_activity_override_request.dart';
export 'recovery/models/teacher_cohort_recovery_plan_item_dto.dart';
export 'recovery/models/teacher_plan_note_request.dart';
export 'recovery/models/teacher_recovery_summary_dto.dart';
export 'recovery/models/update_recovery_task_request.dart';
export 'teacher_analytics/models/paginated_teacher_students_dto.dart';
export 'teacher_analytics/models/teacher_analytics_error_reason.dart';
export 'teacher_analytics/models/teacher_analytics_exception.dart';
export 'teacher_analytics/models/teacher_assessment_analytics_dto.dart';
export 'teacher_analytics/models/teacher_concept_analytics_dto.dart';
export 'teacher_analytics/models/teacher_course_analytics_dto.dart';
export 'teacher_analytics/models/teacher_dashboard_dto.dart';
export 'teacher_analytics/models/teacher_improvement_analytics_dto.dart';
export 'teacher_analytics/models/teacher_student_detail_dto.dart';
export 'teacher_analytics/models/teacher_student_row_dto.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_iiy5fmx3.Assessment>,
          _is.getType<_iclu3dkg.AssessmentAttempt>,
          _is.getType<_iw3dq9zb.AssessmentErrorReason>,
          _is.getType<_it5nsc11.AssessmentException>,
          _is.getType<_i2f22ew0.AssessmentGenerationConfig>,
          _is.getType<_i1om7b3r.AssessmentQuestion>,
          _is.getType<_if9yfd0s.AssessmentStatus>,
          _is.getType<_ir4c8tyt.AssessmentSummaryDto>,
          _is.getType<_i7fio9nv.AssessmentType>,
          _is.getType<_ijz8ddgv.AttemptAnswer>,
          _is.getType<_ie9zz31e.AttemptResultDto>,
          _is.getType<_ime1wqxp.AttemptSessionDto>,
          _is.getType<_iytmljcm.AttemptStatus>,
          _is.getType<_ixti8zzg.AttemptSummaryDto>,
          _is.getType<_iptp22ci.GradedAnswerDto>,
          _is.getType<_iw269xg0.GradingStatus>,
          _is.getType<_i9qay5fk.Question>,
          _is.getType<_iumw7lsz.QuestionOption>,
          _is.getType<_if81j4yg.QuestionType>,
          _is.getType<_i7lkicla.SaveAnswerRequest>,
          _is.getType<_icnfo8ar.SavedAnswerDto>,
          _is.getType<_i4susujs.StudentAssessmentDto>,
          _is.getType<_i9vhnns0.StudentQuestionDto>,
          _is.getType<_i4gsj746.StudentQuestionOptionDto>,
          _is.getType<_ifqr3v4l.TeacherAssessmentDetailDto>,
          _is.getType<_iibd0sxa.TeacherQuestionDto>,
          _is.getType<_i637aucf.TeacherQuestionOptionDto>,
          _is.getType<_iqmamw72.AppRole>,
          _is.getType<_im7oiih1.AppUser>,
          _is.getType<_ikxs84tj.AuditLog>,
          _is.getType<_ibowb1g8.TeacherInvite>,
          _is.getType<_i5q9gf3p.TeacherInviteAcceptanceDto>,
          _is.getType<_inv5u5ki.TeacherInviteErrorReason>,
          _is.getType<_io9k8gv3.TeacherInviteException>,
          _is.getType<_ipjkiofy.TeacherInviteIssueResultDto>,
          _is.getType<_iojn8553.TeacherInviteStatus>,
          _is.getType<_i59dku0x.TeacherInviteSummaryDto>,
          _is.getType<_itrsxcka.AiJob>,
          _is.getType<_iqvs9cgv.AiJobDto>,
          _is.getType<_i81a1c5j.AiJobStatus>,
          _is.getType<_i0a1zl0c.AiUsageLedger>,
          _is.getType<_i3agvwpm.Concept>,
          _is.getType<_i8vvg7r5.ConceptDto>,
          _is.getType<_i6gxd1ah.ConceptErrorReason>,
          _is.getType<_iwtetehz.ConceptException>,
          _is.getType<_i4325ict.ConceptGraphDto>,
          _is.getType<_iij7jxlx.ConceptPrerequisite>,
          _is.getType<_ietp8xso.ConceptPrerequisiteEdgeDto>,
          _is.getType<_i910q4f4.ConceptReviewRequest>,
          _is.getType<_i3e9kz02.ConceptSourceRefDto>,
          _is.getType<_i5n9xs4b.ConceptSourceReference>,
          _is.getType<_ibmze91u.ConceptStatus>,
          _is.getType<_iovql1xu.DifficultyLevel>,
          _is.getType<_imxyezco.Course>,
          _is.getType<_iuijhtna.CourseCatalogItemDto>,
          _is.getType<_irbyrwct.CourseDetailDto>,
          _is.getType<_i74gf0zt.CourseEnrollment>,
          _is.getType<_iy4l7uu8.CourseErrorReason>,
          _is.getType<_iprl2rlu.CourseException>,
          _is.getType<_iykuo6mr.CourseRequest>,
          _is.getType<_ia7nyq7e.EnrolledCourseSummaryDto>,
          _is.getType<_ih5yox61.EnrollmentDto>,
          _is.getType<_itq1p8lk.EnrollmentStatus>,
          _is.getType<_ifxmstrh.Subject>,
          _is.getType<_izh658qz.SubjectDto>,
          _is.getType<_i7nhprtn.SubjectRequest>,
          _is.getType<_ix8x3p4s.TeacherCourseSummaryDto>,
          _is.getType<_iqk03zbk.AssessmentScheduleStatus>,
          _is.getType<_ig9kalt5.DashboardErrorReason>,
          _is.getType<_i2k2r1kg.DashboardException>,
          _is.getType<_iamxozg5.LearningActivity>,
          _is.getType<_i4dix5dq.LearningActivityDto>,
          _is.getType<_ikpq7mdx.LearningActivityType>,
          _is.getType<_inbx9fvb.LearningOverviewMetricsDto>,
          _is.getType<_iowl8cus.PaginatedActivitiesDto>,
          _is.getType<_ik6pfex9.ProgressTrendPointDto>,
          _is.getType<_icoo0upr.RecommendationPriority>,
          _is.getType<_igpy2bks.RecommendedActivityDto>,
          _is.getType<_iltenmaw.RecommendedActivityKind>,
          _is.getType<_irtdcjzk.StudentDashboardDto>,
          _is.getType<_ie4doe03.UpcomingAssessmentDto>,
          _is.getType<_irtmexvu.WeakConceptItemDto>,
          _is.getType<_ic09kbk7.DiagnosisErrorReason>,
          _is.getType<_ilk6kymd.DiagnosisException>,
          _is.getType<_i8ch5yox.DiagnosisSummaryDto>,
          _is.getType<_iwb8ug8h.GapEvidenceType>,
          _is.getType<_iieq5yjw.GapSeverity>,
          _is.getType<_ieultaxp.GapStatus>,
          _is.getType<_icdwbzm9.KnowledgeGap>,
          _is.getType<_iueen71m.KnowledgeGapDto>,
          _is.getType<_ikopb5z6.KnowledgeGapEvidence>,
          _is.getType<_ic3felaj.KnowledgeGapEvidenceDto>,
          _is.getType<_ijpp2w9f.KnowledgeGapRelationship>,
          _is.getType<_iximk9ms.PrerequisiteGapLinkDto>,
          _is.getType<_ixow1iu4.TeacherConceptGapStatDto>,
          _is.getType<_ikt51usp.TeacherCourseGapSummaryDto>,
          _is.getType<_ie7rwf01.CourseDocument>,
          _is.getType<_imodvbdx.CourseDocumentDto>,
          _is.getType<_ikjplifs.DocumentChunk>,
          _is.getType<_it4ng9cm.DocumentDownloadUrlDto>,
          _is.getType<_insa7xzl.DocumentErrorReason>,
          _is.getType<_i35in0ti.DocumentException>,
          _is.getType<_ir72qft0.DocumentStatus>,
          _is.getType<_i5afs3up.DocumentStatusDto>,
          _is.getType<_iruds8cw.DocumentUploadTicketDto>,
          _is.getType<_innw3y6z.ConceptExtractionFutureCallExtractForJobModel>,
          _is.getType<_ilb7y3p2.PdfIngestionFutureCallProcessDocumentModel>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_iwiuy48v.MasteryBand>,
          _is.getType<_ia72u10n.MasteryEvidenceInput>,
          _is.getType<_ium0pwmw.MasterySnapshot>,
          _is.getType<_i8dhwgez.CurrentUserState>,
          _is.getType<_i038fbqq.ProfileErrorReason>,
          _is.getType<_iv98knmr.ProfileException>,
          _is.getType<_ikrs0b0p.StudentProfile>,
          _is.getType<_is801upg.StudentProfileDto>,
          _is.getType<_itruxixi.StudentProfileRequest>,
          _is.getType<_iwcb7vqi.ConceptImprovementDto>,
          _is.getType<_ipu7wgsx.CourseImprovementSummaryDto>,
          _is.getType<_infabbk1.ImprovementCategory>,
          _is.getType<_iircr373.ImprovementSnapshot>,
          _is.getType<_ipo7b67k.ImprovementTrendDto>,
          _is.getType<_iy9r1gxw.ReassessmentConcept>,
          _is.getType<_iub7fv0m.ReassessmentDetailDto>,
          _is.getType<_is4pk8ua.ReassessmentErrorReason>,
          _is.getType<_iyvldmjk.ReassessmentException>,
          _is.getType<_isq4i3hq.ReassessmentSession>,
          _is.getType<_ihvzya19.ReassessmentStatus>,
          _is.getType<_ihjq46oo.ReassessmentSummaryDto>,
          _is.getType<_i4ci5lk9.StudentImprovementHistoryDto>,
          _is.getType<_i6hjwpja.AssignInterventionRequest>,
          _is.getType<_iodlc1nw.PaginatedTeacherRecoveryPlansDto>,
          _is.getType<_iqy746v1.RecoveryActivity>,
          _is.getType<_iox65pzp.RecoveryActivityDto>,
          _is.getType<_iet0ps63.RecoveryActivityEvidence>,
          _is.getType<_iderlv2t.RecoveryActivityStatus>,
          _is.getType<_ieg4v9jd.RecoveryActivityType>,
          _is.getType<_iuiu01y5.RecoveryErrorReason>,
          _is.getType<_i9ymesvc.RecoveryException>,
          _is.getType<_imkhz9gq.RecoveryPlan>,
          _is.getType<_ij8ppnct.RecoveryPlanDetailDto>,
          _is.getType<_i99cjf3m.RecoveryPlanStatus>,
          _is.getType<_iuu4yot2.RecoveryPlanSummaryDto>,
          _is.getType<_ier3q1yk.RecoveryProgressDto>,
          _is.getType<_i6vyml3j.StudentStudyBudgetDto>,
          _is.getType<_iy2h8688.TeacherActivityOverrideRequest>,
          _is.getType<_iift43pd.TeacherCohortRecoveryPlanItemDto>,
          _is.getType<_i2skjfzi.TeacherPlanNoteRequest>,
          _is.getType<_i6hkpnkb.TeacherRecoverySummaryDto>,
          _is.getType<_iny6rl74.UpdateRecoveryTaskRequest>,
          _is.getType<_isozjkv8.PaginatedTeacherStudentsDto>,
          _is.getType<_ioa15ewl.TeacherAnalyticsErrorReason>,
          _is.getType<_iajcjm52.TeacherAnalyticsException>,
          _is.getType<_i47y743f.TeacherAssessmentAnalyticsDto>,
          _is.getType<_iigmxx38.TeacherConceptAnalyticsDto>,
          _is.getType<_ipj5uwh4.TeacherCourseAnalyticsDto>,
          _is.getType<_i276uiim.TeacherDashboardDto>,
          _is.getType<_i65b33t6.TeacherImprovementAnalyticsDto>,
          _is.getType<_i8enarw1.TeacherStudentDetailDto>,
          _is.getType<_i4f4p3cb.TeacherStudentRowDto>,
          _is.getType<_iiy5fmx3.Assessment?>,
          _is.getType<_iclu3dkg.AssessmentAttempt?>,
          _is.getType<_iw3dq9zb.AssessmentErrorReason?>,
          _is.getType<_it5nsc11.AssessmentException?>,
          _is.getType<_i2f22ew0.AssessmentGenerationConfig?>,
          _is.getType<_i1om7b3r.AssessmentQuestion?>,
          _is.getType<_if9yfd0s.AssessmentStatus?>,
          _is.getType<_ir4c8tyt.AssessmentSummaryDto?>,
          _is.getType<_i7fio9nv.AssessmentType?>,
          _is.getType<_ijz8ddgv.AttemptAnswer?>,
          _is.getType<_ie9zz31e.AttemptResultDto?>,
          _is.getType<_ime1wqxp.AttemptSessionDto?>,
          _is.getType<_iytmljcm.AttemptStatus?>,
          _is.getType<_ixti8zzg.AttemptSummaryDto?>,
          _is.getType<_iptp22ci.GradedAnswerDto?>,
          _is.getType<_iw269xg0.GradingStatus?>,
          _is.getType<_i9qay5fk.Question?>,
          _is.getType<_iumw7lsz.QuestionOption?>,
          _is.getType<_if81j4yg.QuestionType?>,
          _is.getType<_i7lkicla.SaveAnswerRequest?>,
          _is.getType<_icnfo8ar.SavedAnswerDto?>,
          _is.getType<_i4susujs.StudentAssessmentDto?>,
          _is.getType<_i9vhnns0.StudentQuestionDto?>,
          _is.getType<_i4gsj746.StudentQuestionOptionDto?>,
          _is.getType<_ifqr3v4l.TeacherAssessmentDetailDto?>,
          _is.getType<_iibd0sxa.TeacherQuestionDto?>,
          _is.getType<_i637aucf.TeacherQuestionOptionDto?>,
          _is.getType<_iqmamw72.AppRole?>,
          _is.getType<_im7oiih1.AppUser?>,
          _is.getType<_ikxs84tj.AuditLog?>,
          _is.getType<_ibowb1g8.TeacherInvite?>,
          _is.getType<_i5q9gf3p.TeacherInviteAcceptanceDto?>,
          _is.getType<_inv5u5ki.TeacherInviteErrorReason?>,
          _is.getType<_io9k8gv3.TeacherInviteException?>,
          _is.getType<_ipjkiofy.TeacherInviteIssueResultDto?>,
          _is.getType<_iojn8553.TeacherInviteStatus?>,
          _is.getType<_i59dku0x.TeacherInviteSummaryDto?>,
          _is.getType<_itrsxcka.AiJob?>,
          _is.getType<_iqvs9cgv.AiJobDto?>,
          _is.getType<_i81a1c5j.AiJobStatus?>,
          _is.getType<_i0a1zl0c.AiUsageLedger?>,
          _is.getType<_i3agvwpm.Concept?>,
          _is.getType<_i8vvg7r5.ConceptDto?>,
          _is.getType<_i6gxd1ah.ConceptErrorReason?>,
          _is.getType<_iwtetehz.ConceptException?>,
          _is.getType<_i4325ict.ConceptGraphDto?>,
          _is.getType<_iij7jxlx.ConceptPrerequisite?>,
          _is.getType<_ietp8xso.ConceptPrerequisiteEdgeDto?>,
          _is.getType<_i910q4f4.ConceptReviewRequest?>,
          _is.getType<_i3e9kz02.ConceptSourceRefDto?>,
          _is.getType<_i5n9xs4b.ConceptSourceReference?>,
          _is.getType<_ibmze91u.ConceptStatus?>,
          _is.getType<_iovql1xu.DifficultyLevel?>,
          _is.getType<_imxyezco.Course?>,
          _is.getType<_iuijhtna.CourseCatalogItemDto?>,
          _is.getType<_irbyrwct.CourseDetailDto?>,
          _is.getType<_i74gf0zt.CourseEnrollment?>,
          _is.getType<_iy4l7uu8.CourseErrorReason?>,
          _is.getType<_iprl2rlu.CourseException?>,
          _is.getType<_iykuo6mr.CourseRequest?>,
          _is.getType<_ia7nyq7e.EnrolledCourseSummaryDto?>,
          _is.getType<_ih5yox61.EnrollmentDto?>,
          _is.getType<_itq1p8lk.EnrollmentStatus?>,
          _is.getType<_ifxmstrh.Subject?>,
          _is.getType<_izh658qz.SubjectDto?>,
          _is.getType<_i7nhprtn.SubjectRequest?>,
          _is.getType<_ix8x3p4s.TeacherCourseSummaryDto?>,
          _is.getType<_iqk03zbk.AssessmentScheduleStatus?>,
          _is.getType<_ig9kalt5.DashboardErrorReason?>,
          _is.getType<_i2k2r1kg.DashboardException?>,
          _is.getType<_iamxozg5.LearningActivity?>,
          _is.getType<_i4dix5dq.LearningActivityDto?>,
          _is.getType<_ikpq7mdx.LearningActivityType?>,
          _is.getType<_inbx9fvb.LearningOverviewMetricsDto?>,
          _is.getType<_iowl8cus.PaginatedActivitiesDto?>,
          _is.getType<_ik6pfex9.ProgressTrendPointDto?>,
          _is.getType<_icoo0upr.RecommendationPriority?>,
          _is.getType<_igpy2bks.RecommendedActivityDto?>,
          _is.getType<_iltenmaw.RecommendedActivityKind?>,
          _is.getType<_irtdcjzk.StudentDashboardDto?>,
          _is.getType<_ie4doe03.UpcomingAssessmentDto?>,
          _is.getType<_irtmexvu.WeakConceptItemDto?>,
          _is.getType<_ic09kbk7.DiagnosisErrorReason?>,
          _is.getType<_ilk6kymd.DiagnosisException?>,
          _is.getType<_i8ch5yox.DiagnosisSummaryDto?>,
          _is.getType<_iwb8ug8h.GapEvidenceType?>,
          _is.getType<_iieq5yjw.GapSeverity?>,
          _is.getType<_ieultaxp.GapStatus?>,
          _is.getType<_icdwbzm9.KnowledgeGap?>,
          _is.getType<_iueen71m.KnowledgeGapDto?>,
          _is.getType<_ikopb5z6.KnowledgeGapEvidence?>,
          _is.getType<_ic3felaj.KnowledgeGapEvidenceDto?>,
          _is.getType<_ijpp2w9f.KnowledgeGapRelationship?>,
          _is.getType<_iximk9ms.PrerequisiteGapLinkDto?>,
          _is.getType<_ixow1iu4.TeacherConceptGapStatDto?>,
          _is.getType<_ikt51usp.TeacherCourseGapSummaryDto?>,
          _is.getType<_ie7rwf01.CourseDocument?>,
          _is.getType<_imodvbdx.CourseDocumentDto?>,
          _is.getType<_ikjplifs.DocumentChunk?>,
          _is.getType<_it4ng9cm.DocumentDownloadUrlDto?>,
          _is.getType<_insa7xzl.DocumentErrorReason?>,
          _is.getType<_i35in0ti.DocumentException?>,
          _is.getType<_ir72qft0.DocumentStatus?>,
          _is.getType<_i5afs3up.DocumentStatusDto?>,
          _is.getType<_iruds8cw.DocumentUploadTicketDto?>,
          _is.getType<_innw3y6z.ConceptExtractionFutureCallExtractForJobModel?>,
          _is.getType<_ilb7y3p2.PdfIngestionFutureCallProcessDocumentModel?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_iwiuy48v.MasteryBand?>,
          _is.getType<_ia72u10n.MasteryEvidenceInput?>,
          _is.getType<_ium0pwmw.MasterySnapshot?>,
          _is.getType<_i8dhwgez.CurrentUserState?>,
          _is.getType<_i038fbqq.ProfileErrorReason?>,
          _is.getType<_iv98knmr.ProfileException?>,
          _is.getType<_ikrs0b0p.StudentProfile?>,
          _is.getType<_is801upg.StudentProfileDto?>,
          _is.getType<_itruxixi.StudentProfileRequest?>,
          _is.getType<_iwcb7vqi.ConceptImprovementDto?>,
          _is.getType<_ipu7wgsx.CourseImprovementSummaryDto?>,
          _is.getType<_infabbk1.ImprovementCategory?>,
          _is.getType<_iircr373.ImprovementSnapshot?>,
          _is.getType<_ipo7b67k.ImprovementTrendDto?>,
          _is.getType<_iy9r1gxw.ReassessmentConcept?>,
          _is.getType<_iub7fv0m.ReassessmentDetailDto?>,
          _is.getType<_is4pk8ua.ReassessmentErrorReason?>,
          _is.getType<_iyvldmjk.ReassessmentException?>,
          _is.getType<_isq4i3hq.ReassessmentSession?>,
          _is.getType<_ihvzya19.ReassessmentStatus?>,
          _is.getType<_ihjq46oo.ReassessmentSummaryDto?>,
          _is.getType<_i4ci5lk9.StudentImprovementHistoryDto?>,
          _is.getType<_i6hjwpja.AssignInterventionRequest?>,
          _is.getType<_iodlc1nw.PaginatedTeacherRecoveryPlansDto?>,
          _is.getType<_iqy746v1.RecoveryActivity?>,
          _is.getType<_iox65pzp.RecoveryActivityDto?>,
          _is.getType<_iet0ps63.RecoveryActivityEvidence?>,
          _is.getType<_iderlv2t.RecoveryActivityStatus?>,
          _is.getType<_ieg4v9jd.RecoveryActivityType?>,
          _is.getType<_iuiu01y5.RecoveryErrorReason?>,
          _is.getType<_i9ymesvc.RecoveryException?>,
          _is.getType<_imkhz9gq.RecoveryPlan?>,
          _is.getType<_ij8ppnct.RecoveryPlanDetailDto?>,
          _is.getType<_i99cjf3m.RecoveryPlanStatus?>,
          _is.getType<_iuu4yot2.RecoveryPlanSummaryDto?>,
          _is.getType<_ier3q1yk.RecoveryProgressDto?>,
          _is.getType<_i6vyml3j.StudentStudyBudgetDto?>,
          _is.getType<_iy2h8688.TeacherActivityOverrideRequest?>,
          _is.getType<_iift43pd.TeacherCohortRecoveryPlanItemDto?>,
          _is.getType<_i2skjfzi.TeacherPlanNoteRequest?>,
          _is.getType<_i6hkpnkb.TeacherRecoverySummaryDto?>,
          _is.getType<_iny6rl74.UpdateRecoveryTaskRequest?>,
          _is.getType<_isozjkv8.PaginatedTeacherStudentsDto?>,
          _is.getType<_ioa15ewl.TeacherAnalyticsErrorReason?>,
          _is.getType<_iajcjm52.TeacherAnalyticsException?>,
          _is.getType<_i47y743f.TeacherAssessmentAnalyticsDto?>,
          _is.getType<_iigmxx38.TeacherConceptAnalyticsDto?>,
          _is.getType<_ipj5uwh4.TeacherCourseAnalyticsDto?>,
          _is.getType<_i276uiim.TeacherDashboardDto?>,
          _is.getType<_i65b33t6.TeacherImprovementAnalyticsDto?>,
          _is.getType<_i8enarw1.TeacherStudentDetailDto?>,
          _is.getType<_i4f4p3cb.TeacherStudentRowDto?>,
          _is.getType<List<String>>,
          _is.getType<List<String>?>,
          _is.getType<List<_iptp22ci.GradedAnswerDto>>,
          _is.getType<List<_icnfo8ar.SavedAnswerDto>>,
          _is.getType<List<_i9vhnns0.StudentQuestionDto>>,
          _is.getType<List<_i4gsj746.StudentQuestionOptionDto>>,
          _is.getType<List<_iibd0sxa.TeacherQuestionDto>>,
          _is.getType<List<_i637aucf.TeacherQuestionOptionDto>>,
          _is.getType<List<_i3e9kz02.ConceptSourceRefDto>>,
          _is.getType<List<_i8vvg7r5.ConceptDto>>,
          _is.getType<List<_ietp8xso.ConceptPrerequisiteEdgeDto>>,
          _is.getType<Map<String, int>>,
          _is.getType<List<_i4dix5dq.LearningActivityDto>>,
          _is.getType<List<_ia7nyq7e.EnrolledCourseSummaryDto>>,
          _is.getType<List<_ie4doe03.UpcomingAssessmentDto>>,
          _is.getType<List<_irtmexvu.WeakConceptItemDto>>,
          _is.getType<List<_igpy2bks.RecommendedActivityDto>>,
          _is.getType<List<_ik6pfex9.ProgressTrendPointDto>>,
          _is.getType<List<_iximk9ms.PrerequisiteGapLinkDto>>,
          _is.getType<List<_ic3felaj.KnowledgeGapEvidenceDto>>,
          _is.getType<List<_ixow1iu4.TeacherConceptGapStatDto>>,
          _is.getType<List<_iwcb7vqi.ConceptImprovementDto>>,
          _is.getType<List<_ihjq46oo.ReassessmentSummaryDto>>,
          _is.getType<List<_iift43pd.TeacherCohortRecoveryPlanItemDto>>,
          _is.getType<List<_iox65pzp.RecoveryActivityDto>>,
          _is.getType<List<_i4f4p3cb.TeacherStudentRowDto>>,
          _is.getType<List<_ix8x3p4s.TeacherCourseSummaryDto>>,
          _is.getType<List<_ixti8zzg.AttemptSummaryDto>>,
          _is.getType<List<_iueen71m.KnowledgeGapDto>>,
          _is.getType<List<_iuu4yot2.RecoveryPlanSummaryDto>>,
          _is.getType<List<_ipt0u0xy.AssessmentSummaryDto>>,
          _is.getType<List<_ivwmavgt.AttemptSummaryDto>>,
          _is.getType<List<_iiygzutv.ConceptDto>>,
          _is.getType<List<_iaynd7qy.CourseCatalogItemDto>>,
          _is.getType<List<_iscthxpk.EnrolledCourseSummaryDto>>,
          _is.getType<List<_ifrmov9i.TeacherCourseSummaryDto>>,
          _is.getType<List<_i8hlkcxf.SubjectDto>>,
          _is.getType<List<_i3i8bec4.EnrollmentDto>>,
          _is.getType<List<_ioh9opg1.ProgressTrendPointDto>>,
          _is.getType<List<_iwqryqzx.WeakConceptItemDto>>,
          _is.getType<List<_i0ngc9ia.UpcomingAssessmentDto>>,
          _is.getType<List<_iqslcqi9.KnowledgeGapDto>>,
          _is.getType<List<_irf8n75z.CourseDocumentDto>>,
          _is.getType<List<_irq9h1aq.ReassessmentSummaryDto>>,
          _is.getType<List<_i3h6m9x0.ImprovementTrendDto>>,
          _is.getType<List<_iaf1pw9b.RecoveryPlanSummaryDto>>,
          _is.getType<List<_iv398enh.TeacherConceptAnalyticsDto>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'Assessment',
          'AssessmentAttempt',
          'AssessmentErrorReason',
          'AssessmentException',
          'AssessmentGenerationConfig',
          'AssessmentQuestion',
          'AssessmentStatus',
          'AssessmentSummaryDto',
          'AssessmentType',
          'AttemptAnswer',
          'AttemptResultDto',
          'AttemptSessionDto',
          'AttemptStatus',
          'AttemptSummaryDto',
          'GradedAnswerDto',
          'GradingStatus',
          'Question',
          'QuestionOption',
          'QuestionType',
          'SaveAnswerRequest',
          'SavedAnswerDto',
          'StudentAssessmentDto',
          'StudentQuestionDto',
          'StudentQuestionOptionDto',
          'TeacherAssessmentDetailDto',
          'TeacherQuestionDto',
          'TeacherQuestionOptionDto',
          'AppRole',
          'AppUser',
          'AuditLog',
          'TeacherInvite',
          'TeacherInviteAcceptanceDto',
          'TeacherInviteErrorReason',
          'TeacherInviteException',
          'TeacherInviteIssueResultDto',
          'TeacherInviteStatus',
          'TeacherInviteSummaryDto',
          'AiJob',
          'AiJobDto',
          'AiJobStatus',
          'AiUsageLedger',
          'Concept',
          'ConceptDto',
          'ConceptErrorReason',
          'ConceptException',
          'ConceptGraphDto',
          'ConceptPrerequisite',
          'ConceptPrerequisiteEdgeDto',
          'ConceptReviewRequest',
          'ConceptSourceRefDto',
          'ConceptSourceReference',
          'ConceptStatus',
          'DifficultyLevel',
          'Course',
          'CourseCatalogItemDto',
          'CourseDetailDto',
          'CourseEnrollment',
          'CourseErrorReason',
          'CourseException',
          'CourseRequest',
          'EnrolledCourseSummaryDto',
          'EnrollmentDto',
          'EnrollmentStatus',
          'Subject',
          'SubjectDto',
          'SubjectRequest',
          'TeacherCourseSummaryDto',
          'AssessmentScheduleStatus',
          'DashboardErrorReason',
          'DashboardException',
          'LearningActivity',
          'LearningActivityDto',
          'LearningActivityType',
          'LearningOverviewMetricsDto',
          'PaginatedActivitiesDto',
          'ProgressTrendPointDto',
          'RecommendationPriority',
          'RecommendedActivityDto',
          'RecommendedActivityKind',
          'StudentDashboardDto',
          'UpcomingAssessmentDto',
          'WeakConceptItemDto',
          'DiagnosisErrorReason',
          'DiagnosisException',
          'DiagnosisSummaryDto',
          'GapEvidenceType',
          'GapSeverity',
          'GapStatus',
          'KnowledgeGap',
          'KnowledgeGapDto',
          'KnowledgeGapEvidence',
          'KnowledgeGapEvidenceDto',
          'KnowledgeGapRelationship',
          'PrerequisiteGapLinkDto',
          'TeacherConceptGapStatDto',
          'TeacherCourseGapSummaryDto',
          'CourseDocument',
          'CourseDocumentDto',
          'DocumentChunk',
          'DocumentDownloadUrlDto',
          'DocumentErrorReason',
          'DocumentException',
          'DocumentStatus',
          'DocumentStatusDto',
          'DocumentUploadTicketDto',
          'ConceptExtractionFutureCallExtractForJobModel',
          'PdfIngestionFutureCallProcessDocumentModel',
          'Greeting',
          'MasteryBand',
          'MasteryEvidenceInput',
          'MasterySnapshot',
          'CurrentUserState',
          'ProfileErrorReason',
          'ProfileException',
          'StudentProfile',
          'StudentProfileDto',
          'StudentProfileRequest',
          'ConceptImprovementDto',
          'CourseImprovementSummaryDto',
          'ImprovementCategory',
          'ImprovementSnapshot',
          'ImprovementTrendDto',
          'ReassessmentConcept',
          'ReassessmentDetailDto',
          'ReassessmentErrorReason',
          'ReassessmentException',
          'ReassessmentSession',
          'ReassessmentStatus',
          'ReassessmentSummaryDto',
          'StudentImprovementHistoryDto',
          'AssignInterventionRequest',
          'PaginatedTeacherRecoveryPlansDto',
          'RecoveryActivity',
          'RecoveryActivityDto',
          'RecoveryActivityEvidence',
          'RecoveryActivityStatus',
          'RecoveryActivityType',
          'RecoveryErrorReason',
          'RecoveryException',
          'RecoveryPlan',
          'RecoveryPlanDetailDto',
          'RecoveryPlanStatus',
          'RecoveryPlanSummaryDto',
          'RecoveryProgressDto',
          'StudentStudyBudgetDto',
          'TeacherActivityOverrideRequest',
          'TeacherCohortRecoveryPlanItemDto',
          'TeacherPlanNoteRequest',
          'TeacherRecoverySummaryDto',
          'UpdateRecoveryTaskRequest',
          'PaginatedTeacherStudentsDto',
          'TeacherAnalyticsErrorReason',
          'TeacherAnalyticsException',
          'TeacherAssessmentAnalyticsDto',
          'TeacherConceptAnalyticsDto',
          'TeacherCourseAnalyticsDto',
          'TeacherDashboardDto',
          'TeacherImprovementAnalyticsDto',
          'TeacherStudentDetailDto',
          'TeacherStudentRowDto',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'ai_job',
      dartName: 'AiJob',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'courseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'documentId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'jobType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'idempotencyKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AiJobStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'attemptCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'errorCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'errorMessage',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ai_job_fk_0',
          columns: ['courseId'],
          referenceTable: 'course',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ai_job_fk_1',
          columns: ['documentId'],
          referenceTable: 'course_document',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ai_job_idempotency_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'idempotencyKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ai_job_course_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ai_usage_ledger',
      dartName: 'AiUsageLedger',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'provider',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'modelName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'operationType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'promptVersion',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'inputTokens',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'outputTokens',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'latencyMs',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'succeeded',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'errorCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ai_usage_ledger_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'app_user',
      dartName: 'AppUser',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AppRole',
          columnDefault: '\'student\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'app_user_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'app_user_auth_user_id_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'assessment',
      dartName: 'Assessment',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'courseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'subjectId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'teacherAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AssessmentType',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AssessmentStatus',
          columnDefault: '\'draft\'',
        ),
        _isp.ColumnDefinition(
          name: 'totalMarks',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'timeLimitMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'dueAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'questionCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'publishedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'assessment_fk_0',
          columns: ['courseId'],
          referenceTable: 'course',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'assessment_fk_1',
          columns: ['subjectId'],
          referenceTable: 'subject',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'assessment_fk_2',
          columns: ['teacherAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'assessment_course_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'assessment_course_type_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'type',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'assessment_attempt',
      dartName: 'AssessmentAttempt',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'assessmentId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'studentAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AttemptStatus',
          columnDefault: '\'inProgress\'',
        ),
        _isp.ColumnDefinition(
          name: 'gradingStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:GradingStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'submittedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'totalEarnedMarks',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'totalMaxMarks',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'percentageScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'assessment_attempt_fk_0',
          columns: ['assessmentId'],
          referenceTable: 'assessment',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'assessment_attempt_fk_1',
          columns: ['studentAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'assessment_attempt_assessment_student_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'assessmentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'assessment_attempt_student_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'assessment_question',
      dartName: 'AssessmentQuestion',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'assessmentId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'questionId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'questionOrder',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'marks',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '1.0',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'assessment_question_fk_0',
          columns: ['assessmentId'],
          referenceTable: 'assessment',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'assessment_question_fk_1',
          columns: ['questionId'],
          referenceTable: 'question',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'assessment_question_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'assessmentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'questionId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'assessment_question_order_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'assessmentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'questionOrder',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'attempt_answer',
      dartName: 'AttemptAnswer',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'attemptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'questionId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'selectedOptionId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'selectedBoolean',
          columnType: _isp.ColumnType.boolean,
          isNullable: true,
          dartType: 'bool?',
        ),
        _isp.ColumnDefinition(
          name: 'answeredAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'isCorrect',
          columnType: _isp.ColumnType.boolean,
          isNullable: true,
          dartType: 'bool?',
        ),
        _isp.ColumnDefinition(
          name: 'awardedMarks',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'evaluatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'attempt_answer_fk_0',
          columns: ['attemptId'],
          referenceTable: 'assessment_attempt',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'attempt_answer_fk_1',
          columns: ['questionId'],
          referenceTable: 'question',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'attempt_answer_fk_2',
          columns: ['selectedOptionId'],
          referenceTable: 'question_option',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'attempt_answer_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'attemptId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'questionId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'audit_log',
      dartName: 'AuditLog',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'actorAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'actorSource',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'action',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'targetEntity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'targetId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'outcome',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'audit_log_target_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'targetEntity',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'targetId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'audit_log_action_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'action',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'concept',
      dartName: 'Concept',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'courseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'sourceDocumentId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'normalizedName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'slug',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'difficulty',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:DifficultyLevel',
          columnDefault: '\'medium\'',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ConceptStatus',
          columnDefault: '\'draft\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdByAi',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'modelName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'promptVersion',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'concept_fk_0',
          columns: ['courseId'],
          referenceTable: 'course',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'concept_fk_1',
          columns: ['sourceDocumentId'],
          referenceTable: 'course_document',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'concept_course_slug_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slug',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'concept_course_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'concept_prerequisite',
      dartName: 'ConceptPrerequisite',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'courseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'conceptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'prerequisiteConceptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'rationale',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdByAi',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'concept_prerequisite_fk_0',
          columns: ['courseId'],
          referenceTable: 'course',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'concept_prerequisite_fk_1',
          columns: ['conceptId'],
          referenceTable: 'concept',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'concept_prerequisite_fk_2',
          columns: ['prerequisiteConceptId'],
          referenceTable: 'concept',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'concept_prereq_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'conceptId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'prerequisiteConceptId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'concept_prereq_course_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'concept_source_reference',
      dartName: 'ConceptSourceReference',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'conceptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'documentId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'chunkId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'pageNumber',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'excerpt',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'concept_source_reference_fk_0',
          columns: ['conceptId'],
          referenceTable: 'concept',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'concept_source_reference_fk_1',
          columns: ['documentId'],
          referenceTable: 'course_document',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'concept_source_reference_fk_2',
          columns: ['chunkId'],
          referenceTable: 'document_chunk',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'concept_source_ref_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'conceptId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'chunkId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'concept_source_ref_doc_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'documentId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'course',
      dartName: 'Course',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'instructorAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'instructorDisplayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isPublished',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'course_fk_0',
          columns: ['instructorAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'course_code_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'course_instructor_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'instructorAuthUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'course_published_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isPublished',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'course_document',
      dartName: 'CourseDocument',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'courseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'subjectId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'uploadedByAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'originalFileName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'storagePath',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'mimeType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'fileSizeBytes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sha256Hex',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pageCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:DocumentStatus',
          columnDefault: '\'pendingUpload\'',
        ),
        _isp.ColumnDefinition(
          name: 'errorCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'errorMessage',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'processingAttempts',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'course_document_fk_0',
          columns: ['courseId'],
          referenceTable: 'course',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'course_document_fk_1',
          columns: ['subjectId'],
          referenceTable: 'subject',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'course_document_fk_2',
          columns: ['uploadedByAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'course_document_storage_path_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storagePath',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'course_document_course_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'course_document_course_sha256_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sha256Hex',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'course_enrollment',
      dartName: 'CourseEnrollment',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'courseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'studentAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:EnrollmentStatus',
          columnDefault: '\'active\'',
        ),
        _isp.ColumnDefinition(
          name: 'enrolledAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'course_enrollment_fk_0',
          columns: ['courseId'],
          referenceTable: 'course',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'course_enrollment_fk_1',
          columns: ['studentAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'course_enrollment_course_student_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'course_enrollment_student_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'course_enrollment_course_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'document_chunk',
      dartName: 'DocumentChunk',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'documentId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'courseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'chunkIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'startPage',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'endPage',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'extractedText',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'document_chunk_fk_0',
          columns: ['documentId'],
          referenceTable: 'course_document',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'document_chunk_fk_1',
          columns: ['courseId'],
          referenceTable: 'course',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'document_chunk_doc_index_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'documentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'chunkIndex',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'document_chunk_course_doc_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'documentId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'improvement_snapshot',
      dartName: 'ImprovementSnapshot',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'studentAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'courseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'conceptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'reassessmentSessionId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'baselineSnapshotId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'reassessmentSnapshotId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'baselineMasteryPercent',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'reassessmentMasteryPercent',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'improvementDelta',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'baselineBand',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MasteryBand',
        ),
        _isp.ColumnDefinition(
          name: 'reassessmentBand',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MasteryBand',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ImprovementCategory',
        ),
        _isp.ColumnDefinition(
          name: 'algorithmVersion',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'computedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'improvement_snapshot_fk_0',
          columns: ['studentAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'improvement_snapshot_fk_1',
          columns: ['courseId'],
          referenceTable: 'course',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'improvement_snapshot_fk_2',
          columns: ['conceptId'],
          referenceTable: 'concept',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'improvement_snapshot_fk_3',
          columns: ['reassessmentSessionId'],
          referenceTable: 'reassessment_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'improvement_snapshot_fk_4',
          columns: ['baselineSnapshotId'],
          referenceTable: 'mastery_snapshot',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'improvement_snapshot_fk_5',
          columns: ['reassessmentSnapshotId'],
          referenceTable: 'mastery_snapshot',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'improvement_snapshot_session_concept_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'reassessmentSessionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'conceptId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'improvement_snapshot_student_course_time_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'computedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'improvement_snapshot_student_concept_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'conceptId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'knowledge_gap',
      dartName: 'KnowledgeGap',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'studentAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'courseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'conceptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'masteryPercent',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'confidence',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'band',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MasteryBand',
        ),
        _isp.ColumnDefinition(
          name: 'severity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:GapSeverity',
        ),
        _isp.ColumnDefinition(
          name: 'diagnosisReason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isPrerequisiteRelated',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'isUnassessed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:GapStatus',
          columnDefault: '\'active\'',
        ),
        _isp.ColumnDefinition(
          name: 'evidenceCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'algorithmVersion',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'knowledge_gap_fk_0',
          columns: ['studentAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'knowledge_gap_fk_1',
          columns: ['courseId'],
          referenceTable: 'course',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'knowledge_gap_fk_2',
          columns: ['conceptId'],
          referenceTable: 'concept',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'knowledge_gap_student_course_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'knowledge_gap_student_concept_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'conceptId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'knowledge_gap_course_concept_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'conceptId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'knowledge_gap_evidence',
      dartName: 'KnowledgeGapEvidence',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'knowledgeGapId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'masterySnapshotId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'relatedAttemptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'conceptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'evidenceType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:GapEvidenceType',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'evidenceTimestamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'knowledge_gap_evidence_fk_0',
          columns: ['knowledgeGapId'],
          referenceTable: 'knowledge_gap',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'knowledge_gap_evidence_fk_1',
          columns: ['masterySnapshotId'],
          referenceTable: 'mastery_snapshot',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'knowledge_gap_evidence_fk_2',
          columns: ['relatedAttemptId'],
          referenceTable: 'assessment_attempt',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'knowledge_gap_evidence_fk_3',
          columns: ['conceptId'],
          referenceTable: 'concept',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'knowledge_gap_evidence_gap_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'knowledgeGapId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'knowledge_gap_relationship',
      dartName: 'KnowledgeGapRelationship',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'knowledgeGapId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'prerequisiteConceptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'dependentConceptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'prerequisiteEdgeId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'prerequisiteBand',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MasteryBand',
        ),
        _isp.ColumnDefinition(
          name: 'isDirect',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'knowledge_gap_relationship_fk_0',
          columns: ['knowledgeGapId'],
          referenceTable: 'knowledge_gap',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'knowledge_gap_relationship_fk_1',
          columns: ['prerequisiteConceptId'],
          referenceTable: 'concept',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'knowledge_gap_relationship_fk_2',
          columns: ['dependentConceptId'],
          referenceTable: 'concept',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'knowledge_gap_relationship_fk_3',
          columns: ['prerequisiteEdgeId'],
          referenceTable: 'concept_prerequisite',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'knowledge_gap_rel_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'knowledgeGapId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'prerequisiteConceptId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'dependentConceptId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'learning_activity',
      dartName: 'LearningActivity',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'studentAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'courseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:LearningActivityType',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'courseCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'outcomeSummary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'occurredAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'sourceEntityType',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceEntityId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'learning_activity_fk_0',
          columns: ['studentAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'learning_activity_fk_1',
          columns: ['courseId'],
          referenceTable: 'course',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'learning_activity_student_occurred_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'occurredAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'learning_activity_student_course_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'mastery_evidence_input',
      dartName: 'MasteryEvidenceInput',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'snapshotId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'attemptAnswerId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'attemptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'questionId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'normalizedScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'difficultyWeight',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'assessmentTypeWeight',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'recencyWeight',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'finalWeight',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'evidenceTimestamp',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'mastery_evidence_input_fk_0',
          columns: ['snapshotId'],
          referenceTable: 'mastery_snapshot',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'mastery_evidence_input_fk_1',
          columns: ['attemptAnswerId'],
          referenceTable: 'attempt_answer',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'mastery_evidence_input_fk_2',
          columns: ['attemptId'],
          referenceTable: 'assessment_attempt',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'mastery_evidence_input_fk_3',
          columns: ['questionId'],
          referenceTable: 'question',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'mastery_evidence_snapshot_answer_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'snapshotId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'attemptAnswerId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'mastery_snapshot',
      dartName: 'MasterySnapshot',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'studentAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'courseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'conceptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'masteryPercent',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'confidence',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'band',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MasteryBand',
        ),
        _isp.ColumnDefinition(
          name: 'evidenceCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'totalEvidenceWeight',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'formulaVersion',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isLatest',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'computedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'mastery_snapshot_fk_0',
          columns: ['studentAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'mastery_snapshot_fk_1',
          columns: ['courseId'],
          referenceTable: 'course',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'mastery_snapshot_fk_2',
          columns: ['conceptId'],
          referenceTable: 'concept',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'mastery_snapshot_student_course_latest_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isLatest',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'mastery_snapshot_student_concept_time_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'conceptId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'computedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'question',
      dartName: 'Question',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'courseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'conceptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceChunkId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceDocumentId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'sourcePageNumber',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:QuestionType',
        ),
        _isp.ColumnDefinition(
          name: 'questionText',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'difficulty',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:DifficultyLevel',
          columnDefault: '\'medium\'',
        ),
        _isp.ColumnDefinition(
          name: 'marks',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '1.0',
        ),
        _isp.ColumnDefinition(
          name: 'correctBooleanAnswer',
          columnType: _isp.ColumnType.boolean,
          isNullable: true,
          dartType: 'bool?',
        ),
        _isp.ColumnDefinition(
          name: 'explanation',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'fingerprint',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdByAi',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'modelName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'promptVersion',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'question_fk_0',
          columns: ['courseId'],
          referenceTable: 'course',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'question_fk_1',
          columns: ['conceptId'],
          referenceTable: 'concept',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'question_fk_2',
          columns: ['sourceChunkId'],
          referenceTable: 'document_chunk',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'question_fk_3',
          columns: ['sourceDocumentId'],
          referenceTable: 'course_document',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'question_course_fingerprint_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'fingerprint',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'question_course_concept_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'conceptId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'question_option',
      dartName: 'QuestionOption',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'questionId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'optionText',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'optionOrder',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'isCorrect',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'question_option_fk_0',
          columns: ['questionId'],
          referenceTable: 'question',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'question_option_order_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'questionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'optionOrder',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'reassessment_concept',
      dartName: 'ReassessmentConcept',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'reassessmentSessionId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'conceptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'baselineSnapshotId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'reassessmentSnapshotId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'baselineMasteryPercent',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'targetOrder',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'reassessment_concept_fk_0',
          columns: ['reassessmentSessionId'],
          referenceTable: 'reassessment_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'reassessment_concept_fk_1',
          columns: ['conceptId'],
          referenceTable: 'concept',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'reassessment_concept_fk_2',
          columns: ['baselineSnapshotId'],
          referenceTable: 'mastery_snapshot',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'reassessment_concept_fk_3',
          columns: ['reassessmentSnapshotId'],
          referenceTable: 'mastery_snapshot',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'reassessment_concept_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'reassessmentSessionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'conceptId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'reassessment_session',
      dartName: 'ReassessmentSession',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'studentAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'courseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'recoveryPlanId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'assessmentId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'attemptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ReassessmentStatus',
          columnDefault: '\'available\'',
        ),
        _isp.ColumnDefinition(
          name: 'conceptSetFingerprint',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'planningVersion',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'submittedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'evaluatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'reassessment_session_fk_0',
          columns: ['studentAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'reassessment_session_fk_1',
          columns: ['courseId'],
          referenceTable: 'course',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'reassessment_session_fk_2',
          columns: ['recoveryPlanId'],
          referenceTable: 'recovery_plan',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'reassessment_session_fk_3',
          columns: ['assessmentId'],
          referenceTable: 'assessment',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'reassessment_session_fk_4',
          columns: ['attemptId'],
          referenceTable: 'assessment_attempt',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'reassessment_session_student_course_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'reassessment_session_student_fp_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'conceptSetFingerprint',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'recovery_activity',
      dartName: 'RecoveryActivity',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'recoveryPlanId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'knowledgeGapId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'conceptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'activityType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RecoveryActivityType',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'instructions',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'rationale',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'activityOrder',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'priority',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RecommendationPriority',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RecoveryActivityStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'relatedDocumentId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'relatedDocumentChunkId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'relatedAssessmentId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'pageReference',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'aiGeneratedGuidance',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'isPinned',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'isTeacherAssigned',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'assignedByTeacherAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'carriedFromActivityId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'teacherNote',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'teacherNoteUpdatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'preservationKey',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'recovery_activity_fk_0',
          columns: ['recoveryPlanId'],
          referenceTable: 'recovery_plan',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'recovery_activity_fk_1',
          columns: ['knowledgeGapId'],
          referenceTable: 'knowledge_gap',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'recovery_activity_fk_2',
          columns: ['conceptId'],
          referenceTable: 'concept',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'recovery_activity_fk_3',
          columns: ['relatedDocumentId'],
          referenceTable: 'course_document',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'recovery_activity_fk_4',
          columns: ['relatedDocumentChunkId'],
          referenceTable: 'document_chunk',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'recovery_activity_fk_5',
          columns: ['relatedAssessmentId'],
          referenceTable: 'assessment',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'recovery_activity_fk_6',
          columns: ['assignedByTeacherAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'recovery_activity_fk_7',
          columns: ['carriedFromActivityId'],
          referenceTable: 'recovery_activity',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'recovery_activity_plan_order_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recoveryPlanId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'activityOrder',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'recovery_activity_plan_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recoveryPlanId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'recovery_activity_plan_pinned_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recoveryPlanId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isPinned',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'recovery_activity_plan_preservation_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recoveryPlanId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'preservationKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'recovery_activity_evidence',
      dartName: 'RecoveryActivityEvidence',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'recoveryActivityId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'relatedDocumentId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'relatedDocumentChunkId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'relatedAssessmentId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'relatedAttemptId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'completionNote',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'recovery_activity_evidence_fk_0',
          columns: ['recoveryActivityId'],
          referenceTable: 'recovery_activity',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'recovery_activity_evidence_fk_1',
          columns: ['relatedDocumentId'],
          referenceTable: 'course_document',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'recovery_activity_evidence_fk_2',
          columns: ['relatedDocumentChunkId'],
          referenceTable: 'document_chunk',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'recovery_activity_evidence_fk_3',
          columns: ['relatedAssessmentId'],
          referenceTable: 'assessment',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'recovery_activity_evidence_fk_4',
          columns: ['relatedAttemptId'],
          referenceTable: 'assessment_attempt',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'recovery_activity_evidence_activity_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recoveryActivityId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'recovery_plan',
      dartName: 'RecoveryPlan',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'studentAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'courseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RecoveryPlanStatus',
          columnDefault: '\'active\'',
        ),
        _isp.ColumnDefinition(
          name: 'diagnosisVersion',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'diagnosisFingerprint',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'planGenerationVersion',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'aiEnriched',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'aiModelName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'aiPromptVersion',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'totalActivityCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'completedActivityCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'teacherNote',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'teacherNoteUpdatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'recovery_plan_fk_0',
          columns: ['studentAuthUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'recovery_plan_fk_1',
          columns: ['courseId'],
          referenceTable: 'course',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'recovery_plan_student_course_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'recovery_plan_student_course_fp_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentAuthUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'diagnosisFingerprint',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'student_profile',
      dartName: 'StudentProfile',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'institution',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'program',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'yearOfStudy',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'dailyStudyBudgetMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '60',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'student_profile_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'student_profile_auth_user_id_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'subject',
      dartName: 'Subject',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'courseId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'sortOrder',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'subject_fk_0',
          columns: ['courseId'],
          referenceTable: 'course',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'subject_course_code_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'subject_course_order_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sortOrder',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'teacher_invite',
      dartName: 'TeacherInvite',
      schema: 'public',
      module: 'learnpulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'tokenHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TeacherInviteStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'issuedByAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'issuedBySource',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'acceptedByAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'acceptedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'revokedByAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'revokedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'teacher_invite_token_hash_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'tokenHash',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'teacher_invite_email_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iiy5fmx3.Assessment) {
      return _iiy5fmx3.Assessment.fromJson(data) as T;
    }
    if (t == _iclu3dkg.AssessmentAttempt) {
      return _iclu3dkg.AssessmentAttempt.fromJson(data) as T;
    }
    if (t == _iw3dq9zb.AssessmentErrorReason) {
      return _iw3dq9zb.AssessmentErrorReason.fromJson(data) as T;
    }
    if (t == _it5nsc11.AssessmentException) {
      return _it5nsc11.AssessmentException.fromJson(data) as T;
    }
    if (t == _i2f22ew0.AssessmentGenerationConfig) {
      return _i2f22ew0.AssessmentGenerationConfig.fromJson(data) as T;
    }
    if (t == _i1om7b3r.AssessmentQuestion) {
      return _i1om7b3r.AssessmentQuestion.fromJson(data) as T;
    }
    if (t == _if9yfd0s.AssessmentStatus) {
      return _if9yfd0s.AssessmentStatus.fromJson(data) as T;
    }
    if (t == _ir4c8tyt.AssessmentSummaryDto) {
      return _ir4c8tyt.AssessmentSummaryDto.fromJson(data) as T;
    }
    if (t == _i7fio9nv.AssessmentType) {
      return _i7fio9nv.AssessmentType.fromJson(data) as T;
    }
    if (t == _ijz8ddgv.AttemptAnswer) {
      return _ijz8ddgv.AttemptAnswer.fromJson(data) as T;
    }
    if (t == _ie9zz31e.AttemptResultDto) {
      return _ie9zz31e.AttemptResultDto.fromJson(data) as T;
    }
    if (t == _ime1wqxp.AttemptSessionDto) {
      return _ime1wqxp.AttemptSessionDto.fromJson(data) as T;
    }
    if (t == _iytmljcm.AttemptStatus) {
      return _iytmljcm.AttemptStatus.fromJson(data) as T;
    }
    if (t == _ixti8zzg.AttemptSummaryDto) {
      return _ixti8zzg.AttemptSummaryDto.fromJson(data) as T;
    }
    if (t == _iptp22ci.GradedAnswerDto) {
      return _iptp22ci.GradedAnswerDto.fromJson(data) as T;
    }
    if (t == _iw269xg0.GradingStatus) {
      return _iw269xg0.GradingStatus.fromJson(data) as T;
    }
    if (t == _i9qay5fk.Question) {
      return _i9qay5fk.Question.fromJson(data) as T;
    }
    if (t == _iumw7lsz.QuestionOption) {
      return _iumw7lsz.QuestionOption.fromJson(data) as T;
    }
    if (t == _if81j4yg.QuestionType) {
      return _if81j4yg.QuestionType.fromJson(data) as T;
    }
    if (t == _i7lkicla.SaveAnswerRequest) {
      return _i7lkicla.SaveAnswerRequest.fromJson(data) as T;
    }
    if (t == _icnfo8ar.SavedAnswerDto) {
      return _icnfo8ar.SavedAnswerDto.fromJson(data) as T;
    }
    if (t == _i4susujs.StudentAssessmentDto) {
      return _i4susujs.StudentAssessmentDto.fromJson(data) as T;
    }
    if (t == _i9vhnns0.StudentQuestionDto) {
      return _i9vhnns0.StudentQuestionDto.fromJson(data) as T;
    }
    if (t == _i4gsj746.StudentQuestionOptionDto) {
      return _i4gsj746.StudentQuestionOptionDto.fromJson(data) as T;
    }
    if (t == _ifqr3v4l.TeacherAssessmentDetailDto) {
      return _ifqr3v4l.TeacherAssessmentDetailDto.fromJson(data) as T;
    }
    if (t == _iibd0sxa.TeacherQuestionDto) {
      return _iibd0sxa.TeacherQuestionDto.fromJson(data) as T;
    }
    if (t == _i637aucf.TeacherQuestionOptionDto) {
      return _i637aucf.TeacherQuestionOptionDto.fromJson(data) as T;
    }
    if (t == _iqmamw72.AppRole) {
      return _iqmamw72.AppRole.fromJson(data) as T;
    }
    if (t == _im7oiih1.AppUser) {
      return _im7oiih1.AppUser.fromJson(data) as T;
    }
    if (t == _ikxs84tj.AuditLog) {
      return _ikxs84tj.AuditLog.fromJson(data) as T;
    }
    if (t == _ibowb1g8.TeacherInvite) {
      return _ibowb1g8.TeacherInvite.fromJson(data) as T;
    }
    if (t == _i5q9gf3p.TeacherInviteAcceptanceDto) {
      return _i5q9gf3p.TeacherInviteAcceptanceDto.fromJson(data) as T;
    }
    if (t == _inv5u5ki.TeacherInviteErrorReason) {
      return _inv5u5ki.TeacherInviteErrorReason.fromJson(data) as T;
    }
    if (t == _io9k8gv3.TeacherInviteException) {
      return _io9k8gv3.TeacherInviteException.fromJson(data) as T;
    }
    if (t == _ipjkiofy.TeacherInviteIssueResultDto) {
      return _ipjkiofy.TeacherInviteIssueResultDto.fromJson(data) as T;
    }
    if (t == _iojn8553.TeacherInviteStatus) {
      return _iojn8553.TeacherInviteStatus.fromJson(data) as T;
    }
    if (t == _i59dku0x.TeacherInviteSummaryDto) {
      return _i59dku0x.TeacherInviteSummaryDto.fromJson(data) as T;
    }
    if (t == _itrsxcka.AiJob) {
      return _itrsxcka.AiJob.fromJson(data) as T;
    }
    if (t == _iqvs9cgv.AiJobDto) {
      return _iqvs9cgv.AiJobDto.fromJson(data) as T;
    }
    if (t == _i81a1c5j.AiJobStatus) {
      return _i81a1c5j.AiJobStatus.fromJson(data) as T;
    }
    if (t == _i0a1zl0c.AiUsageLedger) {
      return _i0a1zl0c.AiUsageLedger.fromJson(data) as T;
    }
    if (t == _i3agvwpm.Concept) {
      return _i3agvwpm.Concept.fromJson(data) as T;
    }
    if (t == _i8vvg7r5.ConceptDto) {
      return _i8vvg7r5.ConceptDto.fromJson(data) as T;
    }
    if (t == _i6gxd1ah.ConceptErrorReason) {
      return _i6gxd1ah.ConceptErrorReason.fromJson(data) as T;
    }
    if (t == _iwtetehz.ConceptException) {
      return _iwtetehz.ConceptException.fromJson(data) as T;
    }
    if (t == _i4325ict.ConceptGraphDto) {
      return _i4325ict.ConceptGraphDto.fromJson(data) as T;
    }
    if (t == _iij7jxlx.ConceptPrerequisite) {
      return _iij7jxlx.ConceptPrerequisite.fromJson(data) as T;
    }
    if (t == _ietp8xso.ConceptPrerequisiteEdgeDto) {
      return _ietp8xso.ConceptPrerequisiteEdgeDto.fromJson(data) as T;
    }
    if (t == _i910q4f4.ConceptReviewRequest) {
      return _i910q4f4.ConceptReviewRequest.fromJson(data) as T;
    }
    if (t == _i3e9kz02.ConceptSourceRefDto) {
      return _i3e9kz02.ConceptSourceRefDto.fromJson(data) as T;
    }
    if (t == _i5n9xs4b.ConceptSourceReference) {
      return _i5n9xs4b.ConceptSourceReference.fromJson(data) as T;
    }
    if (t == _ibmze91u.ConceptStatus) {
      return _ibmze91u.ConceptStatus.fromJson(data) as T;
    }
    if (t == _iovql1xu.DifficultyLevel) {
      return _iovql1xu.DifficultyLevel.fromJson(data) as T;
    }
    if (t == _imxyezco.Course) {
      return _imxyezco.Course.fromJson(data) as T;
    }
    if (t == _iuijhtna.CourseCatalogItemDto) {
      return _iuijhtna.CourseCatalogItemDto.fromJson(data) as T;
    }
    if (t == _irbyrwct.CourseDetailDto) {
      return _irbyrwct.CourseDetailDto.fromJson(data) as T;
    }
    if (t == _i74gf0zt.CourseEnrollment) {
      return _i74gf0zt.CourseEnrollment.fromJson(data) as T;
    }
    if (t == _iy4l7uu8.CourseErrorReason) {
      return _iy4l7uu8.CourseErrorReason.fromJson(data) as T;
    }
    if (t == _iprl2rlu.CourseException) {
      return _iprl2rlu.CourseException.fromJson(data) as T;
    }
    if (t == _iykuo6mr.CourseRequest) {
      return _iykuo6mr.CourseRequest.fromJson(data) as T;
    }
    if (t == _ia7nyq7e.EnrolledCourseSummaryDto) {
      return _ia7nyq7e.EnrolledCourseSummaryDto.fromJson(data) as T;
    }
    if (t == _ih5yox61.EnrollmentDto) {
      return _ih5yox61.EnrollmentDto.fromJson(data) as T;
    }
    if (t == _itq1p8lk.EnrollmentStatus) {
      return _itq1p8lk.EnrollmentStatus.fromJson(data) as T;
    }
    if (t == _ifxmstrh.Subject) {
      return _ifxmstrh.Subject.fromJson(data) as T;
    }
    if (t == _izh658qz.SubjectDto) {
      return _izh658qz.SubjectDto.fromJson(data) as T;
    }
    if (t == _i7nhprtn.SubjectRequest) {
      return _i7nhprtn.SubjectRequest.fromJson(data) as T;
    }
    if (t == _ix8x3p4s.TeacherCourseSummaryDto) {
      return _ix8x3p4s.TeacherCourseSummaryDto.fromJson(data) as T;
    }
    if (t == _iqk03zbk.AssessmentScheduleStatus) {
      return _iqk03zbk.AssessmentScheduleStatus.fromJson(data) as T;
    }
    if (t == _ig9kalt5.DashboardErrorReason) {
      return _ig9kalt5.DashboardErrorReason.fromJson(data) as T;
    }
    if (t == _i2k2r1kg.DashboardException) {
      return _i2k2r1kg.DashboardException.fromJson(data) as T;
    }
    if (t == _iamxozg5.LearningActivity) {
      return _iamxozg5.LearningActivity.fromJson(data) as T;
    }
    if (t == _i4dix5dq.LearningActivityDto) {
      return _i4dix5dq.LearningActivityDto.fromJson(data) as T;
    }
    if (t == _ikpq7mdx.LearningActivityType) {
      return _ikpq7mdx.LearningActivityType.fromJson(data) as T;
    }
    if (t == _inbx9fvb.LearningOverviewMetricsDto) {
      return _inbx9fvb.LearningOverviewMetricsDto.fromJson(data) as T;
    }
    if (t == _iowl8cus.PaginatedActivitiesDto) {
      return _iowl8cus.PaginatedActivitiesDto.fromJson(data) as T;
    }
    if (t == _ik6pfex9.ProgressTrendPointDto) {
      return _ik6pfex9.ProgressTrendPointDto.fromJson(data) as T;
    }
    if (t == _icoo0upr.RecommendationPriority) {
      return _icoo0upr.RecommendationPriority.fromJson(data) as T;
    }
    if (t == _igpy2bks.RecommendedActivityDto) {
      return _igpy2bks.RecommendedActivityDto.fromJson(data) as T;
    }
    if (t == _iltenmaw.RecommendedActivityKind) {
      return _iltenmaw.RecommendedActivityKind.fromJson(data) as T;
    }
    if (t == _irtdcjzk.StudentDashboardDto) {
      return _irtdcjzk.StudentDashboardDto.fromJson(data) as T;
    }
    if (t == _ie4doe03.UpcomingAssessmentDto) {
      return _ie4doe03.UpcomingAssessmentDto.fromJson(data) as T;
    }
    if (t == _irtmexvu.WeakConceptItemDto) {
      return _irtmexvu.WeakConceptItemDto.fromJson(data) as T;
    }
    if (t == _ic09kbk7.DiagnosisErrorReason) {
      return _ic09kbk7.DiagnosisErrorReason.fromJson(data) as T;
    }
    if (t == _ilk6kymd.DiagnosisException) {
      return _ilk6kymd.DiagnosisException.fromJson(data) as T;
    }
    if (t == _i8ch5yox.DiagnosisSummaryDto) {
      return _i8ch5yox.DiagnosisSummaryDto.fromJson(data) as T;
    }
    if (t == _iwb8ug8h.GapEvidenceType) {
      return _iwb8ug8h.GapEvidenceType.fromJson(data) as T;
    }
    if (t == _iieq5yjw.GapSeverity) {
      return _iieq5yjw.GapSeverity.fromJson(data) as T;
    }
    if (t == _ieultaxp.GapStatus) {
      return _ieultaxp.GapStatus.fromJson(data) as T;
    }
    if (t == _icdwbzm9.KnowledgeGap) {
      return _icdwbzm9.KnowledgeGap.fromJson(data) as T;
    }
    if (t == _iueen71m.KnowledgeGapDto) {
      return _iueen71m.KnowledgeGapDto.fromJson(data) as T;
    }
    if (t == _ikopb5z6.KnowledgeGapEvidence) {
      return _ikopb5z6.KnowledgeGapEvidence.fromJson(data) as T;
    }
    if (t == _ic3felaj.KnowledgeGapEvidenceDto) {
      return _ic3felaj.KnowledgeGapEvidenceDto.fromJson(data) as T;
    }
    if (t == _ijpp2w9f.KnowledgeGapRelationship) {
      return _ijpp2w9f.KnowledgeGapRelationship.fromJson(data) as T;
    }
    if (t == _iximk9ms.PrerequisiteGapLinkDto) {
      return _iximk9ms.PrerequisiteGapLinkDto.fromJson(data) as T;
    }
    if (t == _ixow1iu4.TeacherConceptGapStatDto) {
      return _ixow1iu4.TeacherConceptGapStatDto.fromJson(data) as T;
    }
    if (t == _ikt51usp.TeacherCourseGapSummaryDto) {
      return _ikt51usp.TeacherCourseGapSummaryDto.fromJson(data) as T;
    }
    if (t == _ie7rwf01.CourseDocument) {
      return _ie7rwf01.CourseDocument.fromJson(data) as T;
    }
    if (t == _imodvbdx.CourseDocumentDto) {
      return _imodvbdx.CourseDocumentDto.fromJson(data) as T;
    }
    if (t == _ikjplifs.DocumentChunk) {
      return _ikjplifs.DocumentChunk.fromJson(data) as T;
    }
    if (t == _it4ng9cm.DocumentDownloadUrlDto) {
      return _it4ng9cm.DocumentDownloadUrlDto.fromJson(data) as T;
    }
    if (t == _insa7xzl.DocumentErrorReason) {
      return _insa7xzl.DocumentErrorReason.fromJson(data) as T;
    }
    if (t == _i35in0ti.DocumentException) {
      return _i35in0ti.DocumentException.fromJson(data) as T;
    }
    if (t == _ir72qft0.DocumentStatus) {
      return _ir72qft0.DocumentStatus.fromJson(data) as T;
    }
    if (t == _i5afs3up.DocumentStatusDto) {
      return _i5afs3up.DocumentStatusDto.fromJson(data) as T;
    }
    if (t == _iruds8cw.DocumentUploadTicketDto) {
      return _iruds8cw.DocumentUploadTicketDto.fromJson(data) as T;
    }
    if (t == _innw3y6z.ConceptExtractionFutureCallExtractForJobModel) {
      return _innw3y6z.ConceptExtractionFutureCallExtractForJobModel.fromJson(
            data,
          )
          as T;
    }
    if (t == _ilb7y3p2.PdfIngestionFutureCallProcessDocumentModel) {
      return _ilb7y3p2.PdfIngestionFutureCallProcessDocumentModel.fromJson(data)
          as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _iwiuy48v.MasteryBand) {
      return _iwiuy48v.MasteryBand.fromJson(data) as T;
    }
    if (t == _ia72u10n.MasteryEvidenceInput) {
      return _ia72u10n.MasteryEvidenceInput.fromJson(data) as T;
    }
    if (t == _ium0pwmw.MasterySnapshot) {
      return _ium0pwmw.MasterySnapshot.fromJson(data) as T;
    }
    if (t == _i8dhwgez.CurrentUserState) {
      return _i8dhwgez.CurrentUserState.fromJson(data) as T;
    }
    if (t == _i038fbqq.ProfileErrorReason) {
      return _i038fbqq.ProfileErrorReason.fromJson(data) as T;
    }
    if (t == _iv98knmr.ProfileException) {
      return _iv98knmr.ProfileException.fromJson(data) as T;
    }
    if (t == _ikrs0b0p.StudentProfile) {
      return _ikrs0b0p.StudentProfile.fromJson(data) as T;
    }
    if (t == _is801upg.StudentProfileDto) {
      return _is801upg.StudentProfileDto.fromJson(data) as T;
    }
    if (t == _itruxixi.StudentProfileRequest) {
      return _itruxixi.StudentProfileRequest.fromJson(data) as T;
    }
    if (t == _iwcb7vqi.ConceptImprovementDto) {
      return _iwcb7vqi.ConceptImprovementDto.fromJson(data) as T;
    }
    if (t == _ipu7wgsx.CourseImprovementSummaryDto) {
      return _ipu7wgsx.CourseImprovementSummaryDto.fromJson(data) as T;
    }
    if (t == _infabbk1.ImprovementCategory) {
      return _infabbk1.ImprovementCategory.fromJson(data) as T;
    }
    if (t == _iircr373.ImprovementSnapshot) {
      return _iircr373.ImprovementSnapshot.fromJson(data) as T;
    }
    if (t == _ipo7b67k.ImprovementTrendDto) {
      return _ipo7b67k.ImprovementTrendDto.fromJson(data) as T;
    }
    if (t == _iy9r1gxw.ReassessmentConcept) {
      return _iy9r1gxw.ReassessmentConcept.fromJson(data) as T;
    }
    if (t == _iub7fv0m.ReassessmentDetailDto) {
      return _iub7fv0m.ReassessmentDetailDto.fromJson(data) as T;
    }
    if (t == _is4pk8ua.ReassessmentErrorReason) {
      return _is4pk8ua.ReassessmentErrorReason.fromJson(data) as T;
    }
    if (t == _iyvldmjk.ReassessmentException) {
      return _iyvldmjk.ReassessmentException.fromJson(data) as T;
    }
    if (t == _isq4i3hq.ReassessmentSession) {
      return _isq4i3hq.ReassessmentSession.fromJson(data) as T;
    }
    if (t == _ihvzya19.ReassessmentStatus) {
      return _ihvzya19.ReassessmentStatus.fromJson(data) as T;
    }
    if (t == _ihjq46oo.ReassessmentSummaryDto) {
      return _ihjq46oo.ReassessmentSummaryDto.fromJson(data) as T;
    }
    if (t == _i4ci5lk9.StudentImprovementHistoryDto) {
      return _i4ci5lk9.StudentImprovementHistoryDto.fromJson(data) as T;
    }
    if (t == _i6hjwpja.AssignInterventionRequest) {
      return _i6hjwpja.AssignInterventionRequest.fromJson(data) as T;
    }
    if (t == _iodlc1nw.PaginatedTeacherRecoveryPlansDto) {
      return _iodlc1nw.PaginatedTeacherRecoveryPlansDto.fromJson(data) as T;
    }
    if (t == _iqy746v1.RecoveryActivity) {
      return _iqy746v1.RecoveryActivity.fromJson(data) as T;
    }
    if (t == _iox65pzp.RecoveryActivityDto) {
      return _iox65pzp.RecoveryActivityDto.fromJson(data) as T;
    }
    if (t == _iet0ps63.RecoveryActivityEvidence) {
      return _iet0ps63.RecoveryActivityEvidence.fromJson(data) as T;
    }
    if (t == _iderlv2t.RecoveryActivityStatus) {
      return _iderlv2t.RecoveryActivityStatus.fromJson(data) as T;
    }
    if (t == _ieg4v9jd.RecoveryActivityType) {
      return _ieg4v9jd.RecoveryActivityType.fromJson(data) as T;
    }
    if (t == _iuiu01y5.RecoveryErrorReason) {
      return _iuiu01y5.RecoveryErrorReason.fromJson(data) as T;
    }
    if (t == _i9ymesvc.RecoveryException) {
      return _i9ymesvc.RecoveryException.fromJson(data) as T;
    }
    if (t == _imkhz9gq.RecoveryPlan) {
      return _imkhz9gq.RecoveryPlan.fromJson(data) as T;
    }
    if (t == _ij8ppnct.RecoveryPlanDetailDto) {
      return _ij8ppnct.RecoveryPlanDetailDto.fromJson(data) as T;
    }
    if (t == _i99cjf3m.RecoveryPlanStatus) {
      return _i99cjf3m.RecoveryPlanStatus.fromJson(data) as T;
    }
    if (t == _iuu4yot2.RecoveryPlanSummaryDto) {
      return _iuu4yot2.RecoveryPlanSummaryDto.fromJson(data) as T;
    }
    if (t == _ier3q1yk.RecoveryProgressDto) {
      return _ier3q1yk.RecoveryProgressDto.fromJson(data) as T;
    }
    if (t == _i6vyml3j.StudentStudyBudgetDto) {
      return _i6vyml3j.StudentStudyBudgetDto.fromJson(data) as T;
    }
    if (t == _iy2h8688.TeacherActivityOverrideRequest) {
      return _iy2h8688.TeacherActivityOverrideRequest.fromJson(data) as T;
    }
    if (t == _iift43pd.TeacherCohortRecoveryPlanItemDto) {
      return _iift43pd.TeacherCohortRecoveryPlanItemDto.fromJson(data) as T;
    }
    if (t == _i2skjfzi.TeacherPlanNoteRequest) {
      return _i2skjfzi.TeacherPlanNoteRequest.fromJson(data) as T;
    }
    if (t == _i6hkpnkb.TeacherRecoverySummaryDto) {
      return _i6hkpnkb.TeacherRecoverySummaryDto.fromJson(data) as T;
    }
    if (t == _iny6rl74.UpdateRecoveryTaskRequest) {
      return _iny6rl74.UpdateRecoveryTaskRequest.fromJson(data) as T;
    }
    if (t == _isozjkv8.PaginatedTeacherStudentsDto) {
      return _isozjkv8.PaginatedTeacherStudentsDto.fromJson(data) as T;
    }
    if (t == _ioa15ewl.TeacherAnalyticsErrorReason) {
      return _ioa15ewl.TeacherAnalyticsErrorReason.fromJson(data) as T;
    }
    if (t == _iajcjm52.TeacherAnalyticsException) {
      return _iajcjm52.TeacherAnalyticsException.fromJson(data) as T;
    }
    if (t == _i47y743f.TeacherAssessmentAnalyticsDto) {
      return _i47y743f.TeacherAssessmentAnalyticsDto.fromJson(data) as T;
    }
    if (t == _iigmxx38.TeacherConceptAnalyticsDto) {
      return _iigmxx38.TeacherConceptAnalyticsDto.fromJson(data) as T;
    }
    if (t == _ipj5uwh4.TeacherCourseAnalyticsDto) {
      return _ipj5uwh4.TeacherCourseAnalyticsDto.fromJson(data) as T;
    }
    if (t == _i276uiim.TeacherDashboardDto) {
      return _i276uiim.TeacherDashboardDto.fromJson(data) as T;
    }
    if (t == _i65b33t6.TeacherImprovementAnalyticsDto) {
      return _i65b33t6.TeacherImprovementAnalyticsDto.fromJson(data) as T;
    }
    if (t == _i8enarw1.TeacherStudentDetailDto) {
      return _i8enarw1.TeacherStudentDetailDto.fromJson(data) as T;
    }
    if (t == _i4f4p3cb.TeacherStudentRowDto) {
      return _i4f4p3cb.TeacherStudentRowDto.fromJson(data) as T;
    }
    if (t == _is.getType<_iiy5fmx3.Assessment?>()) {
      return (data != null ? _iiy5fmx3.Assessment.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iclu3dkg.AssessmentAttempt?>()) {
      return (data != null ? _iclu3dkg.AssessmentAttempt.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iw3dq9zb.AssessmentErrorReason?>()) {
      return (data != null
              ? _iw3dq9zb.AssessmentErrorReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_it5nsc11.AssessmentException?>()) {
      return (data != null
              ? _it5nsc11.AssessmentException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i2f22ew0.AssessmentGenerationConfig?>()) {
      return (data != null
              ? _i2f22ew0.AssessmentGenerationConfig.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i1om7b3r.AssessmentQuestion?>()) {
      return (data != null ? _i1om7b3r.AssessmentQuestion.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_if9yfd0s.AssessmentStatus?>()) {
      return (data != null ? _if9yfd0s.AssessmentStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ir4c8tyt.AssessmentSummaryDto?>()) {
      return (data != null
              ? _ir4c8tyt.AssessmentSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i7fio9nv.AssessmentType?>()) {
      return (data != null ? _i7fio9nv.AssessmentType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ijz8ddgv.AttemptAnswer?>()) {
      return (data != null ? _ijz8ddgv.AttemptAnswer.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ie9zz31e.AttemptResultDto?>()) {
      return (data != null ? _ie9zz31e.AttemptResultDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ime1wqxp.AttemptSessionDto?>()) {
      return (data != null ? _ime1wqxp.AttemptSessionDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iytmljcm.AttemptStatus?>()) {
      return (data != null ? _iytmljcm.AttemptStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ixti8zzg.AttemptSummaryDto?>()) {
      return (data != null ? _ixti8zzg.AttemptSummaryDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iptp22ci.GradedAnswerDto?>()) {
      return (data != null ? _iptp22ci.GradedAnswerDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iw269xg0.GradingStatus?>()) {
      return (data != null ? _iw269xg0.GradingStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i9qay5fk.Question?>()) {
      return (data != null ? _i9qay5fk.Question.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iumw7lsz.QuestionOption?>()) {
      return (data != null ? _iumw7lsz.QuestionOption.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_if81j4yg.QuestionType?>()) {
      return (data != null ? _if81j4yg.QuestionType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7lkicla.SaveAnswerRequest?>()) {
      return (data != null ? _i7lkicla.SaveAnswerRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_icnfo8ar.SavedAnswerDto?>()) {
      return (data != null ? _icnfo8ar.SavedAnswerDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4susujs.StudentAssessmentDto?>()) {
      return (data != null
              ? _i4susujs.StudentAssessmentDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i9vhnns0.StudentQuestionDto?>()) {
      return (data != null ? _i9vhnns0.StudentQuestionDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4gsj746.StudentQuestionOptionDto?>()) {
      return (data != null
              ? _i4gsj746.StudentQuestionOptionDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ifqr3v4l.TeacherAssessmentDetailDto?>()) {
      return (data != null
              ? _ifqr3v4l.TeacherAssessmentDetailDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iibd0sxa.TeacherQuestionDto?>()) {
      return (data != null ? _iibd0sxa.TeacherQuestionDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i637aucf.TeacherQuestionOptionDto?>()) {
      return (data != null
              ? _i637aucf.TeacherQuestionOptionDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iqmamw72.AppRole?>()) {
      return (data != null ? _iqmamw72.AppRole.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_im7oiih1.AppUser?>()) {
      return (data != null ? _im7oiih1.AppUser.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ikxs84tj.AuditLog?>()) {
      return (data != null ? _ikxs84tj.AuditLog.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ibowb1g8.TeacherInvite?>()) {
      return (data != null ? _ibowb1g8.TeacherInvite.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i5q9gf3p.TeacherInviteAcceptanceDto?>()) {
      return (data != null
              ? _i5q9gf3p.TeacherInviteAcceptanceDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_inv5u5ki.TeacherInviteErrorReason?>()) {
      return (data != null
              ? _inv5u5ki.TeacherInviteErrorReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_io9k8gv3.TeacherInviteException?>()) {
      return (data != null
              ? _io9k8gv3.TeacherInviteException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ipjkiofy.TeacherInviteIssueResultDto?>()) {
      return (data != null
              ? _ipjkiofy.TeacherInviteIssueResultDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iojn8553.TeacherInviteStatus?>()) {
      return (data != null
              ? _iojn8553.TeacherInviteStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i59dku0x.TeacherInviteSummaryDto?>()) {
      return (data != null
              ? _i59dku0x.TeacherInviteSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_itrsxcka.AiJob?>()) {
      return (data != null ? _itrsxcka.AiJob.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iqvs9cgv.AiJobDto?>()) {
      return (data != null ? _iqvs9cgv.AiJobDto.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i81a1c5j.AiJobStatus?>()) {
      return (data != null ? _i81a1c5j.AiJobStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0a1zl0c.AiUsageLedger?>()) {
      return (data != null ? _i0a1zl0c.AiUsageLedger.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i3agvwpm.Concept?>()) {
      return (data != null ? _i3agvwpm.Concept.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8vvg7r5.ConceptDto?>()) {
      return (data != null ? _i8vvg7r5.ConceptDto.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i6gxd1ah.ConceptErrorReason?>()) {
      return (data != null ? _i6gxd1ah.ConceptErrorReason.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iwtetehz.ConceptException?>()) {
      return (data != null ? _iwtetehz.ConceptException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4325ict.ConceptGraphDto?>()) {
      return (data != null ? _i4325ict.ConceptGraphDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iij7jxlx.ConceptPrerequisite?>()) {
      return (data != null
              ? _iij7jxlx.ConceptPrerequisite.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ietp8xso.ConceptPrerequisiteEdgeDto?>()) {
      return (data != null
              ? _ietp8xso.ConceptPrerequisiteEdgeDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i910q4f4.ConceptReviewRequest?>()) {
      return (data != null
              ? _i910q4f4.ConceptReviewRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i3e9kz02.ConceptSourceRefDto?>()) {
      return (data != null
              ? _i3e9kz02.ConceptSourceRefDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i5n9xs4b.ConceptSourceReference?>()) {
      return (data != null
              ? _i5n9xs4b.ConceptSourceReference.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ibmze91u.ConceptStatus?>()) {
      return (data != null ? _ibmze91u.ConceptStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iovql1xu.DifficultyLevel?>()) {
      return (data != null ? _iovql1xu.DifficultyLevel.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imxyezco.Course?>()) {
      return (data != null ? _imxyezco.Course.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuijhtna.CourseCatalogItemDto?>()) {
      return (data != null
              ? _iuijhtna.CourseCatalogItemDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_irbyrwct.CourseDetailDto?>()) {
      return (data != null ? _irbyrwct.CourseDetailDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i74gf0zt.CourseEnrollment?>()) {
      return (data != null ? _i74gf0zt.CourseEnrollment.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iy4l7uu8.CourseErrorReason?>()) {
      return (data != null ? _iy4l7uu8.CourseErrorReason.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iprl2rlu.CourseException?>()) {
      return (data != null ? _iprl2rlu.CourseException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iykuo6mr.CourseRequest?>()) {
      return (data != null ? _iykuo6mr.CourseRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ia7nyq7e.EnrolledCourseSummaryDto?>()) {
      return (data != null
              ? _ia7nyq7e.EnrolledCourseSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ih5yox61.EnrollmentDto?>()) {
      return (data != null ? _ih5yox61.EnrollmentDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_itq1p8lk.EnrollmentStatus?>()) {
      return (data != null ? _itq1p8lk.EnrollmentStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ifxmstrh.Subject?>()) {
      return (data != null ? _ifxmstrh.Subject.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izh658qz.SubjectDto?>()) {
      return (data != null ? _izh658qz.SubjectDto.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7nhprtn.SubjectRequest?>()) {
      return (data != null ? _i7nhprtn.SubjectRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ix8x3p4s.TeacherCourseSummaryDto?>()) {
      return (data != null
              ? _ix8x3p4s.TeacherCourseSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iqk03zbk.AssessmentScheduleStatus?>()) {
      return (data != null
              ? _iqk03zbk.AssessmentScheduleStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ig9kalt5.DashboardErrorReason?>()) {
      return (data != null
              ? _ig9kalt5.DashboardErrorReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i2k2r1kg.DashboardException?>()) {
      return (data != null ? _i2k2r1kg.DashboardException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iamxozg5.LearningActivity?>()) {
      return (data != null ? _iamxozg5.LearningActivity.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4dix5dq.LearningActivityDto?>()) {
      return (data != null
              ? _i4dix5dq.LearningActivityDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ikpq7mdx.LearningActivityType?>()) {
      return (data != null
              ? _ikpq7mdx.LearningActivityType.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_inbx9fvb.LearningOverviewMetricsDto?>()) {
      return (data != null
              ? _inbx9fvb.LearningOverviewMetricsDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iowl8cus.PaginatedActivitiesDto?>()) {
      return (data != null
              ? _iowl8cus.PaginatedActivitiesDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ik6pfex9.ProgressTrendPointDto?>()) {
      return (data != null
              ? _ik6pfex9.ProgressTrendPointDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_icoo0upr.RecommendationPriority?>()) {
      return (data != null
              ? _icoo0upr.RecommendationPriority.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_igpy2bks.RecommendedActivityDto?>()) {
      return (data != null
              ? _igpy2bks.RecommendedActivityDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iltenmaw.RecommendedActivityKind?>()) {
      return (data != null
              ? _iltenmaw.RecommendedActivityKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_irtdcjzk.StudentDashboardDto?>()) {
      return (data != null
              ? _irtdcjzk.StudentDashboardDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ie4doe03.UpcomingAssessmentDto?>()) {
      return (data != null
              ? _ie4doe03.UpcomingAssessmentDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_irtmexvu.WeakConceptItemDto?>()) {
      return (data != null ? _irtmexvu.WeakConceptItemDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ic09kbk7.DiagnosisErrorReason?>()) {
      return (data != null
              ? _ic09kbk7.DiagnosisErrorReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ilk6kymd.DiagnosisException?>()) {
      return (data != null ? _ilk6kymd.DiagnosisException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i8ch5yox.DiagnosisSummaryDto?>()) {
      return (data != null
              ? _i8ch5yox.DiagnosisSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iwb8ug8h.GapEvidenceType?>()) {
      return (data != null ? _iwb8ug8h.GapEvidenceType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iieq5yjw.GapSeverity?>()) {
      return (data != null ? _iieq5yjw.GapSeverity.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ieultaxp.GapStatus?>()) {
      return (data != null ? _ieultaxp.GapStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_icdwbzm9.KnowledgeGap?>()) {
      return (data != null ? _icdwbzm9.KnowledgeGap.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iueen71m.KnowledgeGapDto?>()) {
      return (data != null ? _iueen71m.KnowledgeGapDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikopb5z6.KnowledgeGapEvidence?>()) {
      return (data != null
              ? _ikopb5z6.KnowledgeGapEvidence.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ic3felaj.KnowledgeGapEvidenceDto?>()) {
      return (data != null
              ? _ic3felaj.KnowledgeGapEvidenceDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ijpp2w9f.KnowledgeGapRelationship?>()) {
      return (data != null
              ? _ijpp2w9f.KnowledgeGapRelationship.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iximk9ms.PrerequisiteGapLinkDto?>()) {
      return (data != null
              ? _iximk9ms.PrerequisiteGapLinkDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ixow1iu4.TeacherConceptGapStatDto?>()) {
      return (data != null
              ? _ixow1iu4.TeacherConceptGapStatDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ikt51usp.TeacherCourseGapSummaryDto?>()) {
      return (data != null
              ? _ikt51usp.TeacherCourseGapSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ie7rwf01.CourseDocument?>()) {
      return (data != null ? _ie7rwf01.CourseDocument.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imodvbdx.CourseDocumentDto?>()) {
      return (data != null ? _imodvbdx.CourseDocumentDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikjplifs.DocumentChunk?>()) {
      return (data != null ? _ikjplifs.DocumentChunk.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_it4ng9cm.DocumentDownloadUrlDto?>()) {
      return (data != null
              ? _it4ng9cm.DocumentDownloadUrlDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_insa7xzl.DocumentErrorReason?>()) {
      return (data != null
              ? _insa7xzl.DocumentErrorReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i35in0ti.DocumentException?>()) {
      return (data != null ? _i35in0ti.DocumentException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ir72qft0.DocumentStatus?>()) {
      return (data != null ? _ir72qft0.DocumentStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i5afs3up.DocumentStatusDto?>()) {
      return (data != null ? _i5afs3up.DocumentStatusDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iruds8cw.DocumentUploadTicketDto?>()) {
      return (data != null
              ? _iruds8cw.DocumentUploadTicketDto.fromJson(data)
              : null)
          as T;
    }
    if (t ==
        _is
            .getType<
              _innw3y6z.ConceptExtractionFutureCallExtractForJobModel?
            >()) {
      return (data != null
              ? _innw3y6z
                    .ConceptExtractionFutureCallExtractForJobModel.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t ==
        _is.getType<_ilb7y3p2.PdfIngestionFutureCallProcessDocumentModel?>()) {
      return (data != null
              ? _ilb7y3p2.PdfIngestionFutureCallProcessDocumentModel.fromJson(
                  data,
                )
              : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iwiuy48v.MasteryBand?>()) {
      return (data != null ? _iwiuy48v.MasteryBand.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ia72u10n.MasteryEvidenceInput?>()) {
      return (data != null
              ? _ia72u10n.MasteryEvidenceInput.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ium0pwmw.MasterySnapshot?>()) {
      return (data != null ? _ium0pwmw.MasterySnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i8dhwgez.CurrentUserState?>()) {
      return (data != null ? _i8dhwgez.CurrentUserState.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i038fbqq.ProfileErrorReason?>()) {
      return (data != null ? _i038fbqq.ProfileErrorReason.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iv98knmr.ProfileException?>()) {
      return (data != null ? _iv98knmr.ProfileException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikrs0b0p.StudentProfile?>()) {
      return (data != null ? _ikrs0b0p.StudentProfile.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_is801upg.StudentProfileDto?>()) {
      return (data != null ? _is801upg.StudentProfileDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_itruxixi.StudentProfileRequest?>()) {
      return (data != null
              ? _itruxixi.StudentProfileRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iwcb7vqi.ConceptImprovementDto?>()) {
      return (data != null
              ? _iwcb7vqi.ConceptImprovementDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ipu7wgsx.CourseImprovementSummaryDto?>()) {
      return (data != null
              ? _ipu7wgsx.CourseImprovementSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_infabbk1.ImprovementCategory?>()) {
      return (data != null
              ? _infabbk1.ImprovementCategory.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iircr373.ImprovementSnapshot?>()) {
      return (data != null
              ? _iircr373.ImprovementSnapshot.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ipo7b67k.ImprovementTrendDto?>()) {
      return (data != null
              ? _ipo7b67k.ImprovementTrendDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iy9r1gxw.ReassessmentConcept?>()) {
      return (data != null
              ? _iy9r1gxw.ReassessmentConcept.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iub7fv0m.ReassessmentDetailDto?>()) {
      return (data != null
              ? _iub7fv0m.ReassessmentDetailDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_is4pk8ua.ReassessmentErrorReason?>()) {
      return (data != null
              ? _is4pk8ua.ReassessmentErrorReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iyvldmjk.ReassessmentException?>()) {
      return (data != null
              ? _iyvldmjk.ReassessmentException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_isq4i3hq.ReassessmentSession?>()) {
      return (data != null
              ? _isq4i3hq.ReassessmentSession.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ihvzya19.ReassessmentStatus?>()) {
      return (data != null ? _ihvzya19.ReassessmentStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ihjq46oo.ReassessmentSummaryDto?>()) {
      return (data != null
              ? _ihjq46oo.ReassessmentSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i4ci5lk9.StudentImprovementHistoryDto?>()) {
      return (data != null
              ? _i4ci5lk9.StudentImprovementHistoryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i6hjwpja.AssignInterventionRequest?>()) {
      return (data != null
              ? _i6hjwpja.AssignInterventionRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iodlc1nw.PaginatedTeacherRecoveryPlansDto?>()) {
      return (data != null
              ? _iodlc1nw.PaginatedTeacherRecoveryPlansDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iqy746v1.RecoveryActivity?>()) {
      return (data != null ? _iqy746v1.RecoveryActivity.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iox65pzp.RecoveryActivityDto?>()) {
      return (data != null
              ? _iox65pzp.RecoveryActivityDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iet0ps63.RecoveryActivityEvidence?>()) {
      return (data != null
              ? _iet0ps63.RecoveryActivityEvidence.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iderlv2t.RecoveryActivityStatus?>()) {
      return (data != null
              ? _iderlv2t.RecoveryActivityStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ieg4v9jd.RecoveryActivityType?>()) {
      return (data != null
              ? _ieg4v9jd.RecoveryActivityType.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iuiu01y5.RecoveryErrorReason?>()) {
      return (data != null
              ? _iuiu01y5.RecoveryErrorReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i9ymesvc.RecoveryException?>()) {
      return (data != null ? _i9ymesvc.RecoveryException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imkhz9gq.RecoveryPlan?>()) {
      return (data != null ? _imkhz9gq.RecoveryPlan.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ij8ppnct.RecoveryPlanDetailDto?>()) {
      return (data != null
              ? _ij8ppnct.RecoveryPlanDetailDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i99cjf3m.RecoveryPlanStatus?>()) {
      return (data != null ? _i99cjf3m.RecoveryPlanStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iuu4yot2.RecoveryPlanSummaryDto?>()) {
      return (data != null
              ? _iuu4yot2.RecoveryPlanSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ier3q1yk.RecoveryProgressDto?>()) {
      return (data != null
              ? _ier3q1yk.RecoveryProgressDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i6vyml3j.StudentStudyBudgetDto?>()) {
      return (data != null
              ? _i6vyml3j.StudentStudyBudgetDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iy2h8688.TeacherActivityOverrideRequest?>()) {
      return (data != null
              ? _iy2h8688.TeacherActivityOverrideRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iift43pd.TeacherCohortRecoveryPlanItemDto?>()) {
      return (data != null
              ? _iift43pd.TeacherCohortRecoveryPlanItemDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i2skjfzi.TeacherPlanNoteRequest?>()) {
      return (data != null
              ? _i2skjfzi.TeacherPlanNoteRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i6hkpnkb.TeacherRecoverySummaryDto?>()) {
      return (data != null
              ? _i6hkpnkb.TeacherRecoverySummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iny6rl74.UpdateRecoveryTaskRequest?>()) {
      return (data != null
              ? _iny6rl74.UpdateRecoveryTaskRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_isozjkv8.PaginatedTeacherStudentsDto?>()) {
      return (data != null
              ? _isozjkv8.PaginatedTeacherStudentsDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ioa15ewl.TeacherAnalyticsErrorReason?>()) {
      return (data != null
              ? _ioa15ewl.TeacherAnalyticsErrorReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iajcjm52.TeacherAnalyticsException?>()) {
      return (data != null
              ? _iajcjm52.TeacherAnalyticsException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i47y743f.TeacherAssessmentAnalyticsDto?>()) {
      return (data != null
              ? _i47y743f.TeacherAssessmentAnalyticsDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iigmxx38.TeacherConceptAnalyticsDto?>()) {
      return (data != null
              ? _iigmxx38.TeacherConceptAnalyticsDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ipj5uwh4.TeacherCourseAnalyticsDto?>()) {
      return (data != null
              ? _ipj5uwh4.TeacherCourseAnalyticsDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i276uiim.TeacherDashboardDto?>()) {
      return (data != null
              ? _i276uiim.TeacherDashboardDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i65b33t6.TeacherImprovementAnalyticsDto?>()) {
      return (data != null
              ? _i65b33t6.TeacherImprovementAnalyticsDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i8enarw1.TeacherStudentDetailDto?>()) {
      return (data != null
              ? _i8enarw1.TeacherStudentDetailDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i4f4p3cb.TeacherStudentRowDto?>()) {
      return (data != null
              ? _i4f4p3cb.TeacherStudentRowDto.fromJson(data)
              : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _is.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_iptp22ci.GradedAnswerDto>) {
      return (data as List)
              .map((e) => deserialize<_iptp22ci.GradedAnswerDto>(e))
              .toList()
          as T;
    }
    if (t == List<_icnfo8ar.SavedAnswerDto>) {
      return (data as List)
              .map((e) => deserialize<_icnfo8ar.SavedAnswerDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i9vhnns0.StudentQuestionDto>) {
      return (data as List)
              .map((e) => deserialize<_i9vhnns0.StudentQuestionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i4gsj746.StudentQuestionOptionDto>) {
      return (data as List)
              .map((e) => deserialize<_i4gsj746.StudentQuestionOptionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iibd0sxa.TeacherQuestionDto>) {
      return (data as List)
              .map((e) => deserialize<_iibd0sxa.TeacherQuestionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i637aucf.TeacherQuestionOptionDto>) {
      return (data as List)
              .map((e) => deserialize<_i637aucf.TeacherQuestionOptionDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i3e9kz02.ConceptSourceRefDto>) {
      return (data as List)
              .map((e) => deserialize<_i3e9kz02.ConceptSourceRefDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i8vvg7r5.ConceptDto>) {
      return (data as List)
              .map((e) => deserialize<_i8vvg7r5.ConceptDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ietp8xso.ConceptPrerequisiteEdgeDto>) {
      return (data as List)
              .map((e) => deserialize<_ietp8xso.ConceptPrerequisiteEdgeDto>(e))
              .toList()
          as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == List<_i4dix5dq.LearningActivityDto>) {
      return (data as List)
              .map((e) => deserialize<_i4dix5dq.LearningActivityDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ia7nyq7e.EnrolledCourseSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_ia7nyq7e.EnrolledCourseSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ie4doe03.UpcomingAssessmentDto>) {
      return (data as List)
              .map((e) => deserialize<_ie4doe03.UpcomingAssessmentDto>(e))
              .toList()
          as T;
    }
    if (t == List<_irtmexvu.WeakConceptItemDto>) {
      return (data as List)
              .map((e) => deserialize<_irtmexvu.WeakConceptItemDto>(e))
              .toList()
          as T;
    }
    if (t == List<_igpy2bks.RecommendedActivityDto>) {
      return (data as List)
              .map((e) => deserialize<_igpy2bks.RecommendedActivityDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ik6pfex9.ProgressTrendPointDto>) {
      return (data as List)
              .map((e) => deserialize<_ik6pfex9.ProgressTrendPointDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iximk9ms.PrerequisiteGapLinkDto>) {
      return (data as List)
              .map((e) => deserialize<_iximk9ms.PrerequisiteGapLinkDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ic3felaj.KnowledgeGapEvidenceDto>) {
      return (data as List)
              .map((e) => deserialize<_ic3felaj.KnowledgeGapEvidenceDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ixow1iu4.TeacherConceptGapStatDto>) {
      return (data as List)
              .map((e) => deserialize<_ixow1iu4.TeacherConceptGapStatDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iwcb7vqi.ConceptImprovementDto>) {
      return (data as List)
              .map((e) => deserialize<_iwcb7vqi.ConceptImprovementDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ihjq46oo.ReassessmentSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_ihjq46oo.ReassessmentSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iift43pd.TeacherCohortRecoveryPlanItemDto>) {
      return (data as List)
              .map(
                (e) =>
                    deserialize<_iift43pd.TeacherCohortRecoveryPlanItemDto>(e),
              )
              .toList()
          as T;
    }
    if (t == List<_iox65pzp.RecoveryActivityDto>) {
      return (data as List)
              .map((e) => deserialize<_iox65pzp.RecoveryActivityDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i4f4p3cb.TeacherStudentRowDto>) {
      return (data as List)
              .map((e) => deserialize<_i4f4p3cb.TeacherStudentRowDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ix8x3p4s.TeacherCourseSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_ix8x3p4s.TeacherCourseSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ixti8zzg.AttemptSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_ixti8zzg.AttemptSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iueen71m.KnowledgeGapDto>) {
      return (data as List)
              .map((e) => deserialize<_iueen71m.KnowledgeGapDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iuu4yot2.RecoveryPlanSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_iuu4yot2.RecoveryPlanSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ipt0u0xy.AssessmentSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_ipt0u0xy.AssessmentSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ivwmavgt.AttemptSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_ivwmavgt.AttemptSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iiygzutv.ConceptDto>) {
      return (data as List)
              .map((e) => deserialize<_iiygzutv.ConceptDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iaynd7qy.CourseCatalogItemDto>) {
      return (data as List)
              .map((e) => deserialize<_iaynd7qy.CourseCatalogItemDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iscthxpk.EnrolledCourseSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_iscthxpk.EnrolledCourseSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ifrmov9i.TeacherCourseSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_ifrmov9i.TeacherCourseSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i8hlkcxf.SubjectDto>) {
      return (data as List)
              .map((e) => deserialize<_i8hlkcxf.SubjectDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i3i8bec4.EnrollmentDto>) {
      return (data as List)
              .map((e) => deserialize<_i3i8bec4.EnrollmentDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ioh9opg1.ProgressTrendPointDto>) {
      return (data as List)
              .map((e) => deserialize<_ioh9opg1.ProgressTrendPointDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iwqryqzx.WeakConceptItemDto>) {
      return (data as List)
              .map((e) => deserialize<_iwqryqzx.WeakConceptItemDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i0ngc9ia.UpcomingAssessmentDto>) {
      return (data as List)
              .map((e) => deserialize<_i0ngc9ia.UpcomingAssessmentDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iqslcqi9.KnowledgeGapDto>) {
      return (data as List)
              .map((e) => deserialize<_iqslcqi9.KnowledgeGapDto>(e))
              .toList()
          as T;
    }
    if (t == List<_irf8n75z.CourseDocumentDto>) {
      return (data as List)
              .map((e) => deserialize<_irf8n75z.CourseDocumentDto>(e))
              .toList()
          as T;
    }
    if (t == List<_irq9h1aq.ReassessmentSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_irq9h1aq.ReassessmentSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i3h6m9x0.ImprovementTrendDto>) {
      return (data as List)
              .map((e) => deserialize<_i3h6m9x0.ImprovementTrendDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iaf1pw9b.RecoveryPlanSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_iaf1pw9b.RecoveryPlanSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iv398enh.TeacherConceptAnalyticsDto>) {
      return (data as List)
              .map((e) => deserialize<_iv398enh.TeacherConceptAnalyticsDto>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iiy5fmx3.Assessment => 'Assessment',
      _iclu3dkg.AssessmentAttempt => 'AssessmentAttempt',
      _iw3dq9zb.AssessmentErrorReason => 'AssessmentErrorReason',
      _it5nsc11.AssessmentException => 'AssessmentException',
      _i2f22ew0.AssessmentGenerationConfig => 'AssessmentGenerationConfig',
      _i1om7b3r.AssessmentQuestion => 'AssessmentQuestion',
      _if9yfd0s.AssessmentStatus => 'AssessmentStatus',
      _ir4c8tyt.AssessmentSummaryDto => 'AssessmentSummaryDto',
      _i7fio9nv.AssessmentType => 'AssessmentType',
      _ijz8ddgv.AttemptAnswer => 'AttemptAnswer',
      _ie9zz31e.AttemptResultDto => 'AttemptResultDto',
      _ime1wqxp.AttemptSessionDto => 'AttemptSessionDto',
      _iytmljcm.AttemptStatus => 'AttemptStatus',
      _ixti8zzg.AttemptSummaryDto => 'AttemptSummaryDto',
      _iptp22ci.GradedAnswerDto => 'GradedAnswerDto',
      _iw269xg0.GradingStatus => 'GradingStatus',
      _i9qay5fk.Question => 'Question',
      _iumw7lsz.QuestionOption => 'QuestionOption',
      _if81j4yg.QuestionType => 'QuestionType',
      _i7lkicla.SaveAnswerRequest => 'SaveAnswerRequest',
      _icnfo8ar.SavedAnswerDto => 'SavedAnswerDto',
      _i4susujs.StudentAssessmentDto => 'StudentAssessmentDto',
      _i9vhnns0.StudentQuestionDto => 'StudentQuestionDto',
      _i4gsj746.StudentQuestionOptionDto => 'StudentQuestionOptionDto',
      _ifqr3v4l.TeacherAssessmentDetailDto => 'TeacherAssessmentDetailDto',
      _iibd0sxa.TeacherQuestionDto => 'TeacherQuestionDto',
      _i637aucf.TeacherQuestionOptionDto => 'TeacherQuestionOptionDto',
      _iqmamw72.AppRole => 'AppRole',
      _im7oiih1.AppUser => 'AppUser',
      _ikxs84tj.AuditLog => 'AuditLog',
      _ibowb1g8.TeacherInvite => 'TeacherInvite',
      _i5q9gf3p.TeacherInviteAcceptanceDto => 'TeacherInviteAcceptanceDto',
      _inv5u5ki.TeacherInviteErrorReason => 'TeacherInviteErrorReason',
      _io9k8gv3.TeacherInviteException => 'TeacherInviteException',
      _ipjkiofy.TeacherInviteIssueResultDto => 'TeacherInviteIssueResultDto',
      _iojn8553.TeacherInviteStatus => 'TeacherInviteStatus',
      _i59dku0x.TeacherInviteSummaryDto => 'TeacherInviteSummaryDto',
      _itrsxcka.AiJob => 'AiJob',
      _iqvs9cgv.AiJobDto => 'AiJobDto',
      _i81a1c5j.AiJobStatus => 'AiJobStatus',
      _i0a1zl0c.AiUsageLedger => 'AiUsageLedger',
      _i3agvwpm.Concept => 'Concept',
      _i8vvg7r5.ConceptDto => 'ConceptDto',
      _i6gxd1ah.ConceptErrorReason => 'ConceptErrorReason',
      _iwtetehz.ConceptException => 'ConceptException',
      _i4325ict.ConceptGraphDto => 'ConceptGraphDto',
      _iij7jxlx.ConceptPrerequisite => 'ConceptPrerequisite',
      _ietp8xso.ConceptPrerequisiteEdgeDto => 'ConceptPrerequisiteEdgeDto',
      _i910q4f4.ConceptReviewRequest => 'ConceptReviewRequest',
      _i3e9kz02.ConceptSourceRefDto => 'ConceptSourceRefDto',
      _i5n9xs4b.ConceptSourceReference => 'ConceptSourceReference',
      _ibmze91u.ConceptStatus => 'ConceptStatus',
      _iovql1xu.DifficultyLevel => 'DifficultyLevel',
      _imxyezco.Course => 'Course',
      _iuijhtna.CourseCatalogItemDto => 'CourseCatalogItemDto',
      _irbyrwct.CourseDetailDto => 'CourseDetailDto',
      _i74gf0zt.CourseEnrollment => 'CourseEnrollment',
      _iy4l7uu8.CourseErrorReason => 'CourseErrorReason',
      _iprl2rlu.CourseException => 'CourseException',
      _iykuo6mr.CourseRequest => 'CourseRequest',
      _ia7nyq7e.EnrolledCourseSummaryDto => 'EnrolledCourseSummaryDto',
      _ih5yox61.EnrollmentDto => 'EnrollmentDto',
      _itq1p8lk.EnrollmentStatus => 'EnrollmentStatus',
      _ifxmstrh.Subject => 'Subject',
      _izh658qz.SubjectDto => 'SubjectDto',
      _i7nhprtn.SubjectRequest => 'SubjectRequest',
      _ix8x3p4s.TeacherCourseSummaryDto => 'TeacherCourseSummaryDto',
      _iqk03zbk.AssessmentScheduleStatus => 'AssessmentScheduleStatus',
      _ig9kalt5.DashboardErrorReason => 'DashboardErrorReason',
      _i2k2r1kg.DashboardException => 'DashboardException',
      _iamxozg5.LearningActivity => 'LearningActivity',
      _i4dix5dq.LearningActivityDto => 'LearningActivityDto',
      _ikpq7mdx.LearningActivityType => 'LearningActivityType',
      _inbx9fvb.LearningOverviewMetricsDto => 'LearningOverviewMetricsDto',
      _iowl8cus.PaginatedActivitiesDto => 'PaginatedActivitiesDto',
      _ik6pfex9.ProgressTrendPointDto => 'ProgressTrendPointDto',
      _icoo0upr.RecommendationPriority => 'RecommendationPriority',
      _igpy2bks.RecommendedActivityDto => 'RecommendedActivityDto',
      _iltenmaw.RecommendedActivityKind => 'RecommendedActivityKind',
      _irtdcjzk.StudentDashboardDto => 'StudentDashboardDto',
      _ie4doe03.UpcomingAssessmentDto => 'UpcomingAssessmentDto',
      _irtmexvu.WeakConceptItemDto => 'WeakConceptItemDto',
      _ic09kbk7.DiagnosisErrorReason => 'DiagnosisErrorReason',
      _ilk6kymd.DiagnosisException => 'DiagnosisException',
      _i8ch5yox.DiagnosisSummaryDto => 'DiagnosisSummaryDto',
      _iwb8ug8h.GapEvidenceType => 'GapEvidenceType',
      _iieq5yjw.GapSeverity => 'GapSeverity',
      _ieultaxp.GapStatus => 'GapStatus',
      _icdwbzm9.KnowledgeGap => 'KnowledgeGap',
      _iueen71m.KnowledgeGapDto => 'KnowledgeGapDto',
      _ikopb5z6.KnowledgeGapEvidence => 'KnowledgeGapEvidence',
      _ic3felaj.KnowledgeGapEvidenceDto => 'KnowledgeGapEvidenceDto',
      _ijpp2w9f.KnowledgeGapRelationship => 'KnowledgeGapRelationship',
      _iximk9ms.PrerequisiteGapLinkDto => 'PrerequisiteGapLinkDto',
      _ixow1iu4.TeacherConceptGapStatDto => 'TeacherConceptGapStatDto',
      _ikt51usp.TeacherCourseGapSummaryDto => 'TeacherCourseGapSummaryDto',
      _ie7rwf01.CourseDocument => 'CourseDocument',
      _imodvbdx.CourseDocumentDto => 'CourseDocumentDto',
      _ikjplifs.DocumentChunk => 'DocumentChunk',
      _it4ng9cm.DocumentDownloadUrlDto => 'DocumentDownloadUrlDto',
      _insa7xzl.DocumentErrorReason => 'DocumentErrorReason',
      _i35in0ti.DocumentException => 'DocumentException',
      _ir72qft0.DocumentStatus => 'DocumentStatus',
      _i5afs3up.DocumentStatusDto => 'DocumentStatusDto',
      _iruds8cw.DocumentUploadTicketDto => 'DocumentUploadTicketDto',
      _innw3y6z.ConceptExtractionFutureCallExtractForJobModel =>
        'ConceptExtractionFutureCallExtractForJobModel',
      _ilb7y3p2.PdfIngestionFutureCallProcessDocumentModel =>
        'PdfIngestionFutureCallProcessDocumentModel',
      _izw8z7ou.Greeting => 'Greeting',
      _iwiuy48v.MasteryBand => 'MasteryBand',
      _ia72u10n.MasteryEvidenceInput => 'MasteryEvidenceInput',
      _ium0pwmw.MasterySnapshot => 'MasterySnapshot',
      _i8dhwgez.CurrentUserState => 'CurrentUserState',
      _i038fbqq.ProfileErrorReason => 'ProfileErrorReason',
      _iv98knmr.ProfileException => 'ProfileException',
      _ikrs0b0p.StudentProfile => 'StudentProfile',
      _is801upg.StudentProfileDto => 'StudentProfileDto',
      _itruxixi.StudentProfileRequest => 'StudentProfileRequest',
      _iwcb7vqi.ConceptImprovementDto => 'ConceptImprovementDto',
      _ipu7wgsx.CourseImprovementSummaryDto => 'CourseImprovementSummaryDto',
      _infabbk1.ImprovementCategory => 'ImprovementCategory',
      _iircr373.ImprovementSnapshot => 'ImprovementSnapshot',
      _ipo7b67k.ImprovementTrendDto => 'ImprovementTrendDto',
      _iy9r1gxw.ReassessmentConcept => 'ReassessmentConcept',
      _iub7fv0m.ReassessmentDetailDto => 'ReassessmentDetailDto',
      _is4pk8ua.ReassessmentErrorReason => 'ReassessmentErrorReason',
      _iyvldmjk.ReassessmentException => 'ReassessmentException',
      _isq4i3hq.ReassessmentSession => 'ReassessmentSession',
      _ihvzya19.ReassessmentStatus => 'ReassessmentStatus',
      _ihjq46oo.ReassessmentSummaryDto => 'ReassessmentSummaryDto',
      _i4ci5lk9.StudentImprovementHistoryDto => 'StudentImprovementHistoryDto',
      _i6hjwpja.AssignInterventionRequest => 'AssignInterventionRequest',
      _iodlc1nw.PaginatedTeacherRecoveryPlansDto =>
        'PaginatedTeacherRecoveryPlansDto',
      _iqy746v1.RecoveryActivity => 'RecoveryActivity',
      _iox65pzp.RecoveryActivityDto => 'RecoveryActivityDto',
      _iet0ps63.RecoveryActivityEvidence => 'RecoveryActivityEvidence',
      _iderlv2t.RecoveryActivityStatus => 'RecoveryActivityStatus',
      _ieg4v9jd.RecoveryActivityType => 'RecoveryActivityType',
      _iuiu01y5.RecoveryErrorReason => 'RecoveryErrorReason',
      _i9ymesvc.RecoveryException => 'RecoveryException',
      _imkhz9gq.RecoveryPlan => 'RecoveryPlan',
      _ij8ppnct.RecoveryPlanDetailDto => 'RecoveryPlanDetailDto',
      _i99cjf3m.RecoveryPlanStatus => 'RecoveryPlanStatus',
      _iuu4yot2.RecoveryPlanSummaryDto => 'RecoveryPlanSummaryDto',
      _ier3q1yk.RecoveryProgressDto => 'RecoveryProgressDto',
      _i6vyml3j.StudentStudyBudgetDto => 'StudentStudyBudgetDto',
      _iy2h8688.TeacherActivityOverrideRequest =>
        'TeacherActivityOverrideRequest',
      _iift43pd.TeacherCohortRecoveryPlanItemDto =>
        'TeacherCohortRecoveryPlanItemDto',
      _i2skjfzi.TeacherPlanNoteRequest => 'TeacherPlanNoteRequest',
      _i6hkpnkb.TeacherRecoverySummaryDto => 'TeacherRecoverySummaryDto',
      _iny6rl74.UpdateRecoveryTaskRequest => 'UpdateRecoveryTaskRequest',
      _isozjkv8.PaginatedTeacherStudentsDto => 'PaginatedTeacherStudentsDto',
      _ioa15ewl.TeacherAnalyticsErrorReason => 'TeacherAnalyticsErrorReason',
      _iajcjm52.TeacherAnalyticsException => 'TeacherAnalyticsException',
      _i47y743f.TeacherAssessmentAnalyticsDto =>
        'TeacherAssessmentAnalyticsDto',
      _iigmxx38.TeacherConceptAnalyticsDto => 'TeacherConceptAnalyticsDto',
      _ipj5uwh4.TeacherCourseAnalyticsDto => 'TeacherCourseAnalyticsDto',
      _i276uiim.TeacherDashboardDto => 'TeacherDashboardDto',
      _i65b33t6.TeacherImprovementAnalyticsDto =>
        'TeacherImprovementAnalyticsDto',
      _i8enarw1.TeacherStudentDetailDto => 'TeacherStudentDetailDto',
      _i4f4p3cb.TeacherStudentRowDto => 'TeacherStudentRowDto',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('learnpulse.', '');
    }

    switch (data) {
      case _iiy5fmx3.Assessment():
        return 'Assessment';
      case _iclu3dkg.AssessmentAttempt():
        return 'AssessmentAttempt';
      case _iw3dq9zb.AssessmentErrorReason():
        return 'AssessmentErrorReason';
      case _it5nsc11.AssessmentException():
        return 'AssessmentException';
      case _i2f22ew0.AssessmentGenerationConfig():
        return 'AssessmentGenerationConfig';
      case _i1om7b3r.AssessmentQuestion():
        return 'AssessmentQuestion';
      case _if9yfd0s.AssessmentStatus():
        return 'AssessmentStatus';
      case _ir4c8tyt.AssessmentSummaryDto():
        return 'AssessmentSummaryDto';
      case _i7fio9nv.AssessmentType():
        return 'AssessmentType';
      case _ijz8ddgv.AttemptAnswer():
        return 'AttemptAnswer';
      case _ie9zz31e.AttemptResultDto():
        return 'AttemptResultDto';
      case _ime1wqxp.AttemptSessionDto():
        return 'AttemptSessionDto';
      case _iytmljcm.AttemptStatus():
        return 'AttemptStatus';
      case _ixti8zzg.AttemptSummaryDto():
        return 'AttemptSummaryDto';
      case _iptp22ci.GradedAnswerDto():
        return 'GradedAnswerDto';
      case _iw269xg0.GradingStatus():
        return 'GradingStatus';
      case _i9qay5fk.Question():
        return 'Question';
      case _iumw7lsz.QuestionOption():
        return 'QuestionOption';
      case _if81j4yg.QuestionType():
        return 'QuestionType';
      case _i7lkicla.SaveAnswerRequest():
        return 'SaveAnswerRequest';
      case _icnfo8ar.SavedAnswerDto():
        return 'SavedAnswerDto';
      case _i4susujs.StudentAssessmentDto():
        return 'StudentAssessmentDto';
      case _i9vhnns0.StudentQuestionDto():
        return 'StudentQuestionDto';
      case _i4gsj746.StudentQuestionOptionDto():
        return 'StudentQuestionOptionDto';
      case _ifqr3v4l.TeacherAssessmentDetailDto():
        return 'TeacherAssessmentDetailDto';
      case _iibd0sxa.TeacherQuestionDto():
        return 'TeacherQuestionDto';
      case _i637aucf.TeacherQuestionOptionDto():
        return 'TeacherQuestionOptionDto';
      case _iqmamw72.AppRole():
        return 'AppRole';
      case _im7oiih1.AppUser():
        return 'AppUser';
      case _ikxs84tj.AuditLog():
        return 'AuditLog';
      case _ibowb1g8.TeacherInvite():
        return 'TeacherInvite';
      case _i5q9gf3p.TeacherInviteAcceptanceDto():
        return 'TeacherInviteAcceptanceDto';
      case _inv5u5ki.TeacherInviteErrorReason():
        return 'TeacherInviteErrorReason';
      case _io9k8gv3.TeacherInviteException():
        return 'TeacherInviteException';
      case _ipjkiofy.TeacherInviteIssueResultDto():
        return 'TeacherInviteIssueResultDto';
      case _iojn8553.TeacherInviteStatus():
        return 'TeacherInviteStatus';
      case _i59dku0x.TeacherInviteSummaryDto():
        return 'TeacherInviteSummaryDto';
      case _itrsxcka.AiJob():
        return 'AiJob';
      case _iqvs9cgv.AiJobDto():
        return 'AiJobDto';
      case _i81a1c5j.AiJobStatus():
        return 'AiJobStatus';
      case _i0a1zl0c.AiUsageLedger():
        return 'AiUsageLedger';
      case _i3agvwpm.Concept():
        return 'Concept';
      case _i8vvg7r5.ConceptDto():
        return 'ConceptDto';
      case _i6gxd1ah.ConceptErrorReason():
        return 'ConceptErrorReason';
      case _iwtetehz.ConceptException():
        return 'ConceptException';
      case _i4325ict.ConceptGraphDto():
        return 'ConceptGraphDto';
      case _iij7jxlx.ConceptPrerequisite():
        return 'ConceptPrerequisite';
      case _ietp8xso.ConceptPrerequisiteEdgeDto():
        return 'ConceptPrerequisiteEdgeDto';
      case _i910q4f4.ConceptReviewRequest():
        return 'ConceptReviewRequest';
      case _i3e9kz02.ConceptSourceRefDto():
        return 'ConceptSourceRefDto';
      case _i5n9xs4b.ConceptSourceReference():
        return 'ConceptSourceReference';
      case _ibmze91u.ConceptStatus():
        return 'ConceptStatus';
      case _iovql1xu.DifficultyLevel():
        return 'DifficultyLevel';
      case _imxyezco.Course():
        return 'Course';
      case _iuijhtna.CourseCatalogItemDto():
        return 'CourseCatalogItemDto';
      case _irbyrwct.CourseDetailDto():
        return 'CourseDetailDto';
      case _i74gf0zt.CourseEnrollment():
        return 'CourseEnrollment';
      case _iy4l7uu8.CourseErrorReason():
        return 'CourseErrorReason';
      case _iprl2rlu.CourseException():
        return 'CourseException';
      case _iykuo6mr.CourseRequest():
        return 'CourseRequest';
      case _ia7nyq7e.EnrolledCourseSummaryDto():
        return 'EnrolledCourseSummaryDto';
      case _ih5yox61.EnrollmentDto():
        return 'EnrollmentDto';
      case _itq1p8lk.EnrollmentStatus():
        return 'EnrollmentStatus';
      case _ifxmstrh.Subject():
        return 'Subject';
      case _izh658qz.SubjectDto():
        return 'SubjectDto';
      case _i7nhprtn.SubjectRequest():
        return 'SubjectRequest';
      case _ix8x3p4s.TeacherCourseSummaryDto():
        return 'TeacherCourseSummaryDto';
      case _iqk03zbk.AssessmentScheduleStatus():
        return 'AssessmentScheduleStatus';
      case _ig9kalt5.DashboardErrorReason():
        return 'DashboardErrorReason';
      case _i2k2r1kg.DashboardException():
        return 'DashboardException';
      case _iamxozg5.LearningActivity():
        return 'LearningActivity';
      case _i4dix5dq.LearningActivityDto():
        return 'LearningActivityDto';
      case _ikpq7mdx.LearningActivityType():
        return 'LearningActivityType';
      case _inbx9fvb.LearningOverviewMetricsDto():
        return 'LearningOverviewMetricsDto';
      case _iowl8cus.PaginatedActivitiesDto():
        return 'PaginatedActivitiesDto';
      case _ik6pfex9.ProgressTrendPointDto():
        return 'ProgressTrendPointDto';
      case _icoo0upr.RecommendationPriority():
        return 'RecommendationPriority';
      case _igpy2bks.RecommendedActivityDto():
        return 'RecommendedActivityDto';
      case _iltenmaw.RecommendedActivityKind():
        return 'RecommendedActivityKind';
      case _irtdcjzk.StudentDashboardDto():
        return 'StudentDashboardDto';
      case _ie4doe03.UpcomingAssessmentDto():
        return 'UpcomingAssessmentDto';
      case _irtmexvu.WeakConceptItemDto():
        return 'WeakConceptItemDto';
      case _ic09kbk7.DiagnosisErrorReason():
        return 'DiagnosisErrorReason';
      case _ilk6kymd.DiagnosisException():
        return 'DiagnosisException';
      case _i8ch5yox.DiagnosisSummaryDto():
        return 'DiagnosisSummaryDto';
      case _iwb8ug8h.GapEvidenceType():
        return 'GapEvidenceType';
      case _iieq5yjw.GapSeverity():
        return 'GapSeverity';
      case _ieultaxp.GapStatus():
        return 'GapStatus';
      case _icdwbzm9.KnowledgeGap():
        return 'KnowledgeGap';
      case _iueen71m.KnowledgeGapDto():
        return 'KnowledgeGapDto';
      case _ikopb5z6.KnowledgeGapEvidence():
        return 'KnowledgeGapEvidence';
      case _ic3felaj.KnowledgeGapEvidenceDto():
        return 'KnowledgeGapEvidenceDto';
      case _ijpp2w9f.KnowledgeGapRelationship():
        return 'KnowledgeGapRelationship';
      case _iximk9ms.PrerequisiteGapLinkDto():
        return 'PrerequisiteGapLinkDto';
      case _ixow1iu4.TeacherConceptGapStatDto():
        return 'TeacherConceptGapStatDto';
      case _ikt51usp.TeacherCourseGapSummaryDto():
        return 'TeacherCourseGapSummaryDto';
      case _ie7rwf01.CourseDocument():
        return 'CourseDocument';
      case _imodvbdx.CourseDocumentDto():
        return 'CourseDocumentDto';
      case _ikjplifs.DocumentChunk():
        return 'DocumentChunk';
      case _it4ng9cm.DocumentDownloadUrlDto():
        return 'DocumentDownloadUrlDto';
      case _insa7xzl.DocumentErrorReason():
        return 'DocumentErrorReason';
      case _i35in0ti.DocumentException():
        return 'DocumentException';
      case _ir72qft0.DocumentStatus():
        return 'DocumentStatus';
      case _i5afs3up.DocumentStatusDto():
        return 'DocumentStatusDto';
      case _iruds8cw.DocumentUploadTicketDto():
        return 'DocumentUploadTicketDto';
      case _innw3y6z.ConceptExtractionFutureCallExtractForJobModel():
        return 'ConceptExtractionFutureCallExtractForJobModel';
      case _ilb7y3p2.PdfIngestionFutureCallProcessDocumentModel():
        return 'PdfIngestionFutureCallProcessDocumentModel';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _iwiuy48v.MasteryBand():
        return 'MasteryBand';
      case _ia72u10n.MasteryEvidenceInput():
        return 'MasteryEvidenceInput';
      case _ium0pwmw.MasterySnapshot():
        return 'MasterySnapshot';
      case _i8dhwgez.CurrentUserState():
        return 'CurrentUserState';
      case _i038fbqq.ProfileErrorReason():
        return 'ProfileErrorReason';
      case _iv98knmr.ProfileException():
        return 'ProfileException';
      case _ikrs0b0p.StudentProfile():
        return 'StudentProfile';
      case _is801upg.StudentProfileDto():
        return 'StudentProfileDto';
      case _itruxixi.StudentProfileRequest():
        return 'StudentProfileRequest';
      case _iwcb7vqi.ConceptImprovementDto():
        return 'ConceptImprovementDto';
      case _ipu7wgsx.CourseImprovementSummaryDto():
        return 'CourseImprovementSummaryDto';
      case _infabbk1.ImprovementCategory():
        return 'ImprovementCategory';
      case _iircr373.ImprovementSnapshot():
        return 'ImprovementSnapshot';
      case _ipo7b67k.ImprovementTrendDto():
        return 'ImprovementTrendDto';
      case _iy9r1gxw.ReassessmentConcept():
        return 'ReassessmentConcept';
      case _iub7fv0m.ReassessmentDetailDto():
        return 'ReassessmentDetailDto';
      case _is4pk8ua.ReassessmentErrorReason():
        return 'ReassessmentErrorReason';
      case _iyvldmjk.ReassessmentException():
        return 'ReassessmentException';
      case _isq4i3hq.ReassessmentSession():
        return 'ReassessmentSession';
      case _ihvzya19.ReassessmentStatus():
        return 'ReassessmentStatus';
      case _ihjq46oo.ReassessmentSummaryDto():
        return 'ReassessmentSummaryDto';
      case _i4ci5lk9.StudentImprovementHistoryDto():
        return 'StudentImprovementHistoryDto';
      case _i6hjwpja.AssignInterventionRequest():
        return 'AssignInterventionRequest';
      case _iodlc1nw.PaginatedTeacherRecoveryPlansDto():
        return 'PaginatedTeacherRecoveryPlansDto';
      case _iqy746v1.RecoveryActivity():
        return 'RecoveryActivity';
      case _iox65pzp.RecoveryActivityDto():
        return 'RecoveryActivityDto';
      case _iet0ps63.RecoveryActivityEvidence():
        return 'RecoveryActivityEvidence';
      case _iderlv2t.RecoveryActivityStatus():
        return 'RecoveryActivityStatus';
      case _ieg4v9jd.RecoveryActivityType():
        return 'RecoveryActivityType';
      case _iuiu01y5.RecoveryErrorReason():
        return 'RecoveryErrorReason';
      case _i9ymesvc.RecoveryException():
        return 'RecoveryException';
      case _imkhz9gq.RecoveryPlan():
        return 'RecoveryPlan';
      case _ij8ppnct.RecoveryPlanDetailDto():
        return 'RecoveryPlanDetailDto';
      case _i99cjf3m.RecoveryPlanStatus():
        return 'RecoveryPlanStatus';
      case _iuu4yot2.RecoveryPlanSummaryDto():
        return 'RecoveryPlanSummaryDto';
      case _ier3q1yk.RecoveryProgressDto():
        return 'RecoveryProgressDto';
      case _i6vyml3j.StudentStudyBudgetDto():
        return 'StudentStudyBudgetDto';
      case _iy2h8688.TeacherActivityOverrideRequest():
        return 'TeacherActivityOverrideRequest';
      case _iift43pd.TeacherCohortRecoveryPlanItemDto():
        return 'TeacherCohortRecoveryPlanItemDto';
      case _i2skjfzi.TeacherPlanNoteRequest():
        return 'TeacherPlanNoteRequest';
      case _i6hkpnkb.TeacherRecoverySummaryDto():
        return 'TeacherRecoverySummaryDto';
      case _iny6rl74.UpdateRecoveryTaskRequest():
        return 'UpdateRecoveryTaskRequest';
      case _isozjkv8.PaginatedTeacherStudentsDto():
        return 'PaginatedTeacherStudentsDto';
      case _ioa15ewl.TeacherAnalyticsErrorReason():
        return 'TeacherAnalyticsErrorReason';
      case _iajcjm52.TeacherAnalyticsException():
        return 'TeacherAnalyticsException';
      case _i47y743f.TeacherAssessmentAnalyticsDto():
        return 'TeacherAssessmentAnalyticsDto';
      case _iigmxx38.TeacherConceptAnalyticsDto():
        return 'TeacherConceptAnalyticsDto';
      case _ipj5uwh4.TeacherCourseAnalyticsDto():
        return 'TeacherCourseAnalyticsDto';
      case _i276uiim.TeacherDashboardDto():
        return 'TeacherDashboardDto';
      case _i65b33t6.TeacherImprovementAnalyticsDto():
        return 'TeacherImprovementAnalyticsDto';
      case _i8enarw1.TeacherStudentDetailDto():
        return 'TeacherStudentDetailDto';
      case _i4f4p3cb.TeacherStudentRowDto():
        return 'TeacherStudentRowDto';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Assessment') {
      return deserialize<_iiy5fmx3.Assessment>(data['data']);
    }
    if (dataClassName == 'AssessmentAttempt') {
      return deserialize<_iclu3dkg.AssessmentAttempt>(data['data']);
    }
    if (dataClassName == 'AssessmentErrorReason') {
      return deserialize<_iw3dq9zb.AssessmentErrorReason>(data['data']);
    }
    if (dataClassName == 'AssessmentException') {
      return deserialize<_it5nsc11.AssessmentException>(data['data']);
    }
    if (dataClassName == 'AssessmentGenerationConfig') {
      return deserialize<_i2f22ew0.AssessmentGenerationConfig>(data['data']);
    }
    if (dataClassName == 'AssessmentQuestion') {
      return deserialize<_i1om7b3r.AssessmentQuestion>(data['data']);
    }
    if (dataClassName == 'AssessmentStatus') {
      return deserialize<_if9yfd0s.AssessmentStatus>(data['data']);
    }
    if (dataClassName == 'AssessmentSummaryDto') {
      return deserialize<_ir4c8tyt.AssessmentSummaryDto>(data['data']);
    }
    if (dataClassName == 'AssessmentType') {
      return deserialize<_i7fio9nv.AssessmentType>(data['data']);
    }
    if (dataClassName == 'AttemptAnswer') {
      return deserialize<_ijz8ddgv.AttemptAnswer>(data['data']);
    }
    if (dataClassName == 'AttemptResultDto') {
      return deserialize<_ie9zz31e.AttemptResultDto>(data['data']);
    }
    if (dataClassName == 'AttemptSessionDto') {
      return deserialize<_ime1wqxp.AttemptSessionDto>(data['data']);
    }
    if (dataClassName == 'AttemptStatus') {
      return deserialize<_iytmljcm.AttemptStatus>(data['data']);
    }
    if (dataClassName == 'AttemptSummaryDto') {
      return deserialize<_ixti8zzg.AttemptSummaryDto>(data['data']);
    }
    if (dataClassName == 'GradedAnswerDto') {
      return deserialize<_iptp22ci.GradedAnswerDto>(data['data']);
    }
    if (dataClassName == 'GradingStatus') {
      return deserialize<_iw269xg0.GradingStatus>(data['data']);
    }
    if (dataClassName == 'Question') {
      return deserialize<_i9qay5fk.Question>(data['data']);
    }
    if (dataClassName == 'QuestionOption') {
      return deserialize<_iumw7lsz.QuestionOption>(data['data']);
    }
    if (dataClassName == 'QuestionType') {
      return deserialize<_if81j4yg.QuestionType>(data['data']);
    }
    if (dataClassName == 'SaveAnswerRequest') {
      return deserialize<_i7lkicla.SaveAnswerRequest>(data['data']);
    }
    if (dataClassName == 'SavedAnswerDto') {
      return deserialize<_icnfo8ar.SavedAnswerDto>(data['data']);
    }
    if (dataClassName == 'StudentAssessmentDto') {
      return deserialize<_i4susujs.StudentAssessmentDto>(data['data']);
    }
    if (dataClassName == 'StudentQuestionDto') {
      return deserialize<_i9vhnns0.StudentQuestionDto>(data['data']);
    }
    if (dataClassName == 'StudentQuestionOptionDto') {
      return deserialize<_i4gsj746.StudentQuestionOptionDto>(data['data']);
    }
    if (dataClassName == 'TeacherAssessmentDetailDto') {
      return deserialize<_ifqr3v4l.TeacherAssessmentDetailDto>(data['data']);
    }
    if (dataClassName == 'TeacherQuestionDto') {
      return deserialize<_iibd0sxa.TeacherQuestionDto>(data['data']);
    }
    if (dataClassName == 'TeacherQuestionOptionDto') {
      return deserialize<_i637aucf.TeacherQuestionOptionDto>(data['data']);
    }
    if (dataClassName == 'AppRole') {
      return deserialize<_iqmamw72.AppRole>(data['data']);
    }
    if (dataClassName == 'AppUser') {
      return deserialize<_im7oiih1.AppUser>(data['data']);
    }
    if (dataClassName == 'AuditLog') {
      return deserialize<_ikxs84tj.AuditLog>(data['data']);
    }
    if (dataClassName == 'TeacherInvite') {
      return deserialize<_ibowb1g8.TeacherInvite>(data['data']);
    }
    if (dataClassName == 'TeacherInviteAcceptanceDto') {
      return deserialize<_i5q9gf3p.TeacherInviteAcceptanceDto>(data['data']);
    }
    if (dataClassName == 'TeacherInviteErrorReason') {
      return deserialize<_inv5u5ki.TeacherInviteErrorReason>(data['data']);
    }
    if (dataClassName == 'TeacherInviteException') {
      return deserialize<_io9k8gv3.TeacherInviteException>(data['data']);
    }
    if (dataClassName == 'TeacherInviteIssueResultDto') {
      return deserialize<_ipjkiofy.TeacherInviteIssueResultDto>(data['data']);
    }
    if (dataClassName == 'TeacherInviteStatus') {
      return deserialize<_iojn8553.TeacherInviteStatus>(data['data']);
    }
    if (dataClassName == 'TeacherInviteSummaryDto') {
      return deserialize<_i59dku0x.TeacherInviteSummaryDto>(data['data']);
    }
    if (dataClassName == 'AiJob') {
      return deserialize<_itrsxcka.AiJob>(data['data']);
    }
    if (dataClassName == 'AiJobDto') {
      return deserialize<_iqvs9cgv.AiJobDto>(data['data']);
    }
    if (dataClassName == 'AiJobStatus') {
      return deserialize<_i81a1c5j.AiJobStatus>(data['data']);
    }
    if (dataClassName == 'AiUsageLedger') {
      return deserialize<_i0a1zl0c.AiUsageLedger>(data['data']);
    }
    if (dataClassName == 'Concept') {
      return deserialize<_i3agvwpm.Concept>(data['data']);
    }
    if (dataClassName == 'ConceptDto') {
      return deserialize<_i8vvg7r5.ConceptDto>(data['data']);
    }
    if (dataClassName == 'ConceptErrorReason') {
      return deserialize<_i6gxd1ah.ConceptErrorReason>(data['data']);
    }
    if (dataClassName == 'ConceptException') {
      return deserialize<_iwtetehz.ConceptException>(data['data']);
    }
    if (dataClassName == 'ConceptGraphDto') {
      return deserialize<_i4325ict.ConceptGraphDto>(data['data']);
    }
    if (dataClassName == 'ConceptPrerequisite') {
      return deserialize<_iij7jxlx.ConceptPrerequisite>(data['data']);
    }
    if (dataClassName == 'ConceptPrerequisiteEdgeDto') {
      return deserialize<_ietp8xso.ConceptPrerequisiteEdgeDto>(data['data']);
    }
    if (dataClassName == 'ConceptReviewRequest') {
      return deserialize<_i910q4f4.ConceptReviewRequest>(data['data']);
    }
    if (dataClassName == 'ConceptSourceRefDto') {
      return deserialize<_i3e9kz02.ConceptSourceRefDto>(data['data']);
    }
    if (dataClassName == 'ConceptSourceReference') {
      return deserialize<_i5n9xs4b.ConceptSourceReference>(data['data']);
    }
    if (dataClassName == 'ConceptStatus') {
      return deserialize<_ibmze91u.ConceptStatus>(data['data']);
    }
    if (dataClassName == 'DifficultyLevel') {
      return deserialize<_iovql1xu.DifficultyLevel>(data['data']);
    }
    if (dataClassName == 'Course') {
      return deserialize<_imxyezco.Course>(data['data']);
    }
    if (dataClassName == 'CourseCatalogItemDto') {
      return deserialize<_iuijhtna.CourseCatalogItemDto>(data['data']);
    }
    if (dataClassName == 'CourseDetailDto') {
      return deserialize<_irbyrwct.CourseDetailDto>(data['data']);
    }
    if (dataClassName == 'CourseEnrollment') {
      return deserialize<_i74gf0zt.CourseEnrollment>(data['data']);
    }
    if (dataClassName == 'CourseErrorReason') {
      return deserialize<_iy4l7uu8.CourseErrorReason>(data['data']);
    }
    if (dataClassName == 'CourseException') {
      return deserialize<_iprl2rlu.CourseException>(data['data']);
    }
    if (dataClassName == 'CourseRequest') {
      return deserialize<_iykuo6mr.CourseRequest>(data['data']);
    }
    if (dataClassName == 'EnrolledCourseSummaryDto') {
      return deserialize<_ia7nyq7e.EnrolledCourseSummaryDto>(data['data']);
    }
    if (dataClassName == 'EnrollmentDto') {
      return deserialize<_ih5yox61.EnrollmentDto>(data['data']);
    }
    if (dataClassName == 'EnrollmentStatus') {
      return deserialize<_itq1p8lk.EnrollmentStatus>(data['data']);
    }
    if (dataClassName == 'Subject') {
      return deserialize<_ifxmstrh.Subject>(data['data']);
    }
    if (dataClassName == 'SubjectDto') {
      return deserialize<_izh658qz.SubjectDto>(data['data']);
    }
    if (dataClassName == 'SubjectRequest') {
      return deserialize<_i7nhprtn.SubjectRequest>(data['data']);
    }
    if (dataClassName == 'TeacherCourseSummaryDto') {
      return deserialize<_ix8x3p4s.TeacherCourseSummaryDto>(data['data']);
    }
    if (dataClassName == 'AssessmentScheduleStatus') {
      return deserialize<_iqk03zbk.AssessmentScheduleStatus>(data['data']);
    }
    if (dataClassName == 'DashboardErrorReason') {
      return deserialize<_ig9kalt5.DashboardErrorReason>(data['data']);
    }
    if (dataClassName == 'DashboardException') {
      return deserialize<_i2k2r1kg.DashboardException>(data['data']);
    }
    if (dataClassName == 'LearningActivity') {
      return deserialize<_iamxozg5.LearningActivity>(data['data']);
    }
    if (dataClassName == 'LearningActivityDto') {
      return deserialize<_i4dix5dq.LearningActivityDto>(data['data']);
    }
    if (dataClassName == 'LearningActivityType') {
      return deserialize<_ikpq7mdx.LearningActivityType>(data['data']);
    }
    if (dataClassName == 'LearningOverviewMetricsDto') {
      return deserialize<_inbx9fvb.LearningOverviewMetricsDto>(data['data']);
    }
    if (dataClassName == 'PaginatedActivitiesDto') {
      return deserialize<_iowl8cus.PaginatedActivitiesDto>(data['data']);
    }
    if (dataClassName == 'ProgressTrendPointDto') {
      return deserialize<_ik6pfex9.ProgressTrendPointDto>(data['data']);
    }
    if (dataClassName == 'RecommendationPriority') {
      return deserialize<_icoo0upr.RecommendationPriority>(data['data']);
    }
    if (dataClassName == 'RecommendedActivityDto') {
      return deserialize<_igpy2bks.RecommendedActivityDto>(data['data']);
    }
    if (dataClassName == 'RecommendedActivityKind') {
      return deserialize<_iltenmaw.RecommendedActivityKind>(data['data']);
    }
    if (dataClassName == 'StudentDashboardDto') {
      return deserialize<_irtdcjzk.StudentDashboardDto>(data['data']);
    }
    if (dataClassName == 'UpcomingAssessmentDto') {
      return deserialize<_ie4doe03.UpcomingAssessmentDto>(data['data']);
    }
    if (dataClassName == 'WeakConceptItemDto') {
      return deserialize<_irtmexvu.WeakConceptItemDto>(data['data']);
    }
    if (dataClassName == 'DiagnosisErrorReason') {
      return deserialize<_ic09kbk7.DiagnosisErrorReason>(data['data']);
    }
    if (dataClassName == 'DiagnosisException') {
      return deserialize<_ilk6kymd.DiagnosisException>(data['data']);
    }
    if (dataClassName == 'DiagnosisSummaryDto') {
      return deserialize<_i8ch5yox.DiagnosisSummaryDto>(data['data']);
    }
    if (dataClassName == 'GapEvidenceType') {
      return deserialize<_iwb8ug8h.GapEvidenceType>(data['data']);
    }
    if (dataClassName == 'GapSeverity') {
      return deserialize<_iieq5yjw.GapSeverity>(data['data']);
    }
    if (dataClassName == 'GapStatus') {
      return deserialize<_ieultaxp.GapStatus>(data['data']);
    }
    if (dataClassName == 'KnowledgeGap') {
      return deserialize<_icdwbzm9.KnowledgeGap>(data['data']);
    }
    if (dataClassName == 'KnowledgeGapDto') {
      return deserialize<_iueen71m.KnowledgeGapDto>(data['data']);
    }
    if (dataClassName == 'KnowledgeGapEvidence') {
      return deserialize<_ikopb5z6.KnowledgeGapEvidence>(data['data']);
    }
    if (dataClassName == 'KnowledgeGapEvidenceDto') {
      return deserialize<_ic3felaj.KnowledgeGapEvidenceDto>(data['data']);
    }
    if (dataClassName == 'KnowledgeGapRelationship') {
      return deserialize<_ijpp2w9f.KnowledgeGapRelationship>(data['data']);
    }
    if (dataClassName == 'PrerequisiteGapLinkDto') {
      return deserialize<_iximk9ms.PrerequisiteGapLinkDto>(data['data']);
    }
    if (dataClassName == 'TeacherConceptGapStatDto') {
      return deserialize<_ixow1iu4.TeacherConceptGapStatDto>(data['data']);
    }
    if (dataClassName == 'TeacherCourseGapSummaryDto') {
      return deserialize<_ikt51usp.TeacherCourseGapSummaryDto>(data['data']);
    }
    if (dataClassName == 'CourseDocument') {
      return deserialize<_ie7rwf01.CourseDocument>(data['data']);
    }
    if (dataClassName == 'CourseDocumentDto') {
      return deserialize<_imodvbdx.CourseDocumentDto>(data['data']);
    }
    if (dataClassName == 'DocumentChunk') {
      return deserialize<_ikjplifs.DocumentChunk>(data['data']);
    }
    if (dataClassName == 'DocumentDownloadUrlDto') {
      return deserialize<_it4ng9cm.DocumentDownloadUrlDto>(data['data']);
    }
    if (dataClassName == 'DocumentErrorReason') {
      return deserialize<_insa7xzl.DocumentErrorReason>(data['data']);
    }
    if (dataClassName == 'DocumentException') {
      return deserialize<_i35in0ti.DocumentException>(data['data']);
    }
    if (dataClassName == 'DocumentStatus') {
      return deserialize<_ir72qft0.DocumentStatus>(data['data']);
    }
    if (dataClassName == 'DocumentStatusDto') {
      return deserialize<_i5afs3up.DocumentStatusDto>(data['data']);
    }
    if (dataClassName == 'DocumentUploadTicketDto') {
      return deserialize<_iruds8cw.DocumentUploadTicketDto>(data['data']);
    }
    if (dataClassName == 'ConceptExtractionFutureCallExtractForJobModel') {
      return deserialize<
        _innw3y6z.ConceptExtractionFutureCallExtractForJobModel
      >(data['data']);
    }
    if (dataClassName == 'PdfIngestionFutureCallProcessDocumentModel') {
      return deserialize<_ilb7y3p2.PdfIngestionFutureCallProcessDocumentModel>(
        data['data'],
      );
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'MasteryBand') {
      return deserialize<_iwiuy48v.MasteryBand>(data['data']);
    }
    if (dataClassName == 'MasteryEvidenceInput') {
      return deserialize<_ia72u10n.MasteryEvidenceInput>(data['data']);
    }
    if (dataClassName == 'MasterySnapshot') {
      return deserialize<_ium0pwmw.MasterySnapshot>(data['data']);
    }
    if (dataClassName == 'CurrentUserState') {
      return deserialize<_i8dhwgez.CurrentUserState>(data['data']);
    }
    if (dataClassName == 'ProfileErrorReason') {
      return deserialize<_i038fbqq.ProfileErrorReason>(data['data']);
    }
    if (dataClassName == 'ProfileException') {
      return deserialize<_iv98knmr.ProfileException>(data['data']);
    }
    if (dataClassName == 'StudentProfile') {
      return deserialize<_ikrs0b0p.StudentProfile>(data['data']);
    }
    if (dataClassName == 'StudentProfileDto') {
      return deserialize<_is801upg.StudentProfileDto>(data['data']);
    }
    if (dataClassName == 'StudentProfileRequest') {
      return deserialize<_itruxixi.StudentProfileRequest>(data['data']);
    }
    if (dataClassName == 'ConceptImprovementDto') {
      return deserialize<_iwcb7vqi.ConceptImprovementDto>(data['data']);
    }
    if (dataClassName == 'CourseImprovementSummaryDto') {
      return deserialize<_ipu7wgsx.CourseImprovementSummaryDto>(data['data']);
    }
    if (dataClassName == 'ImprovementCategory') {
      return deserialize<_infabbk1.ImprovementCategory>(data['data']);
    }
    if (dataClassName == 'ImprovementSnapshot') {
      return deserialize<_iircr373.ImprovementSnapshot>(data['data']);
    }
    if (dataClassName == 'ImprovementTrendDto') {
      return deserialize<_ipo7b67k.ImprovementTrendDto>(data['data']);
    }
    if (dataClassName == 'ReassessmentConcept') {
      return deserialize<_iy9r1gxw.ReassessmentConcept>(data['data']);
    }
    if (dataClassName == 'ReassessmentDetailDto') {
      return deserialize<_iub7fv0m.ReassessmentDetailDto>(data['data']);
    }
    if (dataClassName == 'ReassessmentErrorReason') {
      return deserialize<_is4pk8ua.ReassessmentErrorReason>(data['data']);
    }
    if (dataClassName == 'ReassessmentException') {
      return deserialize<_iyvldmjk.ReassessmentException>(data['data']);
    }
    if (dataClassName == 'ReassessmentSession') {
      return deserialize<_isq4i3hq.ReassessmentSession>(data['data']);
    }
    if (dataClassName == 'ReassessmentStatus') {
      return deserialize<_ihvzya19.ReassessmentStatus>(data['data']);
    }
    if (dataClassName == 'ReassessmentSummaryDto') {
      return deserialize<_ihjq46oo.ReassessmentSummaryDto>(data['data']);
    }
    if (dataClassName == 'StudentImprovementHistoryDto') {
      return deserialize<_i4ci5lk9.StudentImprovementHistoryDto>(data['data']);
    }
    if (dataClassName == 'AssignInterventionRequest') {
      return deserialize<_i6hjwpja.AssignInterventionRequest>(data['data']);
    }
    if (dataClassName == 'PaginatedTeacherRecoveryPlansDto') {
      return deserialize<_iodlc1nw.PaginatedTeacherRecoveryPlansDto>(
        data['data'],
      );
    }
    if (dataClassName == 'RecoveryActivity') {
      return deserialize<_iqy746v1.RecoveryActivity>(data['data']);
    }
    if (dataClassName == 'RecoveryActivityDto') {
      return deserialize<_iox65pzp.RecoveryActivityDto>(data['data']);
    }
    if (dataClassName == 'RecoveryActivityEvidence') {
      return deserialize<_iet0ps63.RecoveryActivityEvidence>(data['data']);
    }
    if (dataClassName == 'RecoveryActivityStatus') {
      return deserialize<_iderlv2t.RecoveryActivityStatus>(data['data']);
    }
    if (dataClassName == 'RecoveryActivityType') {
      return deserialize<_ieg4v9jd.RecoveryActivityType>(data['data']);
    }
    if (dataClassName == 'RecoveryErrorReason') {
      return deserialize<_iuiu01y5.RecoveryErrorReason>(data['data']);
    }
    if (dataClassName == 'RecoveryException') {
      return deserialize<_i9ymesvc.RecoveryException>(data['data']);
    }
    if (dataClassName == 'RecoveryPlan') {
      return deserialize<_imkhz9gq.RecoveryPlan>(data['data']);
    }
    if (dataClassName == 'RecoveryPlanDetailDto') {
      return deserialize<_ij8ppnct.RecoveryPlanDetailDto>(data['data']);
    }
    if (dataClassName == 'RecoveryPlanStatus') {
      return deserialize<_i99cjf3m.RecoveryPlanStatus>(data['data']);
    }
    if (dataClassName == 'RecoveryPlanSummaryDto') {
      return deserialize<_iuu4yot2.RecoveryPlanSummaryDto>(data['data']);
    }
    if (dataClassName == 'RecoveryProgressDto') {
      return deserialize<_ier3q1yk.RecoveryProgressDto>(data['data']);
    }
    if (dataClassName == 'StudentStudyBudgetDto') {
      return deserialize<_i6vyml3j.StudentStudyBudgetDto>(data['data']);
    }
    if (dataClassName == 'TeacherActivityOverrideRequest') {
      return deserialize<_iy2h8688.TeacherActivityOverrideRequest>(
        data['data'],
      );
    }
    if (dataClassName == 'TeacherCohortRecoveryPlanItemDto') {
      return deserialize<_iift43pd.TeacherCohortRecoveryPlanItemDto>(
        data['data'],
      );
    }
    if (dataClassName == 'TeacherPlanNoteRequest') {
      return deserialize<_i2skjfzi.TeacherPlanNoteRequest>(data['data']);
    }
    if (dataClassName == 'TeacherRecoverySummaryDto') {
      return deserialize<_i6hkpnkb.TeacherRecoverySummaryDto>(data['data']);
    }
    if (dataClassName == 'UpdateRecoveryTaskRequest') {
      return deserialize<_iny6rl74.UpdateRecoveryTaskRequest>(data['data']);
    }
    if (dataClassName == 'PaginatedTeacherStudentsDto') {
      return deserialize<_isozjkv8.PaginatedTeacherStudentsDto>(data['data']);
    }
    if (dataClassName == 'TeacherAnalyticsErrorReason') {
      return deserialize<_ioa15ewl.TeacherAnalyticsErrorReason>(data['data']);
    }
    if (dataClassName == 'TeacherAnalyticsException') {
      return deserialize<_iajcjm52.TeacherAnalyticsException>(data['data']);
    }
    if (dataClassName == 'TeacherAssessmentAnalyticsDto') {
      return deserialize<_i47y743f.TeacherAssessmentAnalyticsDto>(data['data']);
    }
    if (dataClassName == 'TeacherConceptAnalyticsDto') {
      return deserialize<_iigmxx38.TeacherConceptAnalyticsDto>(data['data']);
    }
    if (dataClassName == 'TeacherCourseAnalyticsDto') {
      return deserialize<_ipj5uwh4.TeacherCourseAnalyticsDto>(data['data']);
    }
    if (dataClassName == 'TeacherDashboardDto') {
      return deserialize<_i276uiim.TeacherDashboardDto>(data['data']);
    }
    if (dataClassName == 'TeacherImprovementAnalyticsDto') {
      return deserialize<_i65b33t6.TeacherImprovementAnalyticsDto>(
        data['data'],
      );
    }
    if (dataClassName == 'TeacherStudentDetailDto') {
      return deserialize<_i8enarw1.TeacherStudentDetailDto>(data['data']);
    }
    if (dataClassName == 'TeacherStudentRowDto') {
      return deserialize<_i4f4p3cb.TeacherStudentRowDto>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('learnpulse', this);
    _iacs.Protocol().registerHostProtocol('learnpulse', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iiy5fmx3.Assessment:
        return _iiy5fmx3.Assessment.t;
      case _iclu3dkg.AssessmentAttempt:
        return _iclu3dkg.AssessmentAttempt.t;
      case _i1om7b3r.AssessmentQuestion:
        return _i1om7b3r.AssessmentQuestion.t;
      case _ijz8ddgv.AttemptAnswer:
        return _ijz8ddgv.AttemptAnswer.t;
      case _i9qay5fk.Question:
        return _i9qay5fk.Question.t;
      case _iumw7lsz.QuestionOption:
        return _iumw7lsz.QuestionOption.t;
      case _im7oiih1.AppUser:
        return _im7oiih1.AppUser.t;
      case _ikxs84tj.AuditLog:
        return _ikxs84tj.AuditLog.t;
      case _ibowb1g8.TeacherInvite:
        return _ibowb1g8.TeacherInvite.t;
      case _itrsxcka.AiJob:
        return _itrsxcka.AiJob.t;
      case _i0a1zl0c.AiUsageLedger:
        return _i0a1zl0c.AiUsageLedger.t;
      case _i3agvwpm.Concept:
        return _i3agvwpm.Concept.t;
      case _iij7jxlx.ConceptPrerequisite:
        return _iij7jxlx.ConceptPrerequisite.t;
      case _i5n9xs4b.ConceptSourceReference:
        return _i5n9xs4b.ConceptSourceReference.t;
      case _imxyezco.Course:
        return _imxyezco.Course.t;
      case _i74gf0zt.CourseEnrollment:
        return _i74gf0zt.CourseEnrollment.t;
      case _ifxmstrh.Subject:
        return _ifxmstrh.Subject.t;
      case _iamxozg5.LearningActivity:
        return _iamxozg5.LearningActivity.t;
      case _icdwbzm9.KnowledgeGap:
        return _icdwbzm9.KnowledgeGap.t;
      case _ikopb5z6.KnowledgeGapEvidence:
        return _ikopb5z6.KnowledgeGapEvidence.t;
      case _ijpp2w9f.KnowledgeGapRelationship:
        return _ijpp2w9f.KnowledgeGapRelationship.t;
      case _ie7rwf01.CourseDocument:
        return _ie7rwf01.CourseDocument.t;
      case _ikjplifs.DocumentChunk:
        return _ikjplifs.DocumentChunk.t;
      case _ia72u10n.MasteryEvidenceInput:
        return _ia72u10n.MasteryEvidenceInput.t;
      case _ium0pwmw.MasterySnapshot:
        return _ium0pwmw.MasterySnapshot.t;
      case _ikrs0b0p.StudentProfile:
        return _ikrs0b0p.StudentProfile.t;
      case _iircr373.ImprovementSnapshot:
        return _iircr373.ImprovementSnapshot.t;
      case _iy9r1gxw.ReassessmentConcept:
        return _iy9r1gxw.ReassessmentConcept.t;
      case _isq4i3hq.ReassessmentSession:
        return _isq4i3hq.ReassessmentSession.t;
      case _iqy746v1.RecoveryActivity:
        return _iqy746v1.RecoveryActivity.t;
      case _iet0ps63.RecoveryActivityEvidence:
        return _iet0ps63.RecoveryActivityEvidence.t;
      case _imkhz9gq.RecoveryPlan:
        return _imkhz9gq.RecoveryPlan.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'learnpulse';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
