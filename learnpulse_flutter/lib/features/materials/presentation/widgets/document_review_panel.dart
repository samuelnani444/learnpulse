// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/empty_state_view.dart';
import '../../../../shared/states/loading_state_view.dart';
import '../../../../shared/states/status_banner.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../domain/models/extracted_content.dart';
import '../../domain/models/material_document.dart';
import '../controllers/teacher_materials_controller.dart';
import 'processing_pipeline_stepper.dart';

/// Displays document metadata, 8-stage pipeline status, representative
/// extracted text excerpts, and editable concept draft approval/rejection.
class DocumentReviewPanel extends StatelessWidget {
  const DocumentReviewPanel({
    super.key,
    required this.controller,
  });

  final TeacherMaterialsController controller;

  Future<void> _showEditDraftDialog(
    BuildContext context,
    ConceptDraftItem draft,
  ) async {
    final updated =
        await showDialog<
          ({String label, String objective, ConceptDifficulty? difficulty})
        >(
          context: context,
          builder: (_) => _EditDraftDialog(draft: draft),
        );

    if (updated != null) {
      controller.updateDraftConcept(
        draft.draftId,
        label: updated.label,
        learningObjective: updated.objective,
        difficulty: updated.difficulty,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final doc = controller.selectedDocument;
    if (doc == null) {
      return const AppCard(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: EmptyStateView(
          icon: Icons.fact_check_outlined,
          title: 'Select a document to review',
          message:
              'Choose any uploaded PDF from the document list to inspect '
              'metadata, 8-stage pipeline status, extracted excerpts, and concept drafts.',
        ),
      );
    }

    final colors = context.lpColors;
    final bundle = controller.reviewBundle;
    final drafts = controller.editableDrafts;
    final approvedCount = drafts
        .where((d) => d.decision == ConceptDraftDecision.approved)
        .length;
    final rejectedCount = drafts
        .where((d) => d.decision == ConceptDraftDecision.rejected)
        .length;
    final pendingCount = drafts.length - approvedCount - rejectedCount;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Document Detail & Extracted Content Review',
            style: context.textStyles.titleLarge,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            doc.fileName,
            style: context.textStyles.titleMedium?.copyWith(
              color: colors.brand,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            '${doc.courseCode} — ${doc.courseTitle} • ${doc.subject} • '
            '${doc.fileType} (${doc.formattedSize})'
            '${doc.pageCount != null ? ' • ${doc.pageCount} pages' : ''}'
            '${doc.chunkCount != null ? ' • ${doc.chunkCount} chunks' : ''}',
            style: context.textStyles.bodyMedium,
          ),
          if (!doc.isSimulatedLocal &&
              doc.processingStage != DocumentProcessingStage.failed &&
              doc.processingStage.stepNumber >=
                  DocumentProcessingStage.documentReceived.stepNumber) ...[
            const SizedBox(height: AppSpacing.xs),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                key: const ValueKey('teacher_materials_download_pdf_button'),
                onPressed: controller.isDownloadingDocument
                    ? null
                    : () => controller.openSignedDownload(doc),
                icon: const Icon(Icons.download_outlined, size: 16),
                label: Text(
                  controller.isDownloadingDocument
                      ? 'Preparing Download...'
                      : 'Open Signed PDF',
                ),
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          ProcessingPipelineStepper(
            document: doc,
            isRetrying: controller.isUploading,
            onRetry: doc.supportsProcessingRetry
                ? () => controller.retryDocument(doc)
                : null,
          ),
          if (!doc.isSimulatedLocal &&
              doc.processingStage != DocumentProcessingStage.failed &&
              doc.processingStage.stepNumber >=
                  DocumentProcessingStage.extractionCompleted.stepNumber) ...[
            const SizedBox(height: AppSpacing.md),
            _AiExtractionCard(
              document: doc,
              isTriggering: controller.isTriggeringExtraction,
              onTriggerExtraction: () =>
                  controller.triggerConceptExtraction(doc),
              onRefresh: controller.load,
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          if (doc.isSimulatedLocal)
            const StatusBanner(
              tone: BannerTone.info,
              title: 'Simulated Extraction Fixture',
              message:
                  'Excerpts, confidence scores, and concept drafts shown here come from local development fixtures—no real AI extraction has run.',
            ),
          if (controller.reviewError != null) ...[
            const SizedBox(height: AppSpacing.sm),
            StatusBanner(
              tone: BannerTone.danger,
              title: 'Review error',
              message: controller.reviewError!,
            ),
          ],
          if (controller.reviewFeedback != null) ...[
            const SizedBox(height: AppSpacing.sm),
            StatusBanner(
              tone: BannerTone.success,
              title: 'Review updated',
              message: controller.reviewFeedback!,
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          if (controller.isLoadingReview)
            const LoadingStateView(
              compact: true,
              message: 'Loading extracted excerpts and concept drafts...',
            )
          else if (doc.processingStage == DocumentProcessingStage.failed)
            const SizedBox.shrink()
          else if (doc.processingStage.stepNumber <
              DocumentProcessingStage.extractionCompleted.stepNumber)
            StatusBanner(
              tone: BannerTone.warning,
              title: 'Extraction still in progress',
              message:
                  'Excerpts and candidate concepts become available once Stage 7 (Extraction completed) finishes.',
            )
          else if (bundle != null) ...[
            Text(
              bundle.supportsStandaloneExcerpts
                  ? 'Extracted Text Excerpts (${bundle.excerpts.length})'
                  : 'Source Citations from Extracted Concepts (${bundle.excerpts.length})',
              style: context.textStyles.titleMedium,
            ),
            const SizedBox(height: AppSpacing.sm),
            if (bundle.excerpts.isEmpty)
              Text(
                bundle.supportsStandaloneExcerpts
                    ? 'No text excerpts present in fixture.'
                    : 'No concept source citations attached to this document yet.',
                style: context.textStyles.bodyMedium,
              )
            else
              Column(
                children: [
                  for (final excerpt in bundle.excerpts) ...[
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
                          Wrap(
                            spacing: AppSpacing.xs,
                            runSpacing: AppSpacing.xxs,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: colors.brandSubtle,
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusFull,
                                  ),
                                ),
                                child: Text(
                                  'Page ${excerpt.pageNumber}',
                                  style: context.textStyles.labelSmall
                                      ?.copyWith(
                                        color: colors.brand,
                                      ),
                                ),
                              ),
                              Text(
                                excerpt.sectionTitle,
                                style: context.textStyles.titleSmall,
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            excerpt.content,
                            style: context.textStyles.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                  ],
                ],
              ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Concept Drafts (${drafts.length})',
                    style: context.textStyles.titleMedium,
                  ),
                ),
                Text(
                  '$approvedCount approved • $rejectedCount rejected • $pendingCount pending',
                  style: context.textStyles.labelSmall,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            if (drafts.isEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Text(
                  doc.isSimulatedLocal
                      ? 'No concept drafts generated yet.'
                      : 'No extracted concepts are linked to this document yet. Trigger AI extraction above once PDF processing finishes.',
                  style: context.textStyles.bodyMedium,
                ),
              ),
            for (final draft in drafts) ...[
              _ConceptDraftCard(
                draft: draft,
                colors: colors,
                onEdit: () => _showEditDraftDialog(context, draft),
                onApprove: () => controller.updateDraftConcept(
                  draft.draftId,
                  decision: ConceptDraftDecision.approved,
                ),
                onReject: () => controller.updateDraftConcept(
                  draft.draftId,
                  decision: ConceptDraftDecision.rejected,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
            if (drafts.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.xs),
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    FilledButton.icon(
                      key: const ValueKey(
                        'teacher_materials_save_review_button',
                      ),
                      onPressed: controller.isSavingReview
                          ? null
                          : controller.saveReview,
                      icon: const Icon(Icons.save_outlined, size: 18),
                      label: Text(
                        controller.isSavingReview
                            ? 'Saving Review...'
                            : 'Save Review Changes',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}

class _ConceptDraftCard extends StatelessWidget {
  const _ConceptDraftCard({
    required this.draft,
    required this.colors,
    required this.onEdit,
    required this.onApprove,
    required this.onReject,
  });

  final ConceptDraftItem draft;
  final LearnPulseColors colors;
  final VoidCallback onEdit;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    final badgePalette = switch (draft.decision) {
      ConceptDraftDecision.approved => (
        fg: colors.success,
        bg: colors.successBackground,
      ),
      ConceptDraftDecision.rejected => (
        fg: colors.danger,
        bg: colors.dangerBackground,
      ),
      ConceptDraftDecision.pending => (
        fg: colors.warning,
        bg: colors.warningBackground,
      ),
    };

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceSubtle,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
          color: draft.decision == ConceptDraftDecision.approved
              ? colors.success.withValues(alpha: 0.45)
              : draft.decision == ConceptDraftDecision.rejected
              ? colors.danger.withValues(alpha: 0.4)
              : colors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                draft.label,
                style: context.textStyles.titleSmall,
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: badgePalette.bg,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  draft.decision.label,
                  style: context.textStyles.labelSmall?.copyWith(
                    color: badgePalette.fg,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  border: Border.all(color: colors.border),
                ),
                child: Text(
                  draft.confidencePercent != null
                      ? '${draft.formattedPages} • ${draft.confidencePercent!.toStringAsFixed(0)}% confidence'
                      : '${draft.formattedPages}'
                            '${draft.difficulty != null ? ' • ${draft.difficulty!.label}' : ''}',
                  style: context.textStyles.labelSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            draft.learningObjective,
            style: context.textStyles.bodyMedium,
          ),
          if (draft.prerequisiteTitles.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xxs,
              children: [
                for (final prereq in draft.prerequisiteTitles)
                  Chip(
                    visualDensity: VisualDensity.compact,
                    label: Text('Prereq: $prereq'),
                  ),
              ],
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              OutlinedButton.icon(
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined, size: 16),
                label: const Text('Edit'),
              ),
              FilledButton.tonalIcon(
                onPressed: onApprove,
                icon: Icon(
                  Icons.check_circle_outline,
                  size: 16,
                  color: colors.success,
                ),
                label: const Text('Approve'),
              ),
              OutlinedButton.icon(
                onPressed: onReject,
                icon: Icon(
                  Icons.cancel_outlined,
                  size: 16,
                  color: colors.danger,
                ),
                label: const Text('Reject'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EditDraftDialog extends StatefulWidget {
  const _EditDraftDialog({required this.draft});

  final ConceptDraftItem draft;

  @override
  State<_EditDraftDialog> createState() => _EditDraftDialogState();
}

class _EditDraftDialogState extends State<_EditDraftDialog> {
  late final TextEditingController _labelController;
  late final TextEditingController _objectiveController;
  ConceptDifficulty? _difficulty;
  String? _validationError;

  @override
  void initState() {
    super.initState();
    _labelController = TextEditingController(text: widget.draft.label);
    _objectiveController = TextEditingController(
      text: widget.draft.learningObjective,
    );
    _difficulty = widget.draft.difficulty;
  }

  @override
  void dispose() {
    _labelController.dispose();
    _objectiveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Draft Concept'),
      content: SingleChildScrollView(
        child: SizedBox(
          width: 440,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _labelController,
                decoration: const InputDecoration(
                  labelText: 'Concept Label',
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _objectiveController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Learning Objective',
                ),
              ),
              if (_difficulty != null) ...[
                const SizedBox(height: AppSpacing.md),
                DropdownButtonFormField<ConceptDifficulty>(
                  initialValue: _difficulty,
                  decoration: const InputDecoration(labelText: 'Difficulty'),
                  items: [
                    for (final level in ConceptDifficulty.values)
                      DropdownMenuItem(value: level, child: Text(level.label)),
                  ],
                  onChanged: (next) {
                    if (next != null) setState(() => _difficulty = next);
                  },
                ),
              ],
              if (_validationError != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  _validationError!,
                  style: context.textStyles.bodySmall?.copyWith(
                    color: context.lpColors.danger,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            final nextLabel = _labelController.text.trim();
            final nextObjective = _objectiveController.text.trim();
            if (nextLabel.length < 2 || nextLabel.length > 100) {
              setState(
                () => _validationError =
                    'Concept label must be 2 to 100 characters.',
              );
              return;
            }
            if (nextObjective.isNotEmpty &&
                (nextObjective.length < 10 || nextObjective.length > 1000)) {
              setState(
                () => _validationError =
                    'Learning objective must be 10 to 1000 characters.',
              );
              return;
            }
            Navigator.of(context).pop((
              label: nextLabel,
              objective: nextObjective.isEmpty
                  ? widget.draft.learningObjective
                  : nextObjective,
              difficulty: _difficulty,
            ));
          },
          child: const Text('Apply'),
        ),
      ],
    );
  }
}

class _AiExtractionCard extends StatelessWidget {
  const _AiExtractionCard({
    required this.document,
    required this.isTriggering,
    required this.onTriggerExtraction,
    required this.onRefresh,
  });

  final MaterialDocument document;
  final bool isTriggering;
  final VoidCallback onTriggerExtraction;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final job = document.aiExtractionJob;
    final canTrigger =
        !isTriggering &&
        (job == null || job.status == AiExtractionStatus.failed);

    final statusText = job == null
        ? (document.identifiedConceptCount > 0
              ? 'Concepts already persisted (${document.identifiedConceptCount}).'
              : 'PDF text extracted (${document.chunkCount ?? 0} chunks). Ready for concept extraction.')
        : '${job.status.label} (Job ${job.jobId}'
              '${job.errorMessage != null ? ' — ${job.errorMessage}' : ''})';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceSubtle,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('AI Concept Extraction', style: context.textStyles.titleSmall),
          const SizedBox(height: 4),
          Text(statusText, style: context.textStyles.bodySmall),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              FilledButton.icon(
                key: const ValueKey(
                  'teacher_materials_extract_concepts_button',
                ),
                onPressed: canTrigger ? onTriggerExtraction : null,
                icon: const Icon(Icons.auto_awesome_outlined, size: 16),
                label: Text(
                  isTriggering
                      ? 'Submitting Extraction...'
                      : (job?.status == AiExtractionStatus.failed
                            ? 'Retry AI Extraction'
                            : (job != null
                                  ? job.status.label
                                  : 'Extract Concepts')),
                ),
              ),
              OutlinedButton.icon(
                onPressed: onRefresh,
                icon: const Icon(Icons.refresh, size: 16),
                label: const Text('Refresh Status'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
