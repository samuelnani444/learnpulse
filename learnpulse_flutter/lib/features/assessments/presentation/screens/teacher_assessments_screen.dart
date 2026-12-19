// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/states/error_state_view.dart';
import '../../../../shared/states/loading_state_view.dart';
import '../../../../shared/states/status_banner.dart';
import '../../../../shared/widgets/section_header.dart';
import '../controllers/teacher_assessments_controller.dart';
import '../widgets/assessment_preview_dialog.dart';
import '../widgets/teacher_assessment_editor.dart';
import '../widgets/teacher_assessment_list_section.dart';
import '../widgets/teacher_assessments_overview_bar.dart';

/// Responsive Teacher Assessments & Quiz Management screen.
class TeacherAssessmentsScreen extends StatefulWidget {
  const TeacherAssessmentsScreen({
    super.key,
    required this.controller,
  });

  final TeacherAssessmentsController controller;

  @override
  State<TeacherAssessmentsScreen> createState() =>
      _TeacherAssessmentsScreenState();
}

class _TeacherAssessmentsScreenState extends State<TeacherAssessmentsScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.controller.status == TeacherAssessmentsStatus.initial) {
      widget.controller.load();
    }
  }

  @override
  void didUpdateWidget(covariant TeacherAssessmentsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller &&
        widget.controller.status == TeacherAssessmentsStatus.initial) {
      widget.controller.load();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final controller = widget.controller;

        return SingleChildScrollView(
          child: PageContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionHeader(
                  isPageTitle: true,
                  title: 'Assessments & Quiz Management',
                  subtitle:
                      'Author quizzes, configure question banks, preview layouts, and manage publishing',
                  trailing: controller.isEditing
                      ? null
                      : Wrap(
                          spacing: AppSpacing.xs,
                          runSpacing: AppSpacing.xs,
                          children: [
                            OutlinedButton.icon(
                              onPressed:
                                  controller.status ==
                                      TeacherAssessmentsStatus.loading
                                  ? null
                                  : controller.load,
                              icon: const Icon(Icons.refresh, size: 18),
                              label: const Text('Refresh'),
                            ),
                            FilledButton.icon(
                              onPressed:
                                  controller.status ==
                                      TeacherAssessmentsStatus.loading
                                  ? null
                                  : controller.beginCreateAssessment,
                              icon: const Icon(Icons.add, size: 18),
                              label: const Text('Create Assessment'),
                            ),
                          ],
                        ),
                ),
                if (controller.isDevelopmentFixture &&
                    controller.notice != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  StatusBanner(
                    tone: BannerTone.info,
                    title: 'Development Fixture Data',
                    message: controller.notice!,
                  ),
                ],
                if (controller.actionFeedback != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  StatusBanner(
                    tone: BannerTone.success,
                    title: 'Assessment updated',
                    message: controller.actionFeedback!,
                  ),
                ],
                if (controller.actionError != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  StatusBanner(
                    tone: BannerTone.danger,
                    title: 'Action unavailable',
                    message: controller.actionError!,
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                switch (controller.status) {
                  TeacherAssessmentsStatus.initial ||
                  TeacherAssessmentsStatus.loading => const LoadingStateView(
                    message: 'Loading course assessments...',
                  ),
                  TeacherAssessmentsStatus.error => ErrorStateView(
                    title: 'Unable to load assessments',
                    message:
                        controller.errorMessage ??
                        'An unexpected error occurred.',
                    onRetry: controller.load,
                  ),
                  TeacherAssessmentsStatus.empty when !controller.isEditing =>
                    EmptyStateView(
                      icon: Icons.assignment_outlined,
                      title: 'No assessments created yet',
                      message:
                          'Create an assessment to add Multiple Choice, True/False, and Short Answer questions.',
                      actionLabel: 'Create Assessment',
                      onAction: controller.beginCreateAssessment,
                    ),
                  TeacherAssessmentsStatus.empty ||
                  TeacherAssessmentsStatus.loaded =>
                    controller.isEditing
                        ? TeacherAssessmentEditor(
                            controller: controller,
                            onPreviewDraft: (draft) =>
                                showTeacherAssessmentPreviewDialog(
                                  context,
                                  draft,
                                ),
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              TeacherAssessmentsOverviewBar(
                                metrics: controller.metrics,
                              ),
                              const SizedBox(height: AppSpacing.lg),
                              TeacherAssessmentListSection(
                                controller: controller,
                                onPreview: (assessment) =>
                                    showTeacherAssessmentPreviewDialog(
                                      context,
                                      assessment,
                                    ),
                              ),
                            ],
                          ),
                },
              ],
            ),
          ),
        );
      },
    );
  }
}
