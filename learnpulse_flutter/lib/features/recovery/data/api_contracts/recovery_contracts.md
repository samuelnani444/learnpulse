# Learning Recovery & Personalized Study Plans — Proposed Serverpod API Contracts

These contracts document the backend endpoints expected by `ServerpodRecoveryRepository` (`learnpulse_flutter/lib/features/recovery/data/repositories/serverpod_recovery_repository.dart`). None of these endpoints exist in `learnpulse_client` yet.

All endpoints must enforce `requireLogin => true`, strict course enrollment / ownership checks (`requireCourseMember` for students, `requireCourseTeacher` for teachers), non-PII AI prompt rules when Gemini enriches task phrasing, and deterministic topological sorting on `concept_prerequisite` DAG edges.

---

## 1. `recovery.getMyPlan({String? courseId, RecoveryTaskStatus? statusFilter})`
**Purpose:** Compute or fetch the authenticated student's active `RecoveryPlan`, topologically sorted weak concepts (`PrerequisiteConceptNode`), causal diagnostic links to graded assessment items, and daily-budgeted tasks.

## 2. `recovery.updateDailyBudget(int dailyMinutes)`
**Purpose:** Persist the student's daily study budget (`10..180` minutes) and deterministically recalculate `dayOffset` schedule allocations on remaining tasks.

## 3. `recovery.updateTaskStatus(String taskId, RecoveryTaskStatus status)`
**Purpose:** Update task status (`pending`, `inProgress`, `completed`, `skipped`) on the student's own plan and return the refreshed plan snapshot. Completing a task does **not** directly override server-authoritative mastery scores; mastery advances when linked assessments/checkpoints are submitted and graded server-side.

## 4. `teacherRecovery.listCohortPlans({String? courseId, TeacherRecoveryFilter filter, String? query})`
**Purpose:** Return teacher cohort recovery KPIs and filtered enrolled student plans highlighting stalled progress and critical prerequisite blockers.

## 5. `teacherRecovery.getStudentPlanDetail(String planId)`
**Purpose:** Inspect an enrolled student's prerequisite nodes, active tasks, adherence metrics, and current guidance note.

## 6. `teacherRecovery.toggleTaskPin(String planId, String taskId, bool pinned)`
**Purpose:** Pin or unpin an intervention task to prioritize it at the top of the student's daily recovery queue (`overriddenByTeacherId`).

## 7. `teacherRecovery.assignInterventionTask(AssignRecoveryTaskRequestDto)`
**Purpose:** Append a teacher-authored remediation task (`RecoveryTaskKind.teacherAssigned`) to an enrolled student's active plan.

## 8. `teacherRecovery.saveGuidanceNote(String planId, String guidanceNote)`
**Purpose:** Save an instructor guidance note surfaced on the student's recovery plan overview.
