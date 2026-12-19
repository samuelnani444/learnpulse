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
import 'package:learnpulse_client/src/protocol/assessments/models/assessment_summary_dto.dart'
    as _ilv8743q;
import 'package:learnpulse_client/src/protocol/assessments/models/attempt_summary_dto.dart'
    as _ip3dlqeg;
import 'package:learnpulse_client/src/protocol/concepts/models/concept_dto.dart'
    as _ild7lzom;
import 'package:learnpulse_client/src/protocol/courses/models/course_catalog_item_dto.dart'
    as _iv4wonca;
import 'package:learnpulse_client/src/protocol/courses/models/enrolled_course_summary_dto.dart'
    as _irjwvtlp;
import 'package:learnpulse_client/src/protocol/courses/models/enrollment_dto.dart'
    as _iqm6izxj;
import 'package:learnpulse_client/src/protocol/courses/models/subject_dto.dart'
    as _izzve7ho;
import 'package:learnpulse_client/src/protocol/courses/models/teacher_course_summary_dto.dart'
    as _ie0bqgrr;
import 'package:learnpulse_client/src/protocol/dashboard/models/progress_trend_point_dto.dart'
    as _ir498t68;
import 'package:learnpulse_client/src/protocol/dashboard/models/upcoming_assessment_dto.dart'
    as _i2rr3amn;
import 'package:learnpulse_client/src/protocol/dashboard/models/weak_concept_item_dto.dart'
    as _i37a9m1o;
import 'package:learnpulse_client/src/protocol/diagnosis/models/knowledge_gap_dto.dart'
    as _ibcym8v7;
import 'package:learnpulse_client/src/protocol/documents/models/course_document_dto.dart'
    as _i19fi97t;
import 'package:learnpulse_client/src/protocol/reassessment/models/improvement_trend_dto.dart'
    as _i0do5liu;
import 'package:learnpulse_client/src/protocol/reassessment/models/reassessment_summary_dto.dart'
    as _iemqt1zu;
import 'package:learnpulse_client/src/protocol/recovery/models/recovery_plan_summary_dto.dart'
    as _ibd1guh8;
import 'package:learnpulse_client/src/protocol/teacher_analytics/models/teacher_concept_analytics_dto.dart'
    as _i2mu6hjj;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'assessments/models/assessment_error_reason.dart' as _iw3dq9zb;
