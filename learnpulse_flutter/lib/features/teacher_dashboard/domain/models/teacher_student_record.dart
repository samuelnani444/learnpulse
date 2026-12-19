import 'package:flutter/foundation.dart';

import '../../../../core/theme/app_colors.dart';

/// Filter options for teacher student management roster.
enum StudentRiskFilter {
  all,
  atRisk,
  developing,
  onTrack,
}

/// Summary row for a student enrolled in the teacher's courses.
@immutable
class TeacherStudentSummary {
  const TeacherStudentSummary({
    required this.studentId,
    required this.displayName,
    required this.email,
    required this.courseId,
    required this.courseCode,
    required this.overallMasteryPercent,
    required this.masteryDeltaPercent,
    required this.completionPercent,
    required this.masteryBand,
    required this.activeRecoveryTasks,
    required this.lastActiveAt,
  });

  final String studentId;
  final String displayName;
  final String email;
  final String courseId;
  final String courseCode;
  final double overallMasteryPercent;
  final double masteryDeltaPercent;
  final double completionPercent;
  final MasteryBand masteryBand;
  final int activeRecoveryTasks;
  final DateTime lastActiveAt;

  bool get needsAttention =>
      masteryBand == MasteryBand.critical || masteryDeltaPercent < 0;

  String get initials {
    final parts = displayName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'ST';
    if (parts.length == 1) {
      return parts.first
          .substring(0, parts.first.length >= 2 ? 2 : 1)
          .toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}

/// Concept score inside a student's performance drill-down.
@immutable
class StudentConceptScore {
  const StudentConceptScore({
    required this.conceptTitle,
    required this.masteryPercent,
    required this.confidencePercent,
    required this.band,
  });

  final String conceptTitle;
  final double masteryPercent;
  final double confidencePercent;
  final MasteryBand band;
}

/// Recent graded assessment score inside a student's performance drill-down.
@immutable
class StudentAssessmentScore {
  const StudentAssessmentScore({
    required this.assessmentTitle,
    required this.scorePercent,
    required this.submittedAt,
  });

  final String assessmentTitle;
  final double scorePercent;
  final DateTime submittedAt;
}

/// Detailed student performance breakdown returned by
/// `teacherRoster.getStudentPerformance(studentId, courseId)`.
@immutable
class StudentPerformanceDetail {
  const StudentPerformanceDetail({
    required this.student,
    required this.courseTitle,
    required this.conceptScores,
    required this.recentAssessments,
    required this.recoveryPlanStatus,
    required this.completedRecoveryTasks,
    required this.totalRecoveryTasks,
    required this.teacherNote,
  });

  final TeacherStudentSummary student;
  final String courseTitle;
  final List<StudentConceptScore> conceptScores;
  final List<StudentAssessmentScore> recentAssessments;
  final String recoveryPlanStatus;
  final int completedRecoveryTasks;
  final int totalRecoveryTasks;
  final String teacherNote;
}
