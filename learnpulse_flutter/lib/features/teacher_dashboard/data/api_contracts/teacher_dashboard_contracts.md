# Teacher Dashboard — Proposed Serverpod API Contracts

These contracts document the backend endpoints expected by `ServerpodTeacherDashboardRepository` (`learnpulse_flutter/lib/features/teacher_dashboard/data/repositories/serverpod_teacher_dashboard_repository.dart`). None of these endpoints exist in `learnpulse_client` yet.

All endpoints must enforce `requireLogin => true`, `teacher` (or `admin`) scope verification, and strict course-ownership checks (`requireCourseTeacher(session, courseId)`).

---

## 1. `teacherDashboard.getDashboard({String? courseId})`
**Purpose:** Composite endpoint returning teacher profile, owned courses, cohort analytics, and roster overview.  
**Request:** `{ "courseId": "string?" }`  
**Response (`TeacherDashboardDto`):**
```json
{
  "profile": {
    "userId": "uuid",
    "displayName": "string",
    "email": "string",
    "department": "string",
    "termLabel": "string"
  },
  "courses": [ "...TeacherCourseSummaryDto..." ],
  "analytics": { "...TeacherClassAnalyticsDto..." },
  "students": [ "...TeacherStudentSummaryDto..." ],
  "selectedCourseId": "string?"
}
```

## 2. `teacherCourse.getMyCourses()`
**Purpose:** List courses owned by the authenticated teacher.  
**Response (`List<TeacherCourseSummaryDto>`):**
```json
[
  {
    "courseId": "string",
    "code": "string",
    "title": "string",
    "termLabel": "string",
    "inviteCode": "string",
    "enrolledCount": 42,
    "atRiskCount": 6,
    "averageMasteryPercent": 74.0,
    "completionPercent": 79.0,
    "masteryBand": "proficient",
    "conceptCount": 10,
    "publishedAssessmentCount": 5,
    "pendingDraftCount": 3
  }
]
```

## 3. `teacherCourse.getCourseOverview(String courseId)`
**Purpose:** Detailed course management overview including latest uploaded PDF and top bottleneck concept.  
**Request:** `{ "courseId": "string" }`  
**Response (`TeacherCourseOverviewDto`):**
```json
{
  "course": { "...TeacherCourseSummaryDto..." },
  "description": "string",
  "activeRecoveryPlanCount": 11,
  "recentDocumentTitle": "string",
  "topBottleneckConcept": "string",
  "upcomingDeadlineTitle": "string"
}
```

## 4. `teacherAnalytics.getClassAnalytics({String? courseId})`
**Purpose:** Cohort mastery distribution, longitudinal trends, and concept bottlenecks for all owned courses or a selected course.  
**Response (`TeacherClassAnalyticsDto`):**
```json
{
  "metrics": {
    "activeCoursesCount": 3,
    "totalStudentsCount": 104,
    "studentsRequiringAttention": 13,
    "cohortAverageMasteryPercent": 72.0,
    "cohortMasteryDeltaPercent": 2.6,
    "assessmentCompletionPercent": 77.0,
    "overallBand": "proficient",
    "bandDistribution": {
      "mastered": 30,
      "proficient": 40,
      "developing": 20,
      "critical": 10,
      "unassessed": 4
    }
  },
  "trends": [
    { "label": "Wk 8", "averageMasteryPercent": 72.0, "completionPercent": 77.0 }
  ],
  "conceptBottlenecks": [
    {
      "conceptId": "string",
      "title": "string",
      "courseId": "string",
      "courseCode": "string",
      "averageMasteryPercent": 42.0,
      "band": "developing",
      "studentsBelowProficient": 17,
      "totalAssessedStudents": 28
    }
  ]
}
```

## 5. `teacherRoster.getStudents({String? courseId, String? query, String? filter})`
**Purpose:** Searchable and risk-filterable student roster across owned courses.  
**Response (`List<TeacherStudentSummaryDto>`):**
```json
[
  {
    "studentId": "uuid",
    "displayName": "string",
    "email": "string",
    "courseId": "string",
    "courseCode": "string",
    "overallMasteryPercent": 34.0,
    "masteryDeltaPercent": -6.2,
    "completionPercent": 48.0,
    "masteryBand": "critical",
    "activeRecoveryTasks": 4,
    "lastActiveAt": "2026-12-16T10:00:00Z"
  }
]
```

## 6. `teacherRoster.getStudentPerformance(String studentId, String courseId)`
**Purpose:** Detailed student drill-down showing per-concept mastery, recent graded assessments, recovery plan status, and teacher notes.  
**Response (`StudentPerformanceDetailDto`):**
```json
{
  "student": { "...TeacherStudentSummaryDto..." },
  "courseTitle": "string",
  "conceptScores": [
    { "conceptTitle": "string", "masteryPercent": 28.0, "confidencePercent": 78.0, "band": "critical" }
  ],
  "recentAssessments": [
    { "assessmentTitle": "string", "scorePercent": 34.0, "submittedAt": "2026-12-17T09:00:00Z" }
  ],
  "recoveryPlanStatus": "string",
  "completedRecoveryTasks": 1,
  "totalRecoveryTasks": 5,
  "teacherNote": "string"
}
```
