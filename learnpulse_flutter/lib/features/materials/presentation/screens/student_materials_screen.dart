// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/states/error_state_view.dart';
import '../../../../shared/states/loading_state_view.dart';
import '../../../../shared/states/status_banner.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../domain/models/student_material.dart';
import '../controllers/student_materials_controller.dart';

/// Separate student-facing learning materials library and preview screen.
class StudentMaterialsScreen extends StatefulWidget {
  const StudentMaterialsScreen({
    super.key,
    required this.controller,
  });

  final StudentMaterialsController controller;

  @override
  State<StudentMaterialsScreen> createState() => _StudentMaterialsScreenState();
}

class _StudentMaterialsScreenState extends State<StudentMaterialsScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: widget.controller.searchQuery,
    );
    if (widget.controller.status == StudentMaterialsStatus.initial) {
      widget.controller.load();
    }
  }

  @override
  void didUpdateWidget(covariant StudentMaterialsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller &&
        widget.controller.status == StudentMaterialsStatus.initial) {
      widget.controller.load();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openMaterialPreview(StudentMaterialItem item) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final colors = dialogContext.lpColors;
        return AlertDialog(
          title: Text(item.title),
          content: SingleChildScrollView(
            child: SizedBox(
              width: 560,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${item.courseCode} — ${item.courseTitle} • ${item.subject}',
                    style: dialogContext.textStyles.titleSmall,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${item.fileType} (${item.formattedSize})'
                    '${item.pageCount != null ? ' • ${item.pageCount} pages' : ''}'
                    ' • ${item.availability.label}',
                    style: dialogContext.textStyles.bodySmall,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    item.summary,
                    style: dialogContext.textStyles.bodyMedium,
                  ),
                  if (item.approvedConceptLabels.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Approved Key Concepts',
                      style: dialogContext.textStyles.titleSmall,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xs,
                      children: [
                        for (final concept in item.approvedConceptLabels)
                          Chip(label: Text(concept)),
                      ],
                    ),
                  ],
                  if (item.prerequisiteConceptLabels.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Concept Prerequisites',
                      style: dialogContext.textStyles.titleSmall,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xs,
                      children: [
                        for (final prereq in item.prerequisiteConceptLabels)
                          Chip(label: Text(prereq)),
                      ],
                    ),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  if (item.availability ==
                      StudentMaterialAvailability.processing)
                    const StatusBanner(
                      tone: BannerTone.warning,
                      title: 'Material Processing',
                      message:
                          'Your instructor is finalizing concept review for this PDF. Preview excerpts will appear once published.',
                    )
                  else if (item.previewExcerpts.isEmpty &&
                      widget.controller.isDevelopmentFixture)
                    const StatusBanner(
                      tone: BannerTone.info,
                      title: 'Development Preview Notice',
                      message:
                          'Simulated preview: full PDF streaming will connect to signed Serverpod download URLs in backend integration.',
                    )
                  else if (item.previewExcerpts.isEmpty)
                    Text(
                      'No text citations attached to approved concepts yet. Download the PDF below to view full material.',
                      style: dialogContext.textStyles.bodyMedium,
                    )
                  else ...[
                    Text(
                      widget.controller.isDevelopmentFixture
                          ? 'Representative Excerpts (Development Fixture)'
                          : 'Cited Excerpts from Approved Concepts',
                      style: dialogContext.textStyles.titleSmall,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    for (final excerpt in item.previewExcerpts) ...[
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        decoration: BoxDecoration(
                          color: colors.surfaceSubtle,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusSm,
                          ),
                          border: Border.all(color: colors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Page ${excerpt.pageNumber} — ${excerpt.sectionTitle}',
                              style: dialogContext.textStyles.labelMedium
                                  ?.copyWith(color: colors.brand),
                            ),
                            const SizedBox(height: AppSpacing.xxs),
                            Text(
                              excerpt.content,
                              style: dialogContext.textStyles.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                    ],
                  ],
                ],
              ),
            ),
          ),
          actions: [
            if (item.supportsSignedDownload)
              OutlinedButton.icon(
                key: const ValueKey('student_material_dialog_download_button'),
                onPressed:
                    widget.controller.downloadingDocumentId == item.documentId
                    ? null
                    : () => widget.controller.downloadMaterial(item),
                icon: const Icon(Icons.download_outlined, size: 18),
                label: Text(
                  widget.controller.downloadingDocumentId == item.documentId
                      ? 'Preparing PDF...'
                      : 'Download PDF',
                ),
              ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Close Preview'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final controller = widget.controller;
        final isMobile = Breakpoints.isMobile(context);
        final hasFilters =
            controller.selectedCourseId != null ||
            controller.searchQuery.trim().isNotEmpty;

        return SingleChildScrollView(
          child: PageContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionHeader(
                  isPageTitle: true,
                  title: 'Course Learning Materials',
                  subtitle:
                      'Browse published study guides, lecture PDFs, and instructor-approved concepts',
                  trailing: OutlinedButton.icon(
                    onPressed:
                        controller.status == StudentMaterialsStatus.loading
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
                    title: 'Development Fixture Data',
                    message: controller.notice!,
                  ),
                ],
                if (controller.downloadError != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  StatusBanner(
                    tone: BannerTone.danger,
                    title: 'Download issue',
                    message: controller.downloadError!,
                  ),
                ],
                if (controller.downloadFeedback != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  StatusBanner(
                    tone: BannerTone.success,
                    title: 'Download ready',
                    message: controller.downloadFeedback!,
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                switch (controller.status) {
                  StudentMaterialsStatus.initial ||
                  StudentMaterialsStatus.loading => const LoadingStateView(
                    message: 'Loading course materials...',
                  ),
                  StudentMaterialsStatus.error => ErrorStateView(
                    title: 'Unable to load course materials',
                    message:
                        controller.errorMessage ??
                        'An unexpected error occurred.',
                    onRetry: controller.load,
                  ),
                  StudentMaterialsStatus.empty => const EmptyStateView(
                    icon: Icons.menu_book_outlined,
                    title: 'No course materials available',
                    message:
                        'Materials uploaded and published by your instructors will appear here.',
                  ),
                  StudentMaterialsStatus.loaded => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppCard(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.sm,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            SizedBox(
                              width: isMobile ? double.infinity : 340,
                              child: TextField(
                                controller: _searchController,
                                onChanged: controller.setSearchQuery,
                                decoration: InputDecoration(
                                  hintText:
                                      'Search materials by title, course, or concept...',
                                  prefixIcon: const Icon(Icons.search),
                                  suffixIcon: controller.searchQuery.isNotEmpty
                                      ? IconButton(
                                          tooltip: 'Clear search',
                                          icon: const Icon(Icons.close),
                                          onPressed: () {
                                            _searchController.clear();
                                            controller.setSearchQuery('');
                                          },
                                        )
                                      : null,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: isMobile ? double.infinity : 260,
                              child: DropdownButtonFormField<String?>(
                                key: ValueKey(
                                  'student-course-${controller.selectedCourseId}',
                                ),
                                initialValue: controller.selectedCourseId,
                                isExpanded: true,
                                decoration: const InputDecoration(
                                  labelText: 'Filter by Course',
                                ),
                                items: [
                                  const DropdownMenuItem<String?>(
                                    value: null,
                                    child: Text('All Enrolled Courses'),
                                  ),
                                  for (final course in controller.courses)
                                    DropdownMenuItem<String?>(
                                      value: course.courseId,
                                      child: Text(
                                        '${course.code} — ${course.title}',
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                ],
                                onChanged: controller.setCourseFilter,
                              ),
                            ),
                            if (hasFilters)
                              TextButton.icon(
                                onPressed: () {
                                  _searchController.clear();
                                  controller.resetFilters();
                                },
                                icon: const Icon(
                                  Icons.filter_alt_off_outlined,
                                  size: 18,
                                ),
                                label: const Text('Reset Filters'),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      if (controller.materials.isEmpty)
                        EmptyStateView(
                          icon: Icons.search_off_outlined,
                          title: 'No matching course materials',
                          message:
                              'Try adjusting your search keywords or course filter.',
                          actionLabel: 'Reset Filters',
                          onAction: () {
                            _searchController.clear();
                            controller.resetFilters();
                          },
                        )
                      else
                        ResponsiveGrid(
                          desktopColumns: 2,
                          tabletColumns: 2,
                          mobileColumns: 1,
                          spacing: AppSpacing.md,
                          children: [
                            for (final item in controller.materials)
                              _StudentMaterialCard(
                                item: item,
                                isDownloading:
                                    controller.downloadingDocumentId ==
                                    item.documentId,
                                onOpenPreview: () => _openMaterialPreview(item),
                                onDownload: item.supportsSignedDownload
                                    ? () => controller.downloadMaterial(item)
                                    : null,
                              ),
                          ],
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

class _StudentMaterialCard extends StatelessWidget {
  const _StudentMaterialCard({
    required this.item,
    required this.onOpenPreview,
    this.isDownloading = false,
    this.onDownload,
  });

  final StudentMaterialItem item;
  final VoidCallback onOpenPreview;
  final bool isDownloading;
  final VoidCallback? onDownload;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final isAvailable =
        item.availability == StudentMaterialAvailability.available;
    final statusFg = isAvailable ? colors.success : colors.warning;
    final statusBg = isAvailable
        ? colors.successBackground
        : colors.warningBackground;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: colors.brandSubtle,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: Icon(
                  Icons.picture_as_pdf_outlined,
                  color: colors.brand,
                  size: 20,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title, style: context.textStyles.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      '${item.courseCode} • ${item.courseTitle} • ${item.subject}',
                      style: context.textStyles.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs + 2,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: statusBg,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  border: Border.all(color: statusFg.withValues(alpha: 0.3)),
                ),
                child: Text(
                  item.availability.label,
                  style: context.textStyles.labelSmall?.copyWith(
                    color: statusFg,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            item.summary,
            style: context.textStyles.bodyMedium,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            '${item.fileType} • ${item.formattedSize}'
            '${item.pageCount != null ? ' • ${item.pageCount} pages' : ''}',
            style: context.textStyles.labelSmall,
          ),
          if (item.approvedConceptLabels.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xxs,
              children: [
                for (final concept in item.approvedConceptLabels.take(4))
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surfaceSubtle,
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusFull,
                      ),
                      border: Border.all(color: colors.border),
                    ),
                    child: Text(
                      concept,
                      style: context.textStyles.labelSmall,
                    ),
                  ),
              ],
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              FilledButton.tonalIcon(
                onPressed: onOpenPreview,
                icon: const Icon(Icons.visibility_outlined, size: 18),
                label: Text(
                  isAvailable ? 'Open Material Preview' : 'View Status',
                ),
              ),
              if (onDownload != null)
                OutlinedButton.icon(
                  key: ValueKey('student_download_pdf_${item.documentId}'),
                  onPressed: isDownloading ? null : onDownload,
                  icon: const Icon(Icons.download_outlined, size: 18),
                  label: Text(isDownloading ? 'Preparing...' : 'Download PDF'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
