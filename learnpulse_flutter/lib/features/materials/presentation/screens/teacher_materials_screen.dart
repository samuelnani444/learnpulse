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
import '../controllers/teacher_materials_controller.dart';
import '../widgets/document_list_section.dart';
import '../widgets/document_review_panel.dart';
import '../widgets/materials_overview_bar.dart';
import '../widgets/pdf_upload_panel.dart';

/// Responsive Teacher Materials & PDF Management screen.
class TeacherMaterialsScreen extends StatefulWidget {
  const TeacherMaterialsScreen({
    super.key,
    required this.controller,
  });

  final TeacherMaterialsController controller;

  @override
  State<TeacherMaterialsScreen> createState() => _TeacherMaterialsScreenState();
}

class _TeacherMaterialsScreenState extends State<TeacherMaterialsScreen> {
  final GlobalKey _reviewPanelKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    if (widget.controller.status == TeacherMaterialsStatus.initial) {
      widget.controller.load();
    }
  }

  @override
  void didUpdateWidget(covariant TeacherMaterialsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller &&
        widget.controller.status == TeacherMaterialsStatus.initial) {
      widget.controller.load();
    }
  }

  void _scrollToReviewIfStacked() {
    final targetContext = _reviewPanelKey.currentContext;
    if (targetContext == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final ctx = _reviewPanelKey.currentContext;
      if (ctx != null) {
        Scrollable.ensureVisible(
          ctx,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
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
                  title: 'Learning Materials & PDF Management',
                  subtitle:
                      'Upload course PDFs, monitor 8-stage extraction progress, and review concept drafts',
                  trailing: OutlinedButton.icon(
                    onPressed:
                        controller.status == TeacherMaterialsStatus.loading
                        ? null
                        : controller.load,
                    icon: const Icon(Icons.refresh, size: 18),
                    label: const Text('Refresh'),
                  ),
                ),
                if (controller.isDevelopmentFixture &&
                    controller.notice != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  StatusBanner(
                    tone: BannerTone.info,
                    title: 'Development Fixture & Simulated Processing',
                    message: controller.notice!,
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                switch (controller.status) {
                  TeacherMaterialsStatus.initial ||
                  TeacherMaterialsStatus.loading => const LoadingStateView(
                    message: 'Loading course materials and pipeline state...',
                  ),
                  TeacherMaterialsStatus.error => ErrorStateView(
                    title: 'Unable to load learning materials',
                    message:
                        controller.errorMessage ??
                        'An unexpected error occurred.',
                    onRetry: controller.load,
                  ),
                  TeacherMaterialsStatus.empty => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      EmptyStateView(
                        icon: Icons.upload_file_outlined,
                        title: 'No course documents yet',
                        message: controller.isDevelopmentFixture
                            ? 'Select a PDF file below to run the simulated upload and 8-stage concept extraction workflow.'
                            : 'Select a PDF file below to upload it to private course storage and run text extraction.',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      PdfUploadPanel(controller: controller),
                    ],
                  ),
                  TeacherMaterialsStatus.loaded => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      MaterialsOverviewBar(metrics: controller.metrics),
                      const SizedBox(height: AppSpacing.lg),
                      ResponsiveLayout(
                        desktop: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 6,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  PdfUploadPanel(controller: controller),
                                  const SizedBox(height: AppSpacing.lg),
                                  DocumentListSection(controller: controller),
                                ],
                              ),
                            ),
                            const SizedBox(width: AppSpacing.lg),
                            Expanded(
                              flex: 5,
                              child: DocumentReviewPanel(
                                controller: controller,
                              ),
                            ),
                          ],
                        ),
                        tablet: _buildStackedWorkspace(controller),
                        mobile: _buildStackedWorkspace(controller),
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

  Widget _buildStackedWorkspace(TeacherMaterialsController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PdfUploadPanel(controller: controller),
        const SizedBox(height: AppSpacing.lg),
        DocumentListSection(
          controller: controller,
          onInspectDocument: (_) => _scrollToReviewIfStacked(),
        ),
        const SizedBox(height: AppSpacing.lg),
        KeyedSubtree(
          key: _reviewPanelKey,
          child: DocumentReviewPanel(controller: controller),
        ),
      ],
    );
  }
}
