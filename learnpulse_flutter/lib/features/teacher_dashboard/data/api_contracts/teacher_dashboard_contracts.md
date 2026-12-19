# Teacher Dashboard — Serverpod Integration & Contract Limitations

`ServerpodTeacherDashboardRepository` (`learnpulse_flutter/lib/features/teacher_dashboard/data/repositories/serverpod_teacher_dashboard_repository.dart`) connects directly to the generated `EndpointTeacherDashboard` RPCs in `learnpulse_client`. All requests rely on the authenticated session and server-side ownership checks. Student rows use opaque `studentEnrollmentId` values and never expose student email addresses or raw user IDs.

---

## 1. Integrated Endpoints (Phase 2C)

1. `teacherDashboard.getDashboardSummary()` -> `TeacherDashboardDto`
2. `teacherDashboard.getMyCoursesOverview()` -> `List<TeacherCourseSummaryDto>`
3. `teacherDashboard.getCourseAnalytics(courseId)` -> `TeacherCourseAnalyticsDto`
4. `teacherDashboard.getCourseConceptAnalytics(courseId)` -> `List<TeacherConceptAnalyticsDto>`
5. `teacherDashboard.getCourseStudentProgress(courseId, page, pageSize)` -> `PaginatedTeacherStudentsDto`
6. `teacherDashboard.getStudentCourseProgress(courseId, studentEnrollmentId)` -> `TeacherStudentDetailDto`
7. `teacherDashboard.getCourseImprovementAnalytics(courseId)` -> `TeacherImprovementAnalyticsDto`
8. `teacherDashboard.getCourseRecoveryAnalytics(courseId)` -> `TeacherRecoverySummaryDto`
9. `teacherDashboard.getCourseAssessmentAnalytics(courseId)` -> `TeacherAssessmentAnalyticsDto`
10. `teacherDashboard.getRecentCourseActivities(courseId, limit, offset)` -> `PaginatedActivitiesDto`

---

## 2. Stabilized Provisional & Unavailable Fields

1. **Mastery band distribution (`bandDistribution`):**
   - Backend counts represent mastery snapshots rather than deduplicated unique student counts.
   - Marked provisional/unavailable for unique student counts in the UI; `studentsRequiringAttention` and course gap counts never treat `bandDistribution['critical']` as unique students.
2. **Reassessment target concept count (`ReassessmentSummaryDto.targetConceptCount`):**
   - Backend currently supplies a placeholder `0` rather than persisted target concept counts.
   - Mapped to `targetConceptCount: null` (`isTargetConceptCountAvailable: false`) and rendered as `Target concepts: Unavailable` rather than displaying `0`.
3. **Assessment analytics (`TeacherAssessmentAnalyticsDto.totalSubmittedAttempts`):**
   - Displayed verbatim and labeled provisional (`submissions (provisional)`); no frontend replacement totals are computed.
4. **Recent course activities (`getRecentCourseActivities`):**
   - Displayed verbatim from the backend pagination response without client-side filtering or fabrication, and labeled provisional (`Recent Course Activity (Provisional)`).

---

## 3. Deferred Backend Capabilities & Contract Limitations

- **Cohort longitudinal trends:** `TeacherDashboardDto` and `TeacherCourseAnalyticsDto` do not return weekly time-series trend arrays yet; the UI renders `"Not enough mastery history yet."`.
- **Teacher profile metadata:** No dedicated teacher profile endpoint exists yet (`department` and `termLabel` are not returned by backend); local `AuthController` display name/email is used with empty `termLabel`.
- **Server-side student search, risk filtering, and sorting:** `getCourseStudentProgress(courseId, page, pageSize)` accepts only `courseId`, `page`, and `pageSize` without server-side `query`, risk filter, or sort parameters. Search and risk filters operate only over the currently loaded roster rows.
- **Unscoped aggregate concept counts:** `getMyCoursesOverview()` (`TeacherCourseSummaryDto`) does not include mastery or concept counts directly, so overview cards query per-course analytics/concept summaries.
