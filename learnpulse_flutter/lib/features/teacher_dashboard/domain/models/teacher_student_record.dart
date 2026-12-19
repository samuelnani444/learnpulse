import 'package:flutter/foundation.dart';

import '../../../../core/theme/app_colors.dart';

/// Filter options for teacher student management roster.
enum StudentRiskFilter {
  all,
  atRisk,
  developing,
  onTrack,
}

/// Safe summary row for a student enrolled in a teacher-owned course.
///
/// Production rows populate [studentId] from opaque `studentEnrollmentId` and
/// keep [email] empty so student emails and raw user IDs are never exposed.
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
    this.program = '',
    this.yearOfStudy,
    this.isMasteryAssessed = true,
    this.hasImprovementDelta = true,
    this.completedReassessments = 0,
    this.assessedConceptCount = 0,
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
  final String program;
  final int? yearOfStudy;
  final bool isMasteryAssessed;
  final bool hasImprovementDelta;
  final int completedReassessments;
  final int assessedConceptCount;

  bool get needsAttention =>
      masteryBand == MasteryBand.critical ||
      (hasImprovementDelta && masteryDeltaPercent < 0);

  String get academicSummary {
    final trimmedProgram = program.trim();
    if (trimmedProgram.isNotEmpty && yearOfStudy != null) {
      return '$trimmedProgram · Year $yearOfStudy';
    }
    if (trimmedProgram.isNotEmpty) {
      return trimmedProgram;
    }
    if (yearOfStudy != null) {
      return 'Year $yearOfStudy';
    }
    return '';
  }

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

/// Paginated roster result returned by `teacherDashboard.getCourseStudentProgress`.
@immutable
class PaginatedTeacherStudents {
  const PaginatedTeacherStudents({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
    required this.hasMore,
  });

  final List<TeacherStudentSummary> items;
  final int page;
  final int pageSize;
  final int totalCount;
  final bool hasMore;
}

/// Concept score inside a student's performance drill-down.
@immutable
class StudentConceptScore {
  const StudentConceptScore({
    required this.conceptTitle,
    required this.masteryPercent,
    required this.confidencePercent,
    required this.band,
    this.isAssessed = true,
    this.diagnosisReason = '',
  });

  final String conceptTitle;
  final double masteryPercent;
  final double confidencePercent;
  final MasteryBand band;
  final bool isAssessed;
  final String diagnosisReason;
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

/// Summary of a student's reassessment inside teacher drill-down details.
///
/// [targetConceptCount] remains `null` (`[isTargetConceptCountAvailable] == false`)
/// when the backend only supplies a placeholder zero instead of genuine target
/// concept counts.
@immutable
class StudentReassessmentSummary {
  const StudentReassessmentSummary({
    required this.reassessmentId,
    required this.title,
    required this.statusLabel,
    required this.questionCount,
    this.targetConceptCount,
    this.isTargetConceptCountAvailable = false,
  });

  final String reassessmentId;
  final String title;
  final String statusLabel;
  final int questionCount;
  final int? targetConceptCount;
  final bool isTargetConceptCountAvailable;
}

/// Detailed student performance breakdown returned by
/// `teacherDashboard.getStudentCourseProgress(courseId, studentEnrollmentId)`.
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
    this.reassessmentCount = 0,
    this.improvedConceptCount = 0,
    this.declinedConceptCount = 0,
    this.reassessments = const [],
  });

  final TeacherStudentSummary student;
  final String courseTitle;
  final List<StudentConceptScore> conceptScores;
  final List<StudentAssessmentScore> recentAssessments;
  final String recoveryPlanStatus;
  final int completedRecoveryTasks;
  final int totalRecoveryTasks;
  final String teacherNote;
  final int reassessmentCount;
  final int improvedConceptCount;
  final int declinedConceptCount;
  final List<StudentReassessmentSummary> reassessments;
}
