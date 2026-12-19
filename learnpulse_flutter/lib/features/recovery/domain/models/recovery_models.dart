import 'package:flutter/foundation.dart';

import '../../../../core/theme/app_colors.dart';

/// Lifecycle of a personalized recovery plan aligned with backend schema.
enum RecoveryPlanLifecycle {
  draft('Draft'),
  active('Active'),
  completed('Completed'),
  superseded('Superseded');

  const RecoveryPlanLifecycle(this.label);

  final String label;
}

/// Completion state of an individual recovery task.
enum RecoveryTaskStatus {
  pending('Pending'),
  inProgress('In Progress'),
  completed('Completed'),
  skipped('Skipped');

  const RecoveryTaskStatus(this.label);

  final String label;
}

/// Category of remediation task inside a recovery plan.
enum RecoveryTaskKind {
  prerequisiteCheck('Prerequisite Check'),
  materialCitation('Material Citation Review'),
  practiceQuiz('Targeted Practice Quiz'),
  misconceptionReview('Misconception Walkthrough'),
  teacherAssigned('Teacher Intervention');

  const RecoveryTaskKind(this.label);

  final String label;
}

/// Deterministic urgency ranking for recovery items.
enum RecoveryPriority {
  critical('Critical'),
  high('High'),
  medium('Medium'),
  routine('Routine');

  const RecoveryPriority(this.label);

  final String label;
}

/// Course option used across Student and Teacher Recovery filters.
@immutable
class RecoveryCourseOption {
  const RecoveryCourseOption({
    required this.courseId,
    required this.code,
    required this.title,
    required this.subject,
  });

  final String courseId;
  final String code;
  final String title;
  final String subject;
}

/// Read-only causal link showing which graded assessment attempt triggered a
/// recovery concept or task recommendation.
@immutable
class DiagnosticEvidence {
  const DiagnosticEvidence({
    required this.assessmentId,
    required this.assessmentTitle,
    required this.scorePercent,
    required this.missedQuestionsCount,
    required this.summary,
    required this.recordedAt,
  });

  final String assessmentId;
  final String assessmentTitle;
  final double scorePercent;
  final int missedQuestionsCount;
  final String summary;
  final DateTime recordedAt;
}

/// Concept node inside the student's prerequisite recovery DAG.
@immutable
class PrerequisiteConceptNode {
  const PrerequisiteConceptNode({
    required this.conceptId,
    required this.courseId,
    required this.courseCode,
    required this.title,
    required this.masteryPercent,
    required this.confidencePercent,
    required this.band,
    required this.prerequisiteIds,
    required this.dependentConceptIds,
    required this.topologicalOrder,
    required this.isRootBlocker,
    required this.rationale,
    this.evidence,
  });

  final String conceptId;
  final String courseId;
  final String courseCode;
  final String title;
  final double masteryPercent;
  final double confidencePercent;
  final MasteryBand band;
  final List<String> prerequisiteIds;
  final List<String> dependentConceptIds;
  final int topologicalOrder;
  final bool isRootBlocker;
  final String rationale;
  final DiagnosticEvidence? evidence;
}

/// Individual actionable recovery step in the student's personalized study plan.
@immutable
class RecoveryTaskItem {
  const RecoveryTaskItem({
    required this.taskId,
    required this.planId,
    required this.conceptId,
    required this.conceptTitle,
    required this.courseId,
    required this.courseCode,
    required this.kind,
    required this.priority,
    required this.status,
    required this.title,
    required this.rationale,
    required this.estimatedMinutes,
    required this.dayOffset,
    this.materialTitle,
    this.materialPageRange,
    this.linkedAssessmentId,
    this.linkedAssessmentTitle,
    this.isTeacherPinned = false,
    this.teacherNote,
    this.completedAt,
    this.orderIndex = 0,
  });

  final String taskId;
  final String planId;
  final String conceptId;
  final String conceptTitle;
  final String courseId;
  final String courseCode;
  final RecoveryTaskKind kind;
  final RecoveryPriority priority;
  final RecoveryTaskStatus status;
  final String title;
  final String rationale;
  final int estimatedMinutes;

  /// Scheduled day offset relative to today (`0` = Today, `1` = Tomorrow, etc.).
  final int dayOffset;

  final String? materialTitle;
  final String? materialPageRange;
  final String? linkedAssessmentId;
  final String? linkedAssessmentTitle;
  final bool isTeacherPinned;
  final String? teacherNote;
  final DateTime? completedAt;
  final int orderIndex;

  bool get isDone =>
      status == RecoveryTaskStatus.completed ||
      status == RecoveryTaskStatus.skipped;

  String get dayBucketLabel {
    if (dayOffset <= 0) return 'Today · Day 1';
    return 'Day ${dayOffset + 1}';
  }

