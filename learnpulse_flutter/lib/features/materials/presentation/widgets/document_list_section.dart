// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../domain/models/material_document.dart';
import '../controllers/teacher_materials_controller.dart';

/// Displays searchable, filterable course documents with metadata, processing
/// & extraction status badges, retry/review actions, and delete confirmation.
class DocumentListSection extends StatefulWidget {
  const DocumentListSection({
    super.key,
    required this.controller,
    this.onInspectDocument,
  });

  final TeacherMaterialsController controller;
  final ValueChanged<MaterialDocument>? onInspectDocument;

  @override
  State<DocumentListSection> createState() => _DocumentListSectionState();
}

class _DocumentListSectionState extends State<DocumentListSection> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: widget.controller.searchQuery,
    );
  }

  @override
  void didUpdateWidget(covariant DocumentListSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller.searchQuery.isEmpty &&
        _searchController.text.isNotEmpty) {
      _searchController.clear();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _confirmDelete(MaterialDocument doc) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Document?'),
        content: Text(
          doc.isSimulatedLocal
              ? 'Remove "${doc.fileName}" from ${doc.courseCode} (${doc.courseTitle})? '
                    'In development mode this updates local state only.'
              : 'Permanently delete "${doc.fileName}" from ${doc.courseCode} (${doc.courseTitle}) and remove its stored PDF and extracted chunks?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await widget.controller.deleteDocument(doc);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final colors = context.lpColors;
    final isMobile = Breakpoints.isMobile(context);
    final hasActiveFilters =
        controller.courseFilterId != null ||
        controller.subjectFilter != null ||
        controller.stageFilter != null ||
        controller.searchQuery.trim().isNotEmpty;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Course Documents',
                      style: context.textStyles.titleLarge,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Search, filter by course/subject/stage, inspect extracted concepts, or manage materials',
                      style: context.textStyles.bodyMedium,
                    ),
                  ],
                ),
              ),
              if (hasActiveFilters)
                TextButton.icon(
                  onPressed: controller.resetFilters,
                  icon: const Icon(Icons.filter_alt_off_outlined, size: 18),
                  label: const Text('Reset Filters'),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _searchController,
            onChanged: controller.setSearchQuery,
            decoration: InputDecoration(
              hintText: 'Search documents by filename, course, or subject...',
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
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              SizedBox(
                width: isMobile ? double.infinity : 220,
                child: DropdownButtonFormField<String?>(
                  key: ValueKey('course-${controller.courseFilterId}'),
                  initialValue: controller.courseFilterId,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Course',
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                  ),
                  items: [
                    const DropdownMenuItem<String?>(
                      value: null,
                      child: Text('All Courses'),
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
              SizedBox(
                width: isMobile ? double.infinity : 190,
                child: DropdownButtonFormField<String?>(
                  key: ValueKey('subject-${controller.subjectFilter}'),
                  initialValue: controller.subjectFilter,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Subject',
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                  ),
                  items: [
                    const DropdownMenuItem<String?>(
                      value: null,
                      child: Text('All Subjects'),
                    ),
                    for (final subject in controller.availableSubjects)
                      DropdownMenuItem<String?>(
                        value: subject,
                        child: Text(
                          subject,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: controller.setSubjectFilter,
                ),
              ),
              SizedBox(
                width: isMobile ? double.infinity : 210,
                child: DropdownButtonFormField<DocumentProcessingStage?>(
                  key: ValueKey('stage-${controller.stageFilter?.name}'),
                  initialValue: controller.stageFilter,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Processing Stage',
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                  ),
                  items: [
                    const DropdownMenuItem<DocumentProcessingStage?>(
                      value: null,
                      child: Text('All Stages'),
                    ),
                    for (final stage in DocumentProcessingStage.values)
                      DropdownMenuItem<DocumentProcessingStage?>(
                        value: stage,
                        child: Text(
                          stage.label,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: controller.setStageFilter,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (controller.documents.isEmpty)
            EmptyStateView(
              icon: Icons.find_in_page_outlined,
              title: 'No matching documents',
              message: hasActiveFilters
                  ? 'No uploaded PDFs match the current search or filter criteria.'
                  : 'Upload a PDF above to inspect extracted text and concepts.',
              actionLabel: hasActiveFilters ? 'Reset Filters' : null,
              onAction: hasActiveFilters ? controller.resetFilters : null,
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.documents.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (context, index) {
                final doc = controller.documents[index];
                final isSelected =
                    controller.selectedDocument?.documentId == doc.documentId;
                return _DocumentRowCard(
                  document: doc,
                  isSelected: isSelected,
                  isBusy: controller.isUploading || controller.isDeleting,
                  colors: colors,
                  onInspect: () {
                    controller.openDocumentForReview(doc);
                    widget.onInspectDocument?.call(doc);
                  },
                  onRetry: () => controller.retryDocument(doc),
                  onDelete: () => _confirmDelete(doc),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _DocumentRowCard extends StatelessWidget {
  const _DocumentRowCard({
    required this.document,
    required this.isSelected,
    required this.isBusy,
    required this.colors,
    required this.onInspect,
    required this.onRetry,
    required this.onDelete,
  });

  final MaterialDocument document;
  final bool isSelected;
  final bool isBusy;
  final LearnPulseColors colors;
  final VoidCallback onInspect;
  final VoidCallback onRetry;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final stageColors = _stagePalette(document.processingStage, colors);
    final extractionColors = _extractionPalette(
      document.extractionStatus,
      colors,
    );
    final uploadedLabel = _formatDate(document.uploadedAt);

    return InkWell(
      onTap: onInspect,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: isSelected
              ? colors.brandSubtle.withValues(alpha: 0.45)
              : colors.surfaceSubtle,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(
            color: isSelected ? colors.brand : colors.border,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 38,
                  height: 38,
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
                      Text(
                        document.fileName,
                        style: context.textStyles.titleSmall,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${document.courseCode} • ${document.courseTitle} • ${document.subject}',
                        style: context.textStyles.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                _MetaBadge(
                  label: '${document.fileType} • ${document.formattedSize}',
                  fg: colors.textSecondary,
                  bg: colors.surface,
                  border: colors.border,
                ),
                _MetaBadge(
                  label: 'Uploaded $uploadedLabel',
                  fg: colors.textSecondary,
                  bg: colors.surface,
                  border: colors.border,
                ),
                _MetaBadge(
                  label: document.processingStage.label,
                  fg: stageColors.fg,
                  bg: stageColors.bg,
                  border: stageColors.fg.withValues(alpha: 0.3),
                ),
                _MetaBadge(
                  label: document.extractionStatus.label,
                  fg: extractionColors.fg,
                  bg: extractionColors.bg,
                  border: extractionColors.fg.withValues(alpha: 0.3),
                ),
                if (document.identifiedConceptCount > 0)
                  _MetaBadge(
                    label:
                        '${document.approvedConceptCount}/${document.identifiedConceptCount} concepts approved',
                    fg: colors.brand,
                    bg: colors.brandSubtle,
                    border: colors.brand.withValues(alpha: 0.3),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                OutlinedButton.icon(
                  onPressed: onInspect,
                  icon: const Icon(Icons.rate_review_outlined, size: 16),
                  label: const Text('Inspect & Review'),
                ),
                if (document.processingStage ==
                        DocumentProcessingStage.failed &&
                    document.supportsProcessingRetry)
                  FilledButton.icon(
                    onPressed: isBusy ? null : onRetry,
                    icon: const Icon(Icons.refresh, size: 16),
                    label: const Text('Retry'),
                  ),
                TextButton.icon(
                  onPressed: isBusy ? null : onDelete,
                  icon: Icon(
                    Icons.delete_outline,
                    size: 16,
                    color: colors.danger,
                  ),
                  label: Text(
                    'Delete',
                    style: TextStyle(color: colors.danger),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  ({Color fg, Color bg}) _stagePalette(
    DocumentProcessingStage stage,
    LearnPulseColors colors,
  ) {
    return switch (stage) {
      DocumentProcessingStage.extractionCompleted => (
        fg: colors.success,
        bg: colors.successBackground,
      ),
      DocumentProcessingStage.reviewRequired => (
        fg: colors.warning,
        bg: colors.warningBackground,
      ),
      DocumentProcessingStage.failed => (
        fg: colors.danger,
        bg: colors.dangerBackground,
      ),
      _ => (fg: colors.info, bg: colors.infoBackground),
    };
  }

  ({Color fg, Color bg}) _extractionPalette(
    DocumentExtractionStatus status,
    LearnPulseColors colors,
  ) {
    return switch (status) {
      DocumentExtractionStatus.reviewedApproved => (
        fg: colors.success,
        bg: colors.successBackground,
      ),
      DocumentExtractionStatus.awaitingReview => (
        fg: colors.warning,
        bg: colors.warningBackground,
      ),
      DocumentExtractionStatus.failed => (
        fg: colors.danger,
        bg: colors.dangerBackground,
      ),
      _ => (fg: colors.textSecondary, bg: colors.surfaceSubtle),
    };
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final local = date.toLocal();
    return '${months[local.month - 1]} ${local.day}, ${local.year}';
  }
}

class _MetaBadge extends StatelessWidget {
  const _MetaBadge({
    required this.label,
    required this.fg,
    required this.bg,
    required this.border,
  });

  final String label;
  final Color fg;
  final Color bg;
  final Color border;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs + 2,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(color: border),
      ),
      child: Text(
        label,
        style: context.textStyles.labelSmall?.copyWith(color: fg),
      ),
    );
  }
}