import 'assessments/models/assessment_exception.dart' as _it5nsc11;
import 'assessments/models/assessment_generation_config.dart' as _i2f22ew0;
import 'assessments/models/assessment_status.dart' as _if9yfd0s;
import 'assessments/models/assessment_summary_dto.dart' as _ir4c8tyt;
import 'assessments/models/assessment_type.dart' as _i7fio9nv;
import 'assessments/models/attempt_result_dto.dart' as _ie9zz31e;
import 'assessments/models/attempt_session_dto.dart' as _ime1wqxp;
import 'assessments/models/attempt_status.dart' as _iytmljcm;
import 'assessments/models/attempt_summary_dto.dart' as _ixti8zzg;
import 'assessments/models/graded_answer_dto.dart' as _iptp22ci;
import 'assessments/models/grading_status.dart' as _iw269xg0;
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
import 'auth/models/teacher_invite_acceptance_dto.dart' as _i5q9gf3p;
import 'auth/models/teacher_invite_error_reason.dart' as _inv5u5ki;
import 'auth/models/teacher_invite_exception.dart' as _io9k8gv3;
import 'auth/models/teacher_invite_status.dart' as _iojn8553;
import 'concepts/models/ai_job_dto.dart' as _iqvs9cgv;
import 'concepts/models/ai_job_status.dart' as _i81a1c5j;
import 'concepts/models/concept_dto.dart' as _i8vvg7r5;
import 'concepts/models/concept_error_reason.dart' as _i6gxd1ah;
import 'concepts/models/concept_exception.dart' as _iwtetehz;
import 'concepts/models/concept_graph_dto.dart' as _i4325ict;
import 'concepts/models/concept_prerequisite_edge_dto.dart' as _ietp8xso;
import 'concepts/models/concept_review_request.dart' as _i910q4f4;
import 'concepts/models/concept_source_ref_dto.dart' as _i3e9kz02;
import 'concepts/models/concept_status.dart' as _ibmze91u;
import 'concepts/models/difficulty_level.dart' as _iovql1xu;
import 'courses/models/course_catalog_item_dto.dart' as _iuijhtna;
import 'courses/models/course_detail_dto.dart' as _irbyrwct;
import 'courses/models/course_error_reason.dart' as _iy4l7uu8;
import 'courses/models/course_exception.dart' as _iprl2rlu;
import 'courses/models/course_request.dart' as _iykuo6mr;
import 'courses/models/enrolled_course_summary_dto.dart' as _ia7nyq7e;
import 'courses/models/enrollment_dto.dart' as _ih5yox61;
import 'courses/models/enrollment_status.dart' as _itq1p8lk;
import 'courses/models/subject_dto.dart' as _izh658qz;
import 'courses/models/subject_request.dart' as _i7nhprtn;
import 'courses/models/teacher_course_summary_dto.dart' as _ix8x3p4s;
import 'dashboard/models/assessment_schedule_status.dart' as _iqk03zbk;
import 'dashboard/models/dashboard_error_reason.dart' as _ig9kalt5;
import 'dashboard/models/dashboard_exception.dart' as _i2k2r1kg;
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
import 'diagnosis/models/knowledge_gap_dto.dart' as _iueen71m;
import 'diagnosis/models/knowledge_gap_evidence_dto.dart' as _ic3felaj;
import 'diagnosis/models/prerequisite_gap_link_dto.dart' as _iximk9ms;
import 'diagnosis/models/teacher_concept_gap_stat_dto.dart' as _ixow1iu4;
import 'diagnosis/models/teacher_course_gap_summary_dto.dart' as _ikt51usp;
import 'documents/models/course_document_dto.dart' as _imodvbdx;
import 'documents/models/document_download_url_dto.dart' as _it4ng9cm;
import 'documents/models/document_error_reason.dart' as _insa7xzl;
import 'documents/models/document_exception.dart' as _i35in0ti;
import 'documents/models/document_status.dart' as _ir72qft0;
import 'documents/models/document_status_dto.dart' as _i5afs3up;
import 'documents/models/document_upload_ticket_dto.dart' as _iruds8cw;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'mastery/models/mastery_band.dart' as _iwiuy48v;
import 'profile/models/current_user_state.dart' as _i8dhwgez;
import 'profile/models/profile_error_reason.dart' as _i038fbqq;
import 'profile/models/profile_exception.dart' as _iv98knmr;
import 'profile/models/student_profile_dto.dart' as _is801upg;
import 'profile/models/student_profile_request.dart' as _itruxixi;
import 'reassessment/models/concept_improvement_dto.dart' as _iwcb7vqi;
import 'reassessment/models/course_improvement_summary_dto.dart' as _ipu7wgsx;
import 'reassessment/models/improvement_category.dart' as _infabbk1;
import 'reassessment/models/improvement_trend_dto.dart' as _ipo7b67k;
import 'reassessment/models/reassessment_detail_dto.dart' as _iub7fv0m;
import 'reassessment/models/reassessment_error_reason.dart' as _is4pk8ua;
import 'reassessment/models/reassessment_exception.dart' as _iyvldmjk;
import 'reassessment/models/reassessment_status.dart' as _ihvzya19;
import 'reassessment/models/reassessment_summary_dto.dart' as _ihjq46oo;
import 'reassessment/models/student_improvement_history_dto.dart' as _i4ci5lk9;
import 'recovery/models/assign_intervention_request.dart' as _i6hjwpja;
import 'recovery/models/paginated_teacher_recovery_plans_dto.dart' as _iodlc1nw;
import 'recovery/models/recovery_activity_dto.dart' as _iox65pzp;
import 'recovery/models/recovery_activity_status.dart' as _iderlv2t;
import 'recovery/models/recovery_activity_type.dart' as _ieg4v9jd;
import 'recovery/models/recovery_error_reason.dart' as _iuiu01y5;
import 'recovery/models/recovery_exception.dart' as _i9ymesvc;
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
export 'assessments/models/assessment_error_reason.dart';
export 'assessments/models/assessment_exception.dart';
export 'assessments/models/assessment_generation_config.dart';
export 'assessments/models/assessment_status.dart';
export 'assessments/models/assessment_summary_dto.dart';
export 'assessments/models/assessment_type.dart';
export 'assessments/models/attempt_result_dto.dart';
export 'assessments/models/attempt_session_dto.dart';
export 'assessments/models/attempt_status.dart';
export 'assessments/models/attempt_summary_dto.dart';
export 'assessments/models/graded_answer_dto.dart';
export 'assessments/models/grading_status.dart';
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
export 'auth/models/teacher_invite_acceptance_dto.dart';
export 'auth/models/teacher_invite_error_reason.dart';
export 'auth/models/teacher_invite_exception.dart';
export 'auth/models/teacher_invite_status.dart';
export 'concepts/models/ai_job_dto.dart';
export 'concepts/models/ai_job_status.dart';
export 'concepts/models/concept_dto.dart';
export 'concepts/models/concept_error_reason.dart';
export 'concepts/models/concept_exception.dart';
export 'concepts/models/concept_graph_dto.dart';
export 'concepts/models/concept_prerequisite_edge_dto.dart';
export 'concepts/models/concept_review_request.dart';
export 'concepts/models/concept_source_ref_dto.dart';
export 'concepts/models/concept_status.dart';
export 'concepts/models/difficulty_level.dart';
export 'courses/models/course_catalog_item_dto.dart';
export 'courses/models/course_detail_dto.dart';
export 'courses/models/course_error_reason.dart';
export 'courses/models/course_exception.dart';
export 'courses/models/course_request.dart';
export 'courses/models/enrolled_course_summary_dto.dart';
export 'courses/models/enrollment_dto.dart';
export 'courses/models/enrollment_status.dart';
export 'courses/models/subject_dto.dart';
export 'courses/models/subject_request.dart';
export 'courses/models/teacher_course_summary_dto.dart';
export 'dashboard/models/assessment_schedule_status.dart';
export 'dashboard/models/dashboard_error_reason.dart';
export 'dashboard/models/dashboard_exception.dart';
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
export 'diagnosis/models/knowledge_gap_dto.dart';
export 'diagnosis/models/knowledge_gap_evidence_dto.dart';
export 'diagnosis/models/prerequisite_gap_link_dto.dart';
export 'diagnosis/models/teacher_concept_gap_stat_dto.dart';
export 'diagnosis/models/teacher_course_gap_summary_dto.dart';
export 'documents/models/course_document_dto.dart';
export 'documents/models/document_download_url_dto.dart';
export 'documents/models/document_error_reason.dart';
export 'documents/models/document_exception.dart';
export 'documents/models/document_status.dart';
export 'documents/models/document_status_dto.dart';
export 'documents/models/document_upload_ticket_dto.dart';
export 'greetings/greeting.dart';
export 'mastery/models/mastery_band.dart';
export 'profile/models/current_user_state.dart';
export 'profile/models/profile_error_reason.dart';
export 'profile/models/profile_exception.dart';
export 'profile/models/student_profile_dto.dart';
export 'profile/models/student_profile_request.dart';
export 'reassessment/models/concept_improvement_dto.dart';
export 'reassessment/models/course_improvement_summary_dto.dart';
export 'reassessment/models/improvement_category.dart';
export 'reassessment/models/improvement_trend_dto.dart';
export 'reassessment/models/reassessment_detail_dto.dart';
export 'reassessment/models/reassessment_error_reason.dart';
export 'reassessment/models/reassessment_exception.dart';
export 'reassessment/models/reassessment_status.dart';
export 'reassessment/models/reassessment_summary_dto.dart';
export 'reassessment/models/student_improvement_history_dto.dart';
export 'recovery/models/assign_intervention_request.dart';
export 'recovery/models/paginated_teacher_recovery_plans_dto.dart';
export 'recovery/models/recovery_activity_dto.dart';
export 'recovery/models/recovery_activity_status.dart';
export 'recovery/models/recovery_activity_type.dart';
export 'recovery/models/recovery_error_reason.dart';
export 'recovery/models/recovery_exception.dart';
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iw3dq9zb.AssessmentErrorReason>,
          _isc.getType<_it5nsc11.AssessmentException>,
          _isc.getType<_i2f22ew0.AssessmentGenerationConfig>,
          _isc.getType<_if9yfd0s.AssessmentStatus>,
          _isc.getType<_ir4c8tyt.AssessmentSummaryDto>,
          _isc.getType<_i7fio9nv.AssessmentType>,
          _isc.getType<_ie9zz31e.AttemptResultDto>,
          _isc.getType<_ime1wqxp.AttemptSessionDto>,
          _isc.getType<_iytmljcm.AttemptStatus>,
          _isc.getType<_ixti8zzg.AttemptSummaryDto>,
          _isc.getType<_iptp22ci.GradedAnswerDto>,
          _isc.getType<_iw269xg0.GradingStatus>,
          _isc.getType<_if81j4yg.QuestionType>,
          _isc.getType<_i7lkicla.SaveAnswerRequest>,
          _isc.getType<_icnfo8ar.SavedAnswerDto>,
          _isc.getType<_i4susujs.StudentAssessmentDto>,
          _isc.getType<_i9vhnns0.StudentQuestionDto>,
          _isc.getType<_i4gsj746.StudentQuestionOptionDto>,
          _isc.getType<_ifqr3v4l.TeacherAssessmentDetailDto>,
          _isc.getType<_iibd0sxa.TeacherQuestionDto>,
          _isc.getType<_i637aucf.TeacherQuestionOptionDto>,
          _isc.getType<_iqmamw72.AppRole>,
          _isc.getType<_i5q9gf3p.TeacherInviteAcceptanceDto>,
          _isc.getType<_inv5u5ki.TeacherInviteErrorReason>,
          _isc.getType<_io9k8gv3.TeacherInviteException>,
          _isc.getType<_iojn8553.TeacherInviteStatus>,
          _isc.getType<_iqvs9cgv.AiJobDto>,
          _isc.getType<_i81a1c5j.AiJobStatus>,
          _isc.getType<_i8vvg7r5.ConceptDto>,
          _isc.getType<_i6gxd1ah.ConceptErrorReason>,
          _isc.getType<_iwtetehz.ConceptException>,
          _isc.getType<_i4325ict.ConceptGraphDto>,
          _isc.getType<_ietp8xso.ConceptPrerequisiteEdgeDto>,
          _isc.getType<_i910q4f4.ConceptReviewRequest>,
          _isc.getType<_i3e9kz02.ConceptSourceRefDto>,
          _isc.getType<_ibmze91u.ConceptStatus>,
          _isc.getType<_iovql1xu.DifficultyLevel>,
          _isc.getType<_iuijhtna.CourseCatalogItemDto>,
          _isc.getType<_irbyrwct.CourseDetailDto>,
          _isc.getType<_iy4l7uu8.CourseErrorReason>,
          _isc.getType<_iprl2rlu.CourseException>,
          _isc.getType<_iykuo6mr.CourseRequest>,
          _isc.getType<_ia7nyq7e.EnrolledCourseSummaryDto>,
          _isc.getType<_ih5yox61.EnrollmentDto>,
          _isc.getType<_itq1p8lk.EnrollmentStatus>,
          _isc.getType<_izh658qz.SubjectDto>,
          _isc.getType<_i7nhprtn.SubjectRequest>,
          _isc.getType<_ix8x3p4s.TeacherCourseSummaryDto>,
          _isc.getType<_iqk03zbk.AssessmentScheduleStatus>,
          _isc.getType<_ig9kalt5.DashboardErrorReason>,
          _isc.getType<_i2k2r1kg.DashboardException>,
          _isc.getType<_i4dix5dq.LearningActivityDto>,
          _isc.getType<_ikpq7mdx.LearningActivityType>,
          _isc.getType<_inbx9fvb.LearningOverviewMetricsDto>,
          _isc.getType<_iowl8cus.PaginatedActivitiesDto>,
          _isc.getType<_ik6pfex9.ProgressTrendPointDto>,
          _isc.getType<_icoo0upr.RecommendationPriority>,
          _isc.getType<_igpy2bks.RecommendedActivityDto>,
          _isc.getType<_iltenmaw.RecommendedActivityKind>,
          _isc.getType<_irtdcjzk.StudentDashboardDto>,
          _isc.getType<_ie4doe03.UpcomingAssessmentDto>,
          _isc.getType<_irtmexvu.WeakConceptItemDto>,
          _isc.getType<_ic09kbk7.DiagnosisErrorReason>,
          _isc.getType<_ilk6kymd.DiagnosisException>,
          _isc.getType<_i8ch5yox.DiagnosisSummaryDto>,
          _isc.getType<_iwb8ug8h.GapEvidenceType>,
          _isc.getType<_iieq5yjw.GapSeverity>,
          _isc.getType<_ieultaxp.GapStatus>,
          _isc.getType<_iueen71m.KnowledgeGapDto>,
          _isc.getType<_ic3felaj.KnowledgeGapEvidenceDto>,
          _isc.getType<_iximk9ms.PrerequisiteGapLinkDto>,
          _isc.getType<_ixow1iu4.TeacherConceptGapStatDto>,
          _isc.getType<_ikt51usp.TeacherCourseGapSummaryDto>,
          _isc.getType<_imodvbdx.CourseDocumentDto>,
          _isc.getType<_it4ng9cm.DocumentDownloadUrlDto>,
          _isc.getType<_insa7xzl.DocumentErrorReason>,
          _isc.getType<_i35in0ti.DocumentException>,
          _isc.getType<_ir72qft0.DocumentStatus>,
          _isc.getType<_i5afs3up.DocumentStatusDto>,
          _isc.getType<_iruds8cw.DocumentUploadTicketDto>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_iwiuy48v.MasteryBand>,
          _isc.getType<_i8dhwgez.CurrentUserState>,
          _isc.getType<_i038fbqq.ProfileErrorReason>,
          _isc.getType<_iv98knmr.ProfileException>,
          _isc.getType<_is801upg.StudentProfileDto>,
          _isc.getType<_itruxixi.StudentProfileRequest>,
          _isc.getType<_iwcb7vqi.ConceptImprovementDto>,
          _isc.getType<_ipu7wgsx.CourseImprovementSummaryDto>,
          _isc.getType<_infabbk1.ImprovementCategory>,
          _isc.getType<_ipo7b67k.ImprovementTrendDto>,
          _isc.getType<_iub7fv0m.ReassessmentDetailDto>,
          _isc.getType<_is4pk8ua.ReassessmentErrorReason>,
          _isc.getType<_iyvldmjk.ReassessmentException>,
          _isc.getType<_ihvzya19.ReassessmentStatus>,
          _isc.getType<_ihjq46oo.ReassessmentSummaryDto>,
          _isc.getType<_i4ci5lk9.StudentImprovementHistoryDto>,
          _isc.getType<_i6hjwpja.AssignInterventionRequest>,
          _isc.getType<_iodlc1nw.PaginatedTeacherRecoveryPlansDto>,
          _isc.getType<_iox65pzp.RecoveryActivityDto>,
          _isc.getType<_iderlv2t.RecoveryActivityStatus>,
          _isc.getType<_ieg4v9jd.RecoveryActivityType>,
          _isc.getType<_iuiu01y5.RecoveryErrorReason>,
          _isc.getType<_i9ymesvc.RecoveryException>,
          _isc.getType<_ij8ppnct.RecoveryPlanDetailDto>,
          _isc.getType<_i99cjf3m.RecoveryPlanStatus>,
          _isc.getType<_iuu4yot2.RecoveryPlanSummaryDto>,
          _isc.getType<_ier3q1yk.RecoveryProgressDto>,
          _isc.getType<_i6vyml3j.StudentStudyBudgetDto>,
          _isc.getType<_iy2h8688.TeacherActivityOverrideRequest>,
          _isc.getType<_iift43pd.TeacherCohortRecoveryPlanItemDto>,
          _isc.getType<_i2skjfzi.TeacherPlanNoteRequest>,
          _isc.getType<_i6hkpnkb.TeacherRecoverySummaryDto>,
          _isc.getType<_iny6rl74.UpdateRecoveryTaskRequest>,
          _isc.getType<_isozjkv8.PaginatedTeacherStudentsDto>,
          _isc.getType<_ioa15ewl.TeacherAnalyticsErrorReason>,
          _isc.getType<_iajcjm52.TeacherAnalyticsException>,
          _isc.getType<_i47y743f.TeacherAssessmentAnalyticsDto>,
          _isc.getType<_iigmxx38.TeacherConceptAnalyticsDto>,
          _isc.getType<_ipj5uwh4.TeacherCourseAnalyticsDto>,
          _isc.getType<_i276uiim.TeacherDashboardDto>,
          _isc.getType<_i65b33t6.TeacherImprovementAnalyticsDto>,
          _isc.getType<_i8enarw1.TeacherStudentDetailDto>,
          _isc.getType<_i4f4p3cb.TeacherStudentRowDto>,
          _isc.getType<_iw3dq9zb.AssessmentErrorReason?>,
          _isc.getType<_it5nsc11.AssessmentException?>,
          _isc.getType<_i2f22ew0.AssessmentGenerationConfig?>,
          _isc.getType<_if9yfd0s.AssessmentStatus?>,
          _isc.getType<_ir4c8tyt.AssessmentSummaryDto?>,
          _isc.getType<_i7fio9nv.AssessmentType?>,
          _isc.getType<_ie9zz31e.AttemptResultDto?>,
          _isc.getType<_ime1wqxp.AttemptSessionDto?>,
          _isc.getType<_iytmljcm.AttemptStatus?>,
          _isc.getType<_ixti8zzg.AttemptSummaryDto?>,
          _isc.getType<_iptp22ci.GradedAnswerDto?>,
          _isc.getType<_iw269xg0.GradingStatus?>,
          _isc.getType<_if81j4yg.QuestionType?>,
          _isc.getType<_i7lkicla.SaveAnswerRequest?>,
          _isc.getType<_icnfo8ar.SavedAnswerDto?>,
          _isc.getType<_i4susujs.StudentAssessmentDto?>,
          _isc.getType<_i9vhnns0.StudentQuestionDto?>,
          _isc.getType<_i4gsj746.StudentQuestionOptionDto?>,
          _isc.getType<_ifqr3v4l.TeacherAssessmentDetailDto?>,
          _isc.getType<_iibd0sxa.TeacherQuestionDto?>,
          _isc.getType<_i637aucf.TeacherQuestionOptionDto?>,
          _isc.getType<_iqmamw72.AppRole?>,
          _isc.getType<_i5q9gf3p.TeacherInviteAcceptanceDto?>,
          _isc.getType<_inv5u5ki.TeacherInviteErrorReason?>,
          _isc.getType<_io9k8gv3.TeacherInviteException?>,
          _isc.getType<_iojn8553.TeacherInviteStatus?>,
          _isc.getType<_iqvs9cgv.AiJobDto?>,
          _isc.getType<_i81a1c5j.AiJobStatus?>,
          _isc.getType<_i8vvg7r5.ConceptDto?>,
          _isc.getType<_i6gxd1ah.ConceptErrorReason?>,
          _isc.getType<_iwtetehz.ConceptException?>,
          _isc.getType<_i4325ict.ConceptGraphDto?>,
          _isc.getType<_ietp8xso.ConceptPrerequisiteEdgeDto?>,
          _isc.getType<_i910q4f4.ConceptReviewRequest?>,
          _isc.getType<_i3e9kz02.ConceptSourceRefDto?>,
          _isc.getType<_ibmze91u.ConceptStatus?>,
          _isc.getType<_iovql1xu.DifficultyLevel?>,
          _isc.getType<_iuijhtna.CourseCatalogItemDto?>,
          _isc.getType<_irbyrwct.CourseDetailDto?>,
          _isc.getType<_iy4l7uu8.CourseErrorReason?>,
          _isc.getType<_iprl2rlu.CourseException?>,
          _isc.getType<_iykuo6mr.CourseRequest?>,
          _isc.getType<_ia7nyq7e.EnrolledCourseSummaryDto?>,
          _isc.getType<_ih5yox61.EnrollmentDto?>,
          _isc.getType<_itq1p8lk.EnrollmentStatus?>,
          _isc.getType<_izh658qz.SubjectDto?>,
          _isc.getType<_i7nhprtn.SubjectRequest?>,
          _isc.getType<_ix8x3p4s.TeacherCourseSummaryDto?>,
          _isc.getType<_iqk03zbk.AssessmentScheduleStatus?>,
          _isc.getType<_ig9kalt5.DashboardErrorReason?>,
          _isc.getType<_i2k2r1kg.DashboardException?>,
          _isc.getType<_i4dix5dq.LearningActivityDto?>,
          _isc.getType<_ikpq7mdx.LearningActivityType?>,
          _isc.getType<_inbx9fvb.LearningOverviewMetricsDto?>,
          _isc.getType<_iowl8cus.PaginatedActivitiesDto?>,
          _isc.getType<_ik6pfex9.ProgressTrendPointDto?>,
          _isc.getType<_icoo0upr.RecommendationPriority?>,
          _isc.getType<_igpy2bks.RecommendedActivityDto?>,
          _isc.getType<_iltenmaw.RecommendedActivityKind?>,
          _isc.getType<_irtdcjzk.StudentDashboardDto?>,
          _isc.getType<_ie4doe03.UpcomingAssessmentDto?>,
          _isc.getType<_irtmexvu.WeakConceptItemDto?>,
          _isc.getType<_ic09kbk7.DiagnosisErrorReason?>,
          _isc.getType<_ilk6kymd.DiagnosisException?>,
          _isc.getType<_i8ch5yox.DiagnosisSummaryDto?>,
          _isc.getType<_iwb8ug8h.GapEvidenceType?>,
          _isc.getType<_iieq5yjw.GapSeverity?>,
          _isc.getType<_ieultaxp.GapStatus?>,
          _isc.getType<_iueen71m.KnowledgeGapDto?>,
          _isc.getType<_ic3felaj.KnowledgeGapEvidenceDto?>,
          _isc.getType<_iximk9ms.PrerequisiteGapLinkDto?>,
          _isc.getType<_ixow1iu4.TeacherConceptGapStatDto?>,
          _isc.getType<_ikt51usp.TeacherCourseGapSummaryDto?>,
          _isc.getType<_imodvbdx.CourseDocumentDto?>,
          _isc.getType<_it4ng9cm.DocumentDownloadUrlDto?>,
          _isc.getType<_insa7xzl.DocumentErrorReason?>,
          _isc.getType<_i35in0ti.DocumentException?>,
          _isc.getType<_ir72qft0.DocumentStatus?>,
          _isc.getType<_i5afs3up.DocumentStatusDto?>,
          _isc.getType<_iruds8cw.DocumentUploadTicketDto?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_iwiuy48v.MasteryBand?>,
          _isc.getType<_i8dhwgez.CurrentUserState?>,
          _isc.getType<_i038fbqq.ProfileErrorReason?>,
          _isc.getType<_iv98knmr.ProfileException?>,
          _isc.getType<_is801upg.StudentProfileDto?>,
          _isc.getType<_itruxixi.StudentProfileRequest?>,
          _isc.getType<_iwcb7vqi.ConceptImprovementDto?>,
          _isc.getType<_ipu7wgsx.CourseImprovementSummaryDto?>,
          _isc.getType<_infabbk1.ImprovementCategory?>,
          _isc.getType<_ipo7b67k.ImprovementTrendDto?>,
          _isc.getType<_iub7fv0m.ReassessmentDetailDto?>,
          _isc.getType<_is4pk8ua.ReassessmentErrorReason?>,
          _isc.getType<_iyvldmjk.ReassessmentException?>,
          _isc.getType<_ihvzya19.ReassessmentStatus?>,
          _isc.getType<_ihjq46oo.ReassessmentSummaryDto?>,
          _isc.getType<_i4ci5lk9.StudentImprovementHistoryDto?>,
          _isc.getType<_i6hjwpja.AssignInterventionRequest?>,
          _isc.getType<_iodlc1nw.PaginatedTeacherRecoveryPlansDto?>,
          _isc.getType<_iox65pzp.RecoveryActivityDto?>,
          _isc.getType<_iderlv2t.RecoveryActivityStatus?>,
          _isc.getType<_ieg4v9jd.RecoveryActivityType?>,
          _isc.getType<_iuiu01y5.RecoveryErrorReason?>,
          _isc.getType<_i9ymesvc.RecoveryException?>,
          _isc.getType<_ij8ppnct.RecoveryPlanDetailDto?>,
          _isc.getType<_i99cjf3m.RecoveryPlanStatus?>,
          _isc.getType<_iuu4yot2.RecoveryPlanSummaryDto?>,
          _isc.getType<_ier3q1yk.RecoveryProgressDto?>,
          _isc.getType<_i6vyml3j.StudentStudyBudgetDto?>,
          _isc.getType<_iy2h8688.TeacherActivityOverrideRequest?>,
          _isc.getType<_iift43pd.TeacherCohortRecoveryPlanItemDto?>,
          _isc.getType<_i2skjfzi.TeacherPlanNoteRequest?>,
          _isc.getType<_i6hkpnkb.TeacherRecoverySummaryDto?>,
          _isc.getType<_iny6rl74.UpdateRecoveryTaskRequest?>,
          _isc.getType<_isozjkv8.PaginatedTeacherStudentsDto?>,
          _isc.getType<_ioa15ewl.TeacherAnalyticsErrorReason?>,
          _isc.getType<_iajcjm52.TeacherAnalyticsException?>,
          _isc.getType<_i47y743f.TeacherAssessmentAnalyticsDto?>,
          _isc.getType<_iigmxx38.TeacherConceptAnalyticsDto?>,
          _isc.getType<_ipj5uwh4.TeacherCourseAnalyticsDto?>,
          _isc.getType<_i276uiim.TeacherDashboardDto?>,
          _isc.getType<_i65b33t6.TeacherImprovementAnalyticsDto?>,
          _isc.getType<_i8enarw1.TeacherStudentDetailDto?>,
          _isc.getType<_i4f4p3cb.TeacherStudentRowDto?>,
          _isc.getType<List<String>>,
          _isc.getType<List<String>?>,
          _isc.getType<List<_iptp22ci.GradedAnswerDto>>,
          _isc.getType<List<_icnfo8ar.SavedAnswerDto>>,
          _isc.getType<List<_i9vhnns0.StudentQuestionDto>>,
          _isc.getType<List<_i4gsj746.StudentQuestionOptionDto>>,
          _isc.getType<List<_iibd0sxa.TeacherQuestionDto>>,
          _isc.getType<List<_i637aucf.TeacherQuestionOptionDto>>,
          _isc.getType<List<_i3e9kz02.ConceptSourceRefDto>>,
          _isc.getType<List<_i8vvg7r5.ConceptDto>>,
          _isc.getType<List<_ietp8xso.ConceptPrerequisiteEdgeDto>>,
          _isc.getType<Map<String, int>>,
          _isc.getType<List<_i4dix5dq.LearningActivityDto>>,
          _isc.getType<List<_ia7nyq7e.EnrolledCourseSummaryDto>>,
          _isc.getType<List<_ie4doe03.UpcomingAssessmentDto>>,
          _isc.getType<List<_irtmexvu.WeakConceptItemDto>>,
          _isc.getType<List<_igpy2bks.RecommendedActivityDto>>,
          _isc.getType<List<_ik6pfex9.ProgressTrendPointDto>>,
          _isc.getType<List<_iximk9ms.PrerequisiteGapLinkDto>>,
          _isc.getType<List<_ic3felaj.KnowledgeGapEvidenceDto>>,
          _isc.getType<List<_ixow1iu4.TeacherConceptGapStatDto>>,
          _isc.getType<List<_iwcb7vqi.ConceptImprovementDto>>,
          _isc.getType<List<_ihjq46oo.ReassessmentSummaryDto>>,
          _isc.getType<List<_iift43pd.TeacherCohortRecoveryPlanItemDto>>,
          _isc.getType<List<_iox65pzp.RecoveryActivityDto>>,
          _isc.getType<List<_i4f4p3cb.TeacherStudentRowDto>>,
          _isc.getType<List<_ix8x3p4s.TeacherCourseSummaryDto>>,
          _isc.getType<List<_ixti8zzg.AttemptSummaryDto>>,
          _isc.getType<List<_iueen71m.KnowledgeGapDto>>,
          _isc.getType<List<_iuu4yot2.RecoveryPlanSummaryDto>>,
          _isc.getType<List<_ilv8743q.AssessmentSummaryDto>>,
          _isc.getType<List<_ip3dlqeg.AttemptSummaryDto>>,
          _isc.getType<List<_ild7lzom.ConceptDto>>,
          _isc.getType<List<_iv4wonca.CourseCatalogItemDto>>,
          _isc.getType<List<_irjwvtlp.EnrolledCourseSummaryDto>>,
          _isc.getType<List<_ie0bqgrr.TeacherCourseSummaryDto>>,
          _isc.getType<List<_izzve7ho.SubjectDto>>,
          _isc.getType<List<_iqm6izxj.EnrollmentDto>>,
          _isc.getType<List<_ir498t68.ProgressTrendPointDto>>,
          _isc.getType<List<_i37a9m1o.WeakConceptItemDto>>,
          _isc.getType<List<_i2rr3amn.UpcomingAssessmentDto>>,
          _isc.getType<List<_ibcym8v7.KnowledgeGapDto>>,
          _isc.getType<List<_i19fi97t.CourseDocumentDto>>,
          _isc.getType<List<_iemqt1zu.ReassessmentSummaryDto>>,
          _isc.getType<List<_i0do5liu.ImprovementTrendDto>>,
          _isc.getType<List<_ibd1guh8.RecoveryPlanSummaryDto>>,
          _isc.getType<List<_i2mu6hjj.TeacherConceptAnalyticsDto>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'AssessmentErrorReason',
          'AssessmentException',
          'AssessmentGenerationConfig',
          'AssessmentStatus',
          'AssessmentSummaryDto',
          'AssessmentType',
          'AttemptResultDto',
          'AttemptSessionDto',
          'AttemptStatus',
          'AttemptSummaryDto',
          'GradedAnswerDto',
          'GradingStatus',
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
          'TeacherInviteAcceptanceDto',
          'TeacherInviteErrorReason',
          'TeacherInviteException',
          'TeacherInviteStatus',
          'AiJobDto',
          'AiJobStatus',
          'ConceptDto',
          'ConceptErrorReason',
          'ConceptException',
          'ConceptGraphDto',
          'ConceptPrerequisiteEdgeDto',
          'ConceptReviewRequest',
          'ConceptSourceRefDto',
          'ConceptStatus',
          'DifficultyLevel',
          'CourseCatalogItemDto',
          'CourseDetailDto',
          'CourseErrorReason',
          'CourseException',
          'CourseRequest',
          'EnrolledCourseSummaryDto',
          'EnrollmentDto',
          'EnrollmentStatus',
          'SubjectDto',
          'SubjectRequest',
          'TeacherCourseSummaryDto',
          'AssessmentScheduleStatus',
          'DashboardErrorReason',
          'DashboardException',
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
          'KnowledgeGapDto',
          'KnowledgeGapEvidenceDto',
          'PrerequisiteGapLinkDto',
          'TeacherConceptGapStatDto',
          'TeacherCourseGapSummaryDto',
          'CourseDocumentDto',
          'DocumentDownloadUrlDto',
          'DocumentErrorReason',
          'DocumentException',
          'DocumentStatus',
          'DocumentStatusDto',
          'DocumentUploadTicketDto',
          'Greeting',
          'MasteryBand',
          'CurrentUserState',
          'ProfileErrorReason',
          'ProfileException',
          'StudentProfileDto',
          'StudentProfileRequest',
          'ConceptImprovementDto',
          'CourseImprovementSummaryDto',
          'ImprovementCategory',
          'ImprovementTrendDto',
          'ReassessmentDetailDto',
          'ReassessmentErrorReason',
          'ReassessmentException',
          'ReassessmentStatus',
          'ReassessmentSummaryDto',
          'StudentImprovementHistoryDto',
          'AssignInterventionRequest',
          'PaginatedTeacherRecoveryPlansDto',
          'RecoveryActivityDto',
          'RecoveryActivityStatus',
          'RecoveryActivityType',
          'RecoveryErrorReason',
          'RecoveryException',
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

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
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
    if (t == _if9yfd0s.AssessmentStatus) {
      return _if9yfd0s.AssessmentStatus.fromJson(data) as T;
    }
    if (t == _ir4c8tyt.AssessmentSummaryDto) {
      return _ir4c8tyt.AssessmentSummaryDto.fromJson(data) as T;
    }
    if (t == _i7fio9nv.AssessmentType) {
      return _i7fio9nv.AssessmentType.fromJson(data) as T;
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
    if (t == _i5q9gf3p.TeacherInviteAcceptanceDto) {
      return _i5q9gf3p.TeacherInviteAcceptanceDto.fromJson(data) as T;
    }
    if (t == _inv5u5ki.TeacherInviteErrorReason) {
      return _inv5u5ki.TeacherInviteErrorReason.fromJson(data) as T;
    }
    if (t == _io9k8gv3.TeacherInviteException) {
      return _io9k8gv3.TeacherInviteException.fromJson(data) as T;
    }
    if (t == _iojn8553.TeacherInviteStatus) {
      return _iojn8553.TeacherInviteStatus.fromJson(data) as T;
    }
    if (t == _iqvs9cgv.AiJobDto) {
      return _iqvs9cgv.AiJobDto.fromJson(data) as T;
    }
    if (t == _i81a1c5j.AiJobStatus) {
      return _i81a1c5j.AiJobStatus.fromJson(data) as T;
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
    if (t == _ietp8xso.ConceptPrerequisiteEdgeDto) {
      return _ietp8xso.ConceptPrerequisiteEdgeDto.fromJson(data) as T;
    }
    if (t == _i910q4f4.ConceptReviewRequest) {
      return _i910q4f4.ConceptReviewRequest.fromJson(data) as T;
    }
    if (t == _i3e9kz02.ConceptSourceRefDto) {
      return _i3e9kz02.ConceptSourceRefDto.fromJson(data) as T;
    }
    if (t == _ibmze91u.ConceptStatus) {
      return _ibmze91u.ConceptStatus.fromJson(data) as T;
    }
    if (t == _iovql1xu.DifficultyLevel) {
      return _iovql1xu.DifficultyLevel.fromJson(data) as T;
    }
    if (t == _iuijhtna.CourseCatalogItemDto) {
      return _iuijhtna.CourseCatalogItemDto.fromJson(data) as T;
    }
    if (t == _irbyrwct.CourseDetailDto) {
      return _irbyrwct.CourseDetailDto.fromJson(data) as T;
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
    if (t == _iueen71m.KnowledgeGapDto) {
      return _iueen71m.KnowledgeGapDto.fromJson(data) as T;
    }
    if (t == _ic3felaj.KnowledgeGapEvidenceDto) {
      return _ic3felaj.KnowledgeGapEvidenceDto.fromJson(data) as T;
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
    if (t == _imodvbdx.CourseDocumentDto) {
      return _imodvbdx.CourseDocumentDto.fromJson(data) as T;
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
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _iwiuy48v.MasteryBand) {
      return _iwiuy48v.MasteryBand.fromJson(data) as T;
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
    if (t == _ipo7b67k.ImprovementTrendDto) {
      return _ipo7b67k.ImprovementTrendDto.fromJson(data) as T;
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
    if (t == _iox65pzp.RecoveryActivityDto) {
      return _iox65pzp.RecoveryActivityDto.fromJson(data) as T;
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
    if (t == _isc.getType<_iw3dq9zb.AssessmentErrorReason?>()) {
      return (data != null
              ? _iw3dq9zb.AssessmentErrorReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_it5nsc11.AssessmentException?>()) {
      return (data != null
              ? _it5nsc11.AssessmentException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i2f22ew0.AssessmentGenerationConfig?>()) {
      return (data != null
              ? _i2f22ew0.AssessmentGenerationConfig.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_if9yfd0s.AssessmentStatus?>()) {
      return (data != null ? _if9yfd0s.AssessmentStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ir4c8tyt.AssessmentSummaryDto?>()) {
      return (data != null
              ? _ir4c8tyt.AssessmentSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i7fio9nv.AssessmentType?>()) {
      return (data != null ? _i7fio9nv.AssessmentType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ie9zz31e.AttemptResultDto?>()) {
      return (data != null ? _ie9zz31e.AttemptResultDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ime1wqxp.AttemptSessionDto?>()) {
      return (data != null ? _ime1wqxp.AttemptSessionDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iytmljcm.AttemptStatus?>()) {
      return (data != null ? _iytmljcm.AttemptStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ixti8zzg.AttemptSummaryDto?>()) {
      return (data != null ? _ixti8zzg.AttemptSummaryDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iptp22ci.GradedAnswerDto?>()) {
      return (data != null ? _iptp22ci.GradedAnswerDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iw269xg0.GradingStatus?>()) {
      return (data != null ? _iw269xg0.GradingStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_if81j4yg.QuestionType?>()) {
      return (data != null ? _if81j4yg.QuestionType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7lkicla.SaveAnswerRequest?>()) {
      return (data != null ? _i7lkicla.SaveAnswerRequest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_icnfo8ar.SavedAnswerDto?>()) {
      return (data != null ? _icnfo8ar.SavedAnswerDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4susujs.StudentAssessmentDto?>()) {
      return (data != null
              ? _i4susujs.StudentAssessmentDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i9vhnns0.StudentQuestionDto?>()) {
      return (data != null ? _i9vhnns0.StudentQuestionDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4gsj746.StudentQuestionOptionDto?>()) {
      return (data != null
              ? _i4gsj746.StudentQuestionOptionDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ifqr3v4l.TeacherAssessmentDetailDto?>()) {
      return (data != null
              ? _ifqr3v4l.TeacherAssessmentDetailDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iibd0sxa.TeacherQuestionDto?>()) {
      return (data != null ? _iibd0sxa.TeacherQuestionDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i637aucf.TeacherQuestionOptionDto?>()) {
      return (data != null
              ? _i637aucf.TeacherQuestionOptionDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iqmamw72.AppRole?>()) {
      return (data != null ? _iqmamw72.AppRole.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5q9gf3p.TeacherInviteAcceptanceDto?>()) {
      return (data != null
              ? _i5q9gf3p.TeacherInviteAcceptanceDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_inv5u5ki.TeacherInviteErrorReason?>()) {
      return (data != null
              ? _inv5u5ki.TeacherInviteErrorReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_io9k8gv3.TeacherInviteException?>()) {
      return (data != null
              ? _io9k8gv3.TeacherInviteException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iojn8553.TeacherInviteStatus?>()) {
      return (data != null
              ? _iojn8553.TeacherInviteStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iqvs9cgv.AiJobDto?>()) {
      return (data != null ? _iqvs9cgv.AiJobDto.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i81a1c5j.AiJobStatus?>()) {
      return (data != null ? _i81a1c5j.AiJobStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8vvg7r5.ConceptDto?>()) {
      return (data != null ? _i8vvg7r5.ConceptDto.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i6gxd1ah.ConceptErrorReason?>()) {
      return (data != null ? _i6gxd1ah.ConceptErrorReason.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwtetehz.ConceptException?>()) {
      return (data != null ? _iwtetehz.ConceptException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4325ict.ConceptGraphDto?>()) {
      return (data != null ? _i4325ict.ConceptGraphDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ietp8xso.ConceptPrerequisiteEdgeDto?>()) {
      return (data != null
              ? _ietp8xso.ConceptPrerequisiteEdgeDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i910q4f4.ConceptReviewRequest?>()) {
      return (data != null
              ? _i910q4f4.ConceptReviewRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i3e9kz02.ConceptSourceRefDto?>()) {
      return (data != null
              ? _i3e9kz02.ConceptSourceRefDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ibmze91u.ConceptStatus?>()) {
      return (data != null ? _ibmze91u.ConceptStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iovql1xu.DifficultyLevel?>()) {
      return (data != null ? _iovql1xu.DifficultyLevel.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iuijhtna.CourseCatalogItemDto?>()) {
      return (data != null
              ? _iuijhtna.CourseCatalogItemDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_irbyrwct.CourseDetailDto?>()) {
      return (data != null ? _irbyrwct.CourseDetailDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iy4l7uu8.CourseErrorReason?>()) {
      return (data != null ? _iy4l7uu8.CourseErrorReason.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iprl2rlu.CourseException?>()) {
      return (data != null ? _iprl2rlu.CourseException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iykuo6mr.CourseRequest?>()) {
      return (data != null ? _iykuo6mr.CourseRequest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ia7nyq7e.EnrolledCourseSummaryDto?>()) {
      return (data != null
              ? _ia7nyq7e.EnrolledCourseSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ih5yox61.EnrollmentDto?>()) {
      return (data != null ? _ih5yox61.EnrollmentDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_itq1p8lk.EnrollmentStatus?>()) {
      return (data != null ? _itq1p8lk.EnrollmentStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izh658qz.SubjectDto?>()) {
      return (data != null ? _izh658qz.SubjectDto.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7nhprtn.SubjectRequest?>()) {
      return (data != null ? _i7nhprtn.SubjectRequest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ix8x3p4s.TeacherCourseSummaryDto?>()) {
      return (data != null
              ? _ix8x3p4s.TeacherCourseSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iqk03zbk.AssessmentScheduleStatus?>()) {
      return (data != null
              ? _iqk03zbk.AssessmentScheduleStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ig9kalt5.DashboardErrorReason?>()) {
      return (data != null
              ? _ig9kalt5.DashboardErrorReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i2k2r1kg.DashboardException?>()) {
      return (data != null ? _i2k2r1kg.DashboardException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4dix5dq.LearningActivityDto?>()) {
      return (data != null
              ? _i4dix5dq.LearningActivityDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ikpq7mdx.LearningActivityType?>()) {
      return (data != null
              ? _ikpq7mdx.LearningActivityType.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_inbx9fvb.LearningOverviewMetricsDto?>()) {
      return (data != null
              ? _inbx9fvb.LearningOverviewMetricsDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iowl8cus.PaginatedActivitiesDto?>()) {
      return (data != null
              ? _iowl8cus.PaginatedActivitiesDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ik6pfex9.ProgressTrendPointDto?>()) {
      return (data != null
              ? _ik6pfex9.ProgressTrendPointDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_icoo0upr.RecommendationPriority?>()) {
      return (data != null
              ? _icoo0upr.RecommendationPriority.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_igpy2bks.RecommendedActivityDto?>()) {
      return (data != null
              ? _igpy2bks.RecommendedActivityDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iltenmaw.RecommendedActivityKind?>()) {
      return (data != null
              ? _iltenmaw.RecommendedActivityKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_irtdcjzk.StudentDashboardDto?>()) {
      return (data != null
              ? _irtdcjzk.StudentDashboardDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ie4doe03.UpcomingAssessmentDto?>()) {
      return (data != null
              ? _ie4doe03.UpcomingAssessmentDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_irtmexvu.WeakConceptItemDto?>()) {
      return (data != null ? _irtmexvu.WeakConceptItemDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ic09kbk7.DiagnosisErrorReason?>()) {
      return (data != null
              ? _ic09kbk7.DiagnosisErrorReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ilk6kymd.DiagnosisException?>()) {
      return (data != null ? _ilk6kymd.DiagnosisException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8ch5yox.DiagnosisSummaryDto?>()) {
      return (data != null
              ? _i8ch5yox.DiagnosisSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iwb8ug8h.GapEvidenceType?>()) {
      return (data != null ? _iwb8ug8h.GapEvidenceType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iieq5yjw.GapSeverity?>()) {
      return (data != null ? _iieq5yjw.GapSeverity.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ieultaxp.GapStatus?>()) {
      return (data != null ? _ieultaxp.GapStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iueen71m.KnowledgeGapDto?>()) {
      return (data != null ? _iueen71m.KnowledgeGapDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ic3felaj.KnowledgeGapEvidenceDto?>()) {
      return (data != null
              ? _ic3felaj.KnowledgeGapEvidenceDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iximk9ms.PrerequisiteGapLinkDto?>()) {
      return (data != null
              ? _iximk9ms.PrerequisiteGapLinkDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ixow1iu4.TeacherConceptGapStatDto?>()) {
      return (data != null
              ? _ixow1iu4.TeacherConceptGapStatDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ikt51usp.TeacherCourseGapSummaryDto?>()) {
      return (data != null
              ? _ikt51usp.TeacherCourseGapSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_imodvbdx.CourseDocumentDto?>()) {
      return (data != null ? _imodvbdx.CourseDocumentDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_it4ng9cm.DocumentDownloadUrlDto?>()) {
      return (data != null
              ? _it4ng9cm.DocumentDownloadUrlDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_insa7xzl.DocumentErrorReason?>()) {
      return (data != null
              ? _insa7xzl.DocumentErrorReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i35in0ti.DocumentException?>()) {
      return (data != null ? _i35in0ti.DocumentException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ir72qft0.DocumentStatus?>()) {
      return (data != null ? _ir72qft0.DocumentStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i5afs3up.DocumentStatusDto?>()) {
      return (data != null ? _i5afs3up.DocumentStatusDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iruds8cw.DocumentUploadTicketDto?>()) {
      return (data != null
              ? _iruds8cw.DocumentUploadTicketDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iwiuy48v.MasteryBand?>()) {
      return (data != null ? _iwiuy48v.MasteryBand.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8dhwgez.CurrentUserState?>()) {
      return (data != null ? _i8dhwgez.CurrentUserState.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i038fbqq.ProfileErrorReason?>()) {
      return (data != null ? _i038fbqq.ProfileErrorReason.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iv98knmr.ProfileException?>()) {
      return (data != null ? _iv98knmr.ProfileException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_is801upg.StudentProfileDto?>()) {
      return (data != null ? _is801upg.StudentProfileDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_itruxixi.StudentProfileRequest?>()) {
      return (data != null
              ? _itruxixi.StudentProfileRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iwcb7vqi.ConceptImprovementDto?>()) {
      return (data != null
              ? _iwcb7vqi.ConceptImprovementDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ipu7wgsx.CourseImprovementSummaryDto?>()) {
      return (data != null
              ? _ipu7wgsx.CourseImprovementSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_infabbk1.ImprovementCategory?>()) {
      return (data != null
              ? _infabbk1.ImprovementCategory.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ipo7b67k.ImprovementTrendDto?>()) {
      return (data != null
              ? _ipo7b67k.ImprovementTrendDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iub7fv0m.ReassessmentDetailDto?>()) {
      return (data != null
              ? _iub7fv0m.ReassessmentDetailDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_is4pk8ua.ReassessmentErrorReason?>()) {
      return (data != null
              ? _is4pk8ua.ReassessmentErrorReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iyvldmjk.ReassessmentException?>()) {
      return (data != null
              ? _iyvldmjk.ReassessmentException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ihvzya19.ReassessmentStatus?>()) {
      return (data != null ? _ihvzya19.ReassessmentStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ihjq46oo.ReassessmentSummaryDto?>()) {
      return (data != null
              ? _ihjq46oo.ReassessmentSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i4ci5lk9.StudentImprovementHistoryDto?>()) {
      return (data != null
              ? _i4ci5lk9.StudentImprovementHistoryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i6hjwpja.AssignInterventionRequest?>()) {
      return (data != null
              ? _i6hjwpja.AssignInterventionRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iodlc1nw.PaginatedTeacherRecoveryPlansDto?>()) {
      return (data != null
              ? _iodlc1nw.PaginatedTeacherRecoveryPlansDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iox65pzp.RecoveryActivityDto?>()) {
      return (data != null
              ? _iox65pzp.RecoveryActivityDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iderlv2t.RecoveryActivityStatus?>()) {
      return (data != null
              ? _iderlv2t.RecoveryActivityStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ieg4v9jd.RecoveryActivityType?>()) {
      return (data != null
              ? _ieg4v9jd.RecoveryActivityType.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iuiu01y5.RecoveryErrorReason?>()) {
      return (data != null
              ? _iuiu01y5.RecoveryErrorReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i9ymesvc.RecoveryException?>()) {
      return (data != null ? _i9ymesvc.RecoveryException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ij8ppnct.RecoveryPlanDetailDto?>()) {
      return (data != null
              ? _ij8ppnct.RecoveryPlanDetailDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i99cjf3m.RecoveryPlanStatus?>()) {
      return (data != null ? _i99cjf3m.RecoveryPlanStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iuu4yot2.RecoveryPlanSummaryDto?>()) {
      return (data != null
              ? _iuu4yot2.RecoveryPlanSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ier3q1yk.RecoveryProgressDto?>()) {
      return (data != null
              ? _ier3q1yk.RecoveryProgressDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i6vyml3j.StudentStudyBudgetDto?>()) {
      return (data != null
              ? _i6vyml3j.StudentStudyBudgetDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iy2h8688.TeacherActivityOverrideRequest?>()) {
      return (data != null
              ? _iy2h8688.TeacherActivityOverrideRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iift43pd.TeacherCohortRecoveryPlanItemDto?>()) {
      return (data != null
              ? _iift43pd.TeacherCohortRecoveryPlanItemDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i2skjfzi.TeacherPlanNoteRequest?>()) {
      return (data != null
              ? _i2skjfzi.TeacherPlanNoteRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i6hkpnkb.TeacherRecoverySummaryDto?>()) {
      return (data != null
              ? _i6hkpnkb.TeacherRecoverySummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iny6rl74.UpdateRecoveryTaskRequest?>()) {
      return (data != null
              ? _iny6rl74.UpdateRecoveryTaskRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_isozjkv8.PaginatedTeacherStudentsDto?>()) {
      return (data != null
              ? _isozjkv8.PaginatedTeacherStudentsDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ioa15ewl.TeacherAnalyticsErrorReason?>()) {
      return (data != null
              ? _ioa15ewl.TeacherAnalyticsErrorReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iajcjm52.TeacherAnalyticsException?>()) {
      return (data != null
              ? _iajcjm52.TeacherAnalyticsException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i47y743f.TeacherAssessmentAnalyticsDto?>()) {
      return (data != null
              ? _i47y743f.TeacherAssessmentAnalyticsDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iigmxx38.TeacherConceptAnalyticsDto?>()) {
      return (data != null
              ? _iigmxx38.TeacherConceptAnalyticsDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ipj5uwh4.TeacherCourseAnalyticsDto?>()) {
      return (data != null
              ? _ipj5uwh4.TeacherCourseAnalyticsDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i276uiim.TeacherDashboardDto?>()) {
      return (data != null
              ? _i276uiim.TeacherDashboardDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i65b33t6.TeacherImprovementAnalyticsDto?>()) {
      return (data != null
              ? _i65b33t6.TeacherImprovementAnalyticsDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i8enarw1.TeacherStudentDetailDto?>()) {
      return (data != null
              ? _i8enarw1.TeacherStudentDetailDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i4f4p3cb.TeacherStudentRowDto?>()) {
      return (data != null
              ? _i4f4p3cb.TeacherStudentRowDto.fromJson(data)
              : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _isc.getType<List<String>?>()) {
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
    if (t == List<_ilv8743q.AssessmentSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_ilv8743q.AssessmentSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ip3dlqeg.AttemptSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_ip3dlqeg.AttemptSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ild7lzom.ConceptDto>) {
      return (data as List)
              .map((e) => deserialize<_ild7lzom.ConceptDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iv4wonca.CourseCatalogItemDto>) {
      return (data as List)
              .map((e) => deserialize<_iv4wonca.CourseCatalogItemDto>(e))
              .toList()
          as T;
    }
    if (t == List<_irjwvtlp.EnrolledCourseSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_irjwvtlp.EnrolledCourseSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ie0bqgrr.TeacherCourseSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_ie0bqgrr.TeacherCourseSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_izzve7ho.SubjectDto>) {
      return (data as List)
              .map((e) => deserialize<_izzve7ho.SubjectDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iqm6izxj.EnrollmentDto>) {
      return (data as List)
              .map((e) => deserialize<_iqm6izxj.EnrollmentDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ir498t68.ProgressTrendPointDto>) {
      return (data as List)
              .map((e) => deserialize<_ir498t68.ProgressTrendPointDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i37a9m1o.WeakConceptItemDto>) {
      return (data as List)
              .map((e) => deserialize<_i37a9m1o.WeakConceptItemDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i2rr3amn.UpcomingAssessmentDto>) {
      return (data as List)
              .map((e) => deserialize<_i2rr3amn.UpcomingAssessmentDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ibcym8v7.KnowledgeGapDto>) {
      return (data as List)
              .map((e) => deserialize<_ibcym8v7.KnowledgeGapDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i19fi97t.CourseDocumentDto>) {
      return (data as List)
              .map((e) => deserialize<_i19fi97t.CourseDocumentDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iemqt1zu.ReassessmentSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_iemqt1zu.ReassessmentSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i0do5liu.ImprovementTrendDto>) {
      return (data as List)
              .map((e) => deserialize<_i0do5liu.ImprovementTrendDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ibd1guh8.RecoveryPlanSummaryDto>) {
      return (data as List)
              .map((e) => deserialize<_ibd1guh8.RecoveryPlanSummaryDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i2mu6hjj.TeacherConceptAnalyticsDto>) {
      return (data as List)
              .map((e) => deserialize<_i2mu6hjj.TeacherConceptAnalyticsDto>(e))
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
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iw3dq9zb.AssessmentErrorReason => 'AssessmentErrorReason',
      _it5nsc11.AssessmentException => 'AssessmentException',
      _i2f22ew0.AssessmentGenerationConfig => 'AssessmentGenerationConfig',
      _if9yfd0s.AssessmentStatus => 'AssessmentStatus',
      _ir4c8tyt.AssessmentSummaryDto => 'AssessmentSummaryDto',
      _i7fio9nv.AssessmentType => 'AssessmentType',
      _ie9zz31e.AttemptResultDto => 'AttemptResultDto',
      _ime1wqxp.AttemptSessionDto => 'AttemptSessionDto',
      _iytmljcm.AttemptStatus => 'AttemptStatus',
      _ixti8zzg.AttemptSummaryDto => 'AttemptSummaryDto',
      _iptp22ci.GradedAnswerDto => 'GradedAnswerDto',
      _iw269xg0.GradingStatus => 'GradingStatus',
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
      _i5q9gf3p.TeacherInviteAcceptanceDto => 'TeacherInviteAcceptanceDto',
      _inv5u5ki.TeacherInviteErrorReason => 'TeacherInviteErrorReason',
      _io9k8gv3.TeacherInviteException => 'TeacherInviteException',
      _iojn8553.TeacherInviteStatus => 'TeacherInviteStatus',
      _iqvs9cgv.AiJobDto => 'AiJobDto',
      _i81a1c5j.AiJobStatus => 'AiJobStatus',
      _i8vvg7r5.ConceptDto => 'ConceptDto',
      _i6gxd1ah.ConceptErrorReason => 'ConceptErrorReason',
      _iwtetehz.ConceptException => 'ConceptException',
      _i4325ict.ConceptGraphDto => 'ConceptGraphDto',
      _ietp8xso.ConceptPrerequisiteEdgeDto => 'ConceptPrerequisiteEdgeDto',
      _i910q4f4.ConceptReviewRequest => 'ConceptReviewRequest',
      _i3e9kz02.ConceptSourceRefDto => 'ConceptSourceRefDto',
      _ibmze91u.ConceptStatus => 'ConceptStatus',
      _iovql1xu.DifficultyLevel => 'DifficultyLevel',
      _iuijhtna.CourseCatalogItemDto => 'CourseCatalogItemDto',
      _irbyrwct.CourseDetailDto => 'CourseDetailDto',
      _iy4l7uu8.CourseErrorReason => 'CourseErrorReason',
      _iprl2rlu.CourseException => 'CourseException',
      _iykuo6mr.CourseRequest => 'CourseRequest',
      _ia7nyq7e.EnrolledCourseSummaryDto => 'EnrolledCourseSummaryDto',
      _ih5yox61.EnrollmentDto => 'EnrollmentDto',
      _itq1p8lk.EnrollmentStatus => 'EnrollmentStatus',
      _izh658qz.SubjectDto => 'SubjectDto',
      _i7nhprtn.SubjectRequest => 'SubjectRequest',
      _ix8x3p4s.TeacherCourseSummaryDto => 'TeacherCourseSummaryDto',
      _iqk03zbk.AssessmentScheduleStatus => 'AssessmentScheduleStatus',
      _ig9kalt5.DashboardErrorReason => 'DashboardErrorReason',
      _i2k2r1kg.DashboardException => 'DashboardException',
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
      _iueen71m.KnowledgeGapDto => 'KnowledgeGapDto',
      _ic3felaj.KnowledgeGapEvidenceDto => 'KnowledgeGapEvidenceDto',
      _iximk9ms.PrerequisiteGapLinkDto => 'PrerequisiteGapLinkDto',
      _ixow1iu4.TeacherConceptGapStatDto => 'TeacherConceptGapStatDto',
      _ikt51usp.TeacherCourseGapSummaryDto => 'TeacherCourseGapSummaryDto',
      _imodvbdx.CourseDocumentDto => 'CourseDocumentDto',
      _it4ng9cm.DocumentDownloadUrlDto => 'DocumentDownloadUrlDto',
      _insa7xzl.DocumentErrorReason => 'DocumentErrorReason',
      _i35in0ti.DocumentException => 'DocumentException',
      _ir72qft0.DocumentStatus => 'DocumentStatus',
      _i5afs3up.DocumentStatusDto => 'DocumentStatusDto',
      _iruds8cw.DocumentUploadTicketDto => 'DocumentUploadTicketDto',
      _izw8z7ou.Greeting => 'Greeting',
      _iwiuy48v.MasteryBand => 'MasteryBand',
      _i8dhwgez.CurrentUserState => 'CurrentUserState',
      _i038fbqq.ProfileErrorReason => 'ProfileErrorReason',
      _iv98knmr.ProfileException => 'ProfileException',
      _is801upg.StudentProfileDto => 'StudentProfileDto',
      _itruxixi.StudentProfileRequest => 'StudentProfileRequest',
      _iwcb7vqi.ConceptImprovementDto => 'ConceptImprovementDto',
      _ipu7wgsx.CourseImprovementSummaryDto => 'CourseImprovementSummaryDto',
      _infabbk1.ImprovementCategory => 'ImprovementCategory',
      _ipo7b67k.ImprovementTrendDto => 'ImprovementTrendDto',
      _iub7fv0m.ReassessmentDetailDto => 'ReassessmentDetailDto',
      _is4pk8ua.ReassessmentErrorReason => 'ReassessmentErrorReason',
      _iyvldmjk.ReassessmentException => 'ReassessmentException',
      _ihvzya19.ReassessmentStatus => 'ReassessmentStatus',
      _ihjq46oo.ReassessmentSummaryDto => 'ReassessmentSummaryDto',
      _i4ci5lk9.StudentImprovementHistoryDto => 'StudentImprovementHistoryDto',
      _i6hjwpja.AssignInterventionRequest => 'AssignInterventionRequest',
      _iodlc1nw.PaginatedTeacherRecoveryPlansDto =>
        'PaginatedTeacherRecoveryPlansDto',
      _iox65pzp.RecoveryActivityDto => 'RecoveryActivityDto',
      _iderlv2t.RecoveryActivityStatus => 'RecoveryActivityStatus',
      _ieg4v9jd.RecoveryActivityType => 'RecoveryActivityType',
      _iuiu01y5.RecoveryErrorReason => 'RecoveryErrorReason',
      _i9ymesvc.RecoveryException => 'RecoveryException',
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
      case _iw3dq9zb.AssessmentErrorReason():
        return 'AssessmentErrorReason';
      case _it5nsc11.AssessmentException():
        return 'AssessmentException';
      case _i2f22ew0.AssessmentGenerationConfig():
        return 'AssessmentGenerationConfig';
      case _if9yfd0s.AssessmentStatus():
        return 'AssessmentStatus';
      case _ir4c8tyt.AssessmentSummaryDto():
        return 'AssessmentSummaryDto';
      case _i7fio9nv.AssessmentType():
        return 'AssessmentType';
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
      case _i5q9gf3p.TeacherInviteAcceptanceDto():
        return 'TeacherInviteAcceptanceDto';
      case _inv5u5ki.TeacherInviteErrorReason():
        return 'TeacherInviteErrorReason';
      case _io9k8gv3.TeacherInviteException():
        return 'TeacherInviteException';
      case _iojn8553.TeacherInviteStatus():
        return 'TeacherInviteStatus';
      case _iqvs9cgv.AiJobDto():
        return 'AiJobDto';
      case _i81a1c5j.AiJobStatus():
        return 'AiJobStatus';
      case _i8vvg7r5.ConceptDto():
        return 'ConceptDto';
      case _i6gxd1ah.ConceptErrorReason():
        return 'ConceptErrorReason';
      case _iwtetehz.ConceptException():
        return 'ConceptException';
      case _i4325ict.ConceptGraphDto():
        return 'ConceptGraphDto';
      case _ietp8xso.ConceptPrerequisiteEdgeDto():
        return 'ConceptPrerequisiteEdgeDto';
      case _i910q4f4.ConceptReviewRequest():
        return 'ConceptReviewRequest';
      case _i3e9kz02.ConceptSourceRefDto():
        return 'ConceptSourceRefDto';
      case _ibmze91u.ConceptStatus():
        return 'ConceptStatus';
      case _iovql1xu.DifficultyLevel():
        return 'DifficultyLevel';
      case _iuijhtna.CourseCatalogItemDto():
        return 'CourseCatalogItemDto';
      case _irbyrwct.CourseDetailDto():
        return 'CourseDetailDto';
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
      case _iueen71m.KnowledgeGapDto():
        return 'KnowledgeGapDto';
      case _ic3felaj.KnowledgeGapEvidenceDto():
        return 'KnowledgeGapEvidenceDto';
      case _iximk9ms.PrerequisiteGapLinkDto():
        return 'PrerequisiteGapLinkDto';
      case _ixow1iu4.TeacherConceptGapStatDto():
        return 'TeacherConceptGapStatDto';
      case _ikt51usp.TeacherCourseGapSummaryDto():
        return 'TeacherCourseGapSummaryDto';
      case _imodvbdx.CourseDocumentDto():
        return 'CourseDocumentDto';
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
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _iwiuy48v.MasteryBand():
        return 'MasteryBand';
      case _i8dhwgez.CurrentUserState():
        return 'CurrentUserState';
      case _i038fbqq.ProfileErrorReason():
        return 'ProfileErrorReason';
      case _iv98knmr.ProfileException():
        return 'ProfileException';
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
      case _ipo7b67k.ImprovementTrendDto():
        return 'ImprovementTrendDto';
      case _iub7fv0m.ReassessmentDetailDto():
        return 'ReassessmentDetailDto';
      case _is4pk8ua.ReassessmentErrorReason():
        return 'ReassessmentErrorReason';
      case _iyvldmjk.ReassessmentException():
        return 'ReassessmentException';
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
      case _iox65pzp.RecoveryActivityDto():
        return 'RecoveryActivityDto';
      case _iderlv2t.RecoveryActivityStatus():
        return 'RecoveryActivityStatus';
      case _ieg4v9jd.RecoveryActivityType():
        return 'RecoveryActivityType';
      case _iuiu01y5.RecoveryErrorReason():
        return 'RecoveryErrorReason';
      case _i9ymesvc.RecoveryException():
        return 'RecoveryException';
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
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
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
    if (dataClassName == 'AssessmentStatus') {
      return deserialize<_if9yfd0s.AssessmentStatus>(data['data']);
    }
    if (dataClassName == 'AssessmentSummaryDto') {
      return deserialize<_ir4c8tyt.AssessmentSummaryDto>(data['data']);
    }
    if (dataClassName == 'AssessmentType') {
      return deserialize<_i7fio9nv.AssessmentType>(data['data']);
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
    if (dataClassName == 'TeacherInviteAcceptanceDto') {
      return deserialize<_i5q9gf3p.TeacherInviteAcceptanceDto>(data['data']);
    }
    if (dataClassName == 'TeacherInviteErrorReason') {
      return deserialize<_inv5u5ki.TeacherInviteErrorReason>(data['data']);
    }
    if (dataClassName == 'TeacherInviteException') {
      return deserialize<_io9k8gv3.TeacherInviteException>(data['data']);
    }
    if (dataClassName == 'TeacherInviteStatus') {
      return deserialize<_iojn8553.TeacherInviteStatus>(data['data']);
    }
    if (dataClassName == 'AiJobDto') {
      return deserialize<_iqvs9cgv.AiJobDto>(data['data']);
    }
    if (dataClassName == 'AiJobStatus') {
      return deserialize<_i81a1c5j.AiJobStatus>(data['data']);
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
    if (dataClassName == 'ConceptPrerequisiteEdgeDto') {
      return deserialize<_ietp8xso.ConceptPrerequisiteEdgeDto>(data['data']);
    }
    if (dataClassName == 'ConceptReviewRequest') {
      return deserialize<_i910q4f4.ConceptReviewRequest>(data['data']);
    }
    if (dataClassName == 'ConceptSourceRefDto') {
      return deserialize<_i3e9kz02.ConceptSourceRefDto>(data['data']);
    }
    if (dataClassName == 'ConceptStatus') {
      return deserialize<_ibmze91u.ConceptStatus>(data['data']);
    }
    if (dataClassName == 'DifficultyLevel') {
      return deserialize<_iovql1xu.DifficultyLevel>(data['data']);
    }
    if (dataClassName == 'CourseCatalogItemDto') {
      return deserialize<_iuijhtna.CourseCatalogItemDto>(data['data']);
    }
    if (dataClassName == 'CourseDetailDto') {
      return deserialize<_irbyrwct.CourseDetailDto>(data['data']);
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
    if (dataClassName == 'KnowledgeGapDto') {
      return deserialize<_iueen71m.KnowledgeGapDto>(data['data']);
    }
    if (dataClassName == 'KnowledgeGapEvidenceDto') {
      return deserialize<_ic3felaj.KnowledgeGapEvidenceDto>(data['data']);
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
    if (dataClassName == 'CourseDocumentDto') {
      return deserialize<_imodvbdx.CourseDocumentDto>(data['data']);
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
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'MasteryBand') {
      return deserialize<_iwiuy48v.MasteryBand>(data['data']);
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
    if (dataClassName == 'ImprovementTrendDto') {
      return deserialize<_ipo7b67k.ImprovementTrendDto>(data['data']);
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
    if (dataClassName == 'RecoveryActivityDto') {
      return deserialize<_iox65pzp.RecoveryActivityDto>(data['data']);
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
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('learnpulse', this);
    _iacc.Protocol().registerHostProtocol('learnpulse', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