  RecoveryTaskItem copyWith({
    RecoveryTaskStatus? status,
    RecoveryPriority? priority,
    int? dayOffset,
    bool? isTeacherPinned,
    String? teacherNote,
    DateTime? completedAt,
    bool clearCompletedAt = false,
    int? orderIndex,
  }) {
    return RecoveryTaskItem(
      taskId: taskId,
      planId: planId,
      conceptId: conceptId,
      conceptTitle: conceptTitle,
      courseId: courseId,
      courseCode: courseCode,
      kind: kind,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      title: title,
      rationale: rationale,
      estimatedMinutes: estimatedMinutes,
      dayOffset: dayOffset ?? this.dayOffset,
      materialTitle: materialTitle,
      materialPageRange: materialPageRange,
      linkedAssessmentId: linkedAssessmentId,
      linkedAssessmentTitle: linkedAssessmentTitle,
      isTeacherPinned: isTeacherPinned ?? this.isTeacherPinned,
      teacherNote: teacherNote ?? this.teacherNote,
      completedAt: clearCompletedAt ? null : (completedAt ?? this.completedAt),
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }
}

/// Complete snapshot for the Student Learning Recovery screen.
@immutable
class StudentRecoveryPlanSnapshot {
  const StudentRecoveryPlanSnapshot({
    required this.planId,
    required this.studentId,
    required this.studentName,
    required this.lifecycle,
    required this.dailyMinutesBudget,
    required this.prerequisiteNodes,
    required this.tasks,
    required this.courses,
    required this.isDevelopmentFixture,
    this.teacherGuidanceNote,
    this.notice,
  });

  final String planId;
  final String studentId;
  final String studentName;
  final RecoveryPlanLifecycle lifecycle;
  final int dailyMinutesBudget;
  final List<PrerequisiteConceptNode> prerequisiteNodes;
  final List<RecoveryTaskItem> tasks;
  final List<RecoveryCourseOption> courses;
  final bool isDevelopmentFixture;
  final String? teacherGuidanceNote;
  final String? notice;

  int get totalTasks => tasks.length;
  int get completedTasks =>
      tasks.where((t) => t.status == RecoveryTaskStatus.completed).length;
  int get inProgressTasks =>
      tasks.where((t) => t.status == RecoveryTaskStatus.inProgress).length;
  int get remainingTasks => tasks.where((t) => !t.isDone).length;

  double get completionPercent =>
      totalTasks == 0 ? 0 : (completedTasks / totalTasks) * 100;

  int get todayPlannedMinutes => tasks
      .where((t) => t.dayOffset <= 0 && !t.isDone)
      .fold<int>(0, (sum, t) => sum + t.estimatedMinutes);
}

/// Teacher view of a student's active recovery progress and intervention status.
@immutable
class TeacherStudentRecoverySummary {
  const TeacherStudentRecoverySummary({
    required this.planId,
    required this.studentId,
    required this.displayName,
    required this.email,
    required this.courseId,
    required this.courseCode,
    required this.courseTitle,
    required this.overallMasteryPercent,
    required this.masteryBand,
    required this.lifecycle,
    required this.completedTasks,
    required this.totalTasks,
    required this.rootBlockersCount,
    required this.isStalled,
    required this.lastActivityAt,
    required this.tasks,
    required this.prerequisiteNodes,
    this.teacherGuidanceNote,
  });

  final String planId;
  final String studentId;
  final String displayName;
  final String email;
  final String courseId;
  final String courseCode;
  final String courseTitle;
  final double overallMasteryPercent;
  final MasteryBand masteryBand;
  final RecoveryPlanLifecycle lifecycle;
  final int completedTasks;
  final int totalTasks;
  final int rootBlockersCount;
  final bool isStalled;
  final DateTime lastActivityAt;
  final List<RecoveryTaskItem> tasks;
  final List<PrerequisiteConceptNode> prerequisiteNodes;
  final String? teacherGuidanceNote;

  double get adherencePercent =>
      totalTasks == 0 ? 0 : (completedTasks / totalTasks) * 100;

