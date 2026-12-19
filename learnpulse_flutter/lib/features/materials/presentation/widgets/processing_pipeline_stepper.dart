// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/states/status_banner.dart';
import '../../domain/models/material_document.dart';

/// Displays the 8-stage PDF processing workflow with active, completed,
/// pending, and failure/retry states.
class ProcessingPipelineStepper extends StatelessWidget {
  const ProcessingPipelineStepper({
    super.key,
    required this.document,
    this.onRetry,
    this.isRetrying = false,
  });

  final MaterialDocument document;
  final VoidCallback? onRetry;
  final bool isRetrying;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final currentStage = document.processingStage;
    final isFailed = currentStage == DocumentProcessingStage.failed;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              'Processing Pipeline (8 Stages)',
              style: context.textStyles.titleSmall,
            ),
            if (document.isSimulatedLocal)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: colors.infoBackground,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  border: Border.all(
                    color: colors.info.withValues(alpha: 0.35),
                  ),
                ),
                child: Text(
                  'Simulated workflow',
                  style: context.textStyles.labelSmall?.copyWith(
                    color: colors.info,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        if (isFailed) ...[
          StatusBanner(
            tone: BannerTone.danger,
            title: 'Processing failed',
            message:
                document.failureReason ??
                (document.isSimulatedLocal
                    ? 'PDF extraction failed during simulated processing.'
                    : 'PDF validation or text extraction failed on the server.'),
            action: (!document.supportsProcessingRetry || onRetry == null)
                ? null
                : FilledButton.icon(
                    onPressed: isRetrying ? null : onRetry,
                    icon: const Icon(Icons.refresh, size: 16),
                    label: Text(isRetrying ? 'Retrying...' : 'Retry'),
                  ),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        Wrap(
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          children: [
            for (final stage in DocumentProcessingStage.pipelineOrder)
              _StageChip(
                stage: stage,
                currentStage: currentStage,
                isFailed: isFailed,
              ),
          ],
        ),
      ],
    );
  }
}

class _StageChip extends StatelessWidget {
  const _StageChip({
    required this.stage,
    required this.currentStage,
    required this.isFailed,
  });

  final DocumentProcessingStage stage;
  final DocumentProcessingStage currentStage;
  final bool isFailed;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final bool isCompleted =
        !isFailed && currentStage.stepNumber > stage.stepNumber;
    final bool isCurrent = !isFailed && currentStage == stage;

    final Color bg;
    final Color fg;
    final Color border;
    final IconData icon;

    if (isCompleted) {
      bg = colors.successBackground;
      fg = colors.success;
      border = colors.success.withValues(alpha: 0.35);
      icon = Icons.check_circle;
    } else if (isCurrent) {
      bg = colors.brandSubtle;
      fg = colors.brand;
      border = colors.brand.withValues(alpha: 0.5);
      icon = Icons.radio_button_checked;
    } else {
      bg = colors.surfaceSubtle;
      fg = colors.textMuted;
      border = colors.border;
      icon = Icons.radio_button_unchecked;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs + 2,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: fg),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              '${stage.stepNumber}. ${stage.label}',
              style: context.textStyles.labelSmall?.copyWith(
                color: fg,
                fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
