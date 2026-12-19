// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Workspace persona separating Student and Teacher experiences.
///
/// Server-side RBAC remains authoritative in production; this enum drives
/// client navigation structure and Milestone 1 layout verification.
enum AppWorkspaceRole {
  student,
  teacher,
}

/// Top-level routes inside the authenticated LearnPulse application shell.
enum AppRoute {
  // Student workspace destinations
  studentDashboard(
    id: 'student_dashboard',
    label: 'Dashboard',
    icon: Icons.dashboard_outlined,
    selectedIcon: Icons.dashboard,
    role: AppWorkspaceRole.student,
    subtitle: 'Readiness, mastery overview, and upcoming work',
    targetMilestone: 'Milestone 3',
  ),
  studentMaterials(
    id: 'student_materials',
    label: 'Materials',
    icon: Icons.menu_book_outlined,
    selectedIcon: Icons.menu_book,
    role: AppWorkspaceRole.student,
    subtitle: 'Published course PDFs, summaries, and approved concepts',
    targetMilestone: 'Milestone 5',
  ),
  studentAssessments(
    id: 'student_assessments',
    label: 'Assessments',
    icon: Icons.quiz_outlined,
    selectedIcon: Icons.quiz,
    role: AppWorkspaceRole.student,
    subtitle: 'Practice quizzes, exams, and server-graded results',
    targetMilestone: 'Milestone 6',
  ),
  studentRecovery(
    id: 'student_recovery',
    label: 'Recovery Plan',
    icon: Icons.route_outlined,
    selectedIcon: Icons.route,
    role: AppWorkspaceRole.student,
    subtitle: 'Prerequisite-ordered tasks and daily study targets',
    targetMilestone: 'Milestone 7',
  ),
  studentAnalytics(
    id: 'student_analytics',
    label: 'Progress & Mastery',
    icon: Icons.insights_outlined,
    selectedIcon: Icons.insights,
    role: AppWorkspaceRole.student,
    subtitle: 'Concept mastery matrix and longitudinal trends',
    targetMilestone: 'Milestone 8',
  ),

  // Teacher workspace destinations
  teacherDashboard(
    id: 'teacher_dashboard',
    label: 'Overview',
    icon: Icons.space_dashboard_outlined,
    selectedIcon: Icons.space_dashboard,
    role: AppWorkspaceRole.teacher,
    subtitle: 'Courses, roster readiness, and students needing attention',
    targetMilestone: 'Milestone 4',
  ),
  teacherMaterials(
    id: 'teacher_materials',
    label: 'Materials & PDFs',
    icon: Icons.upload_file_outlined,
    selectedIcon: Icons.upload_file,
    role: AppWorkspaceRole.teacher,
    subtitle: 'PDF uploads, extraction status, and concept draft review',
    targetMilestone: 'Milestone 5',
  ),
  teacherAssessments(
    id: 'teacher_assessments',
    label: 'Assessments',
    icon: Icons.assignment_outlined,
    selectedIcon: Icons.assignment,
    role: AppWorkspaceRole.teacher,
    subtitle: 'Publish assessments and review cohort submissions',
    targetMilestone: 'Milestone 6',
  ),
  teacherRecovery(
    id: 'teacher_recovery',
    label: 'Recovery',
    icon: Icons.healing_outlined,
    selectedIcon: Icons.healing,
    role: AppWorkspaceRole.teacher,
    subtitle: 'Monitor student plans and assign targeted interventions',
    targetMilestone: 'Milestone 7',
  ),
  teacherAnalytics(
    id: 'teacher_analytics',
    label: 'Class Analytics',
    icon: Icons.analytics_outlined,
    selectedIcon: Icons.analytics,
    role: AppWorkspaceRole.teacher,
    subtitle: 'Mastery distribution, bottlenecks, and at-risk alerts',
    targetMilestone: 'Milestone 8',
  );

  const AppRoute({
    required this.id,
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.role,
    required this.subtitle,
    required this.targetMilestone,
  });

  final String id;
  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final AppWorkspaceRole role;
  final String subtitle;
  final String targetMilestone;

  static List<AppRoute> forRole(AppWorkspaceRole role) {
    return values.where((route) => route.role == role).toList(growable: false);
  }

  static AppRoute defaultForRole(AppWorkspaceRole role) {
    return switch (role) {
      AppWorkspaceRole.student => AppRoute.studentDashboard,
      AppWorkspaceRole.teacher => AppRoute.teacherDashboard,
    };
  }
}