  String get initials {
    final parts = displayName
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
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

/// Cohort-level recovery summary metrics for teachers.
@immutable
class TeacherRecoveryMetrics {
  const TeacherRecoveryMetrics({
    required this.activePlansCount,
    required this.stalledLearnersCount,
    required this.criticalBlockersCount,
    required this.averageAdherencePercent,
  });

  final int activePlansCount;
  final int stalledLearnersCount;
  final int criticalBlockersCount;
  final double averageAdherencePercent;
}

/// Snapshot returned to Teacher Recovery Monitoring & Intervention screens.
@immutable
class TeacherRecoverySnapshot {
  const TeacherRecoverySnapshot({
    required this.studentPlans,
    required this.courses,
    required this.metrics,
    required this.isDevelopmentFixture,
    this.notice,
  });

  final List<TeacherStudentRecoverySummary> studentPlans;
  final List<RecoveryCourseOption> courses;
  final TeacherRecoveryMetrics metrics;
  final bool isDevelopmentFixture;
  final String? notice;
}

/// Filter options for Teacher Recovery queue.
enum TeacherRecoveryFilter {
  all('All Plans'),
  stalled('Stalled (>=24h)'),
  criticalBlockers('Critical Blockers'),
  onTrack('On Track');

  const TeacherRecoveryFilter(this.label);

  final String label;
}

/// Pure deterministic DAG cycle checker & topological prerequisite sorter,
/// plus daily study budget task scheduler.
abstract final class RecoveryEngine {
  /// Checks whether the directed prerequisite graph (`prerequisiteIds -> concept`)
  /// contains any dependency cycle.
  static bool hasPrerequisiteCycle(List<PrerequisiteConceptNode> nodes) {
    final visiting = <String>{};
    final visited = <String>{};
    final byId = {for (final n in nodes) n.conceptId: n};

    bool dfs(String id) {
      if (visiting.contains(id)) return true;
      if (visited.contains(id)) return false;
      visiting.add(id);
      final node = byId[id];
      if (node != null) {
        for (final prereqId in node.prerequisiteIds) {
          if (byId.containsKey(prereqId) && dfs(prereqId)) {
            return true;
          }
        }
      }
      visiting.remove(id);
      visited.add(id);
      return false;
    }

    for (final node in nodes) {
      if (dfs(node.conceptId)) return true;
    }
    return false;
  }

  /// Returns nodes sorted deterministically in prerequisite-first topological
  /// order (throwing [StateError] if a cycle exists).
  static List<PrerequisiteConceptNode> topologicalSort(
    List<PrerequisiteConceptNode> nodes,
  ) {
    if (hasPrerequisiteCycle(nodes)) {
      throw StateError(
        'Cyclic prerequisite relationship detected in concept graph.',
      );
    }

    final byId = {for (final n in nodes) n.conceptId: n};
    final ordered = <PrerequisiteConceptNode>[];
    final visited = <String>{};

    void visit(PrerequisiteConceptNode node) {
      if (visited.contains(node.conceptId)) return;
      for (final prereqId in node.prerequisiteIds) {
        final prereq = byId[prereqId];
        if (prereq != null) {
          visit(prereq);
        }
      }
      visited.add(node.conceptId);
      ordered.add(node);
    }

    final initialSorted = List<PrerequisiteConceptNode>.from(nodes)
      ..sort((a, b) => a.masteryPercent.compareTo(b.masteryPercent));

    for (final node in initialSorted) {
      visit(node);
    }

    return [
      for (var i = 0; i < ordered.length; i++)
        PrerequisiteConceptNode(
          conceptId: ordered[i].conceptId,
          courseId: ordered[i].courseId,
          courseCode: ordered[i].courseCode,
          title: ordered[i].title,
          masteryPercent: ordered[i].masteryPercent,
          confidencePercent: ordered[i].confidencePercent,
          band: ordered[i].band,
          prerequisiteIds: ordered[i].prerequisiteIds,
          dependentConceptIds: ordered[i].dependentConceptIds,
          topologicalOrder: i + 1,
          isRootBlocker:
              ordered[i].prerequisiteIds.isEmpty &&
              ordered[i].masteryPercent < 65,
          rationale: ordered[i].rationale,
          evidence: ordered[i].evidence,
        ),
    ];
  }

  /// Deterministically assigns `dayOffset` across incomplete tasks according to
  /// `dailyBudgetMinutes`, prioritizing teacher-pinned items first, then urgency
  /// (`critical` -> `high` -> `medium` -> `routine`), then manual/topological order.
  static List<RecoveryTaskItem> scheduleTasks({
    required List<RecoveryTaskItem> tasks,
    required int dailyBudgetMinutes,
  }) {
    final safeBudget = dailyBudgetMinutes.clamp(10, 180);
    final activeTasks = tasks.where((t) => !t.isDone).toList()
      ..sort((a, b) {
        if (a.isTeacherPinned != b.isTeacherPinned) {
          return a.isTeacherPinned ? -1 : 1;
        }
        final prioCmp = a.priority.index.compareTo(b.priority.index);
        if (prioCmp != 0) return prioCmp;
        return a.orderIndex.compareTo(b.orderIndex);
      });

    var currentDay = 0;
    var usedToday = 0;
    final scheduledById = <String, RecoveryTaskItem>{};

    for (final task in activeTasks) {
      if (usedToday > 0 && usedToday + task.estimatedMinutes > safeBudget) {
        currentDay += 1;
        usedToday = 0;
      }
      scheduledById[task.taskId] = task.copyWith(dayOffset: currentDay);
      usedToday += task.estimatedMinutes;
    }

    return [
      for (final task in tasks)
        if (scheduledById.containsKey(task.taskId))
          scheduledById[task.taskId]!
        else
          task.copyWith(dayOffset: 0),
    ]..sort((a, b) {
      if (a.isDone != b.isDone) return a.isDone ? 1 : -1;
      if (a.isTeacherPinned != b.isTeacherPinned) {
        return a.isTeacherPinned ? -1 : 1;
      }
      final dayCmp = a.dayOffset.compareTo(b.dayOffset);
      if (dayCmp != 0) return dayCmp;
      return a.orderIndex.compareTo(b.orderIndex);
    });
  }
}
