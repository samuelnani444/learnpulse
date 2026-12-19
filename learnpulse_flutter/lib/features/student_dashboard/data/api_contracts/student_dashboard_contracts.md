# Student Dashboard — Proposed Serverpod API Contracts

These contracts document the backend endpoints expected by `ServerpodStudentDashboardRepository` (`learnpulse_flutter/lib/features/student_dashboard/data/repositories/serverpod_student_dashboard_repository.dart`). None of these endpoints exist in `learnpulse_client` yet.

All endpoints must enforce `requireLogin => true`, student/enrollment ownership checks, and server-authoritative mastery calculations.

---

## 1. `studentProfile.getMyProfile()`
**Purpose:** Return the authenticated student's profile details.  
**Request:** None (authenticated `Session`).  
**Response (`StudentProfileDto`):**
```json
{
  "userId": "uuid",
  "displayName": "string",
  "email": "string",
  "academicTrack": "string",
  "termLabel": "string",
  "avatarUrl": "string?"
}
```

## 2. `course.getMyCourses()`
**Purpose:** List courses where the authenticated student has an active `CourseEnrollment`.  
**Request:** None.  
**Response (`List<EnrolledCourseSummaryDto>`):**
```json
[
  {
    "courseId": "string",
    "code": "string",
    "title": "string",
    "instructorName": "string",
    "completionPercent": 74.0,
    "averageMasteryPercent": 78.0,
    "masteryBand": "proficient",
    "totalConcepts": 10,
    "masteredConcepts": 5,
    "upcomingAssessmentCount": 1
  }
]
```

## 3. `course.getCourseDetails(courseId)`
**Purpose:** Return detailed course overview for an enrolled student.  
**Request:** `{ "courseId": "string" }`  
**Response (`CourseDetailDto`):**
```json
{
  "course": { "...EnrolledCourseSummaryDto..." },
  "description": "string",
  "conceptHighlights": ["string"],
  "recentMilestone": "string",
  "activeRecoveryTaskCount": 2
}
```

## 4. `learningProgress.getMyMastery()`
**Purpose:** Return server-computed aggregated mastery metrics and band counts.  
**Request:** None.  
**Response (`LearningOverviewMetricsDto`):**
```json
{
  "enrolledCoursesCount": 3,
  "overallProgressPercent": 68.0,
  "averageMasteryPercent": 72.0,
  "overallBand": "proficient",
  "masteryDeltaPercent": 4.5,
  "bandDistribution": {
    "mastered": 9,
    "proficient": 8,
    "developing": 5,
    "critical": 2,
    "unassessed": 2
  }
}
```

## 5. `learningProgress.getProgressTrends()`
**Purpose:** Return ordered longitudinal mastery and completion snapshots.  
**Request:** None (optional window parameter in future).  
**Response (`List<ProgressTrendPointDto>`):**
```json
[
  {
    "label": "Wk 8",
    "recordedAt": "2026-12-19T00:00:00Z",
    "masteryPercent": 72.0,
    "completionPercent": 68.0
  }
]
```

## 6. `learningProgress.getWeakConcepts()`
**Purpose:** Return weak/developing/critical concepts ordered by recovery priority.  
**Request:** None.  
**Response (`List<WeakConceptItemDto>`):**
```json
[
  {
    "conceptId": "string",
    "title": "string",
    "courseId": "string",
    "courseCode": "string",
    "masteryPercent": 36.0,
    "confidencePercent": 72.0,
    "band": "critical",
    "suggestedAction": "string",
    "targetRouteHint": "recovery"
  }
]
```

## 7. `studentDashboard.getDashboard()`
**Purpose:** Composite endpoint returning the complete Student Dashboard payload in a single RPC round-trip.  
**Request:** None.  
**Response (`StudentDashboardDto`):**
```json
{
  "profile": { "...StudentProfileDto..." },
  "overview": { "...LearningOverviewMetricsDto..." },
  "enrolledCourses": [ "...EnrolledCourseSummaryDto..." ],
  "upcomingAssessments": [
    {
      "assessmentId": "string",
      "title": "string",
      "courseId": "string",
      "courseCode": "string",
      "courseTitle": "string",
      "dueAt": "2026-12-20T12:00:00Z",
      "status": "dueSoon",
      "questionCount": 12,
      "estimatedMinutes": 25
    }
  ],
  "recentActivities": [
    {
      "id": "string",
      "type": "assessmentCompleted",
      "title": "string",
      "courseCode": "string",
      "occurredAt": "2026-12-19T09:00:00Z",
      "outcomeSummary": "string"
    }
  ],
  "weakConcepts": [ "...WeakConceptItemDto..." ],
  "recommendations": [
    {
      "id": "string",
      "title": "string",
      "conceptName": "string",
      "courseCode": "string",
      "kind": "prerequisiteRecovery",
      "priority": "high",
      "estimatedMinutes": 15,
      "rationale": "string",
      "actionLabel": "string"
    }
  ],
  "progressTrends": [ "...ProgressTrendPointDto..." ]
}
```
