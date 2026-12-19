# Assessments & Quiz Management — Proposed Serverpod API Contracts

These contracts document the backend endpoints expected by `ServerpodAssessmentsRepository` (`learnpulse_flutter/lib/features/assessments/data/repositories/serverpod_assessments_repository.dart`). None of these endpoints exist in `learnpulse_client` yet.

All endpoints must enforce `requireLogin => true`, role/course ownership checks (`requireCourseTeacher` for authoring/publishing/deletion; `requireCourseMember` for student access), server-authoritative timing (`dueDate`, `durationMinutes`), and strict pre-submission answer-key isolation.

---

## 1. `assessment.listTeacherAssessments({courseId?, status?, query?})`
**Purpose:** Return teacher-authored assessments, course metadata, and dashboard counts (`totalAssessments`, `publishedAssessments`, `draftAssessments`, `completedAssessments`).

## 2. `assessment.saveAssessment(AssessmentDefinitionDto)`
**Purpose:** Create or update an assessment draft or published definition including ordered questions (`mcq`, `trueFalse`, `shortAnswer`), options, answer keys, marks, and optional explanations.

## 3. `assessment.setPublishState(String assessmentId, bool publish)`
**Purpose:** Validate completeness (at least 1 question, valid time window) and toggle published vs. draft state.

## 4. `assessment.deleteAssessment(String assessmentId)`
**Purpose:** Delete an assessment owned by the teacher after confirmation.

## 5. `studentAssessment.listStudentAssessments({courseId?, bucket?, query?})`
**Purpose:** List published/completed course assessments grouped into `available`, `upcoming`, `completed`, and `expired` buckets alongside student attempt history. Must **never** return question answer keys or grading rubrics.

## 6. `studentAssessment.startAttempt(String assessmentId)`
**Purpose:** Validate eligibility (`available`, within `startDate..dueDate`, enrollment check), record server `startedAt`, and return sanitized `StudentQuestionItemDto` records omitting `correctAnswer` and `explanation`.

## 7. `studentAssessment.submitAttempt(String assessmentId, Map<String, String> answers)`
**Purpose:** Score answers strictly server-side against persisted rubrics, record the attempt, update concept mastery metrics, and return `AssessmentAttemptResultDto` with score, percentage, correct/incorrect comparisons, and explanations.

## 8. `studentAssessment.getAttemptReview(String attemptId)`
**Purpose:** Return previously graded attempt breakdown for the owning student.
