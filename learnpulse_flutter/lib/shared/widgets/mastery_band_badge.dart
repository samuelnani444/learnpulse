// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

/// Accessible badge pairing color, icon, and text label for [MasteryBand].
class MasteryBandBadge extends StatelessWidget {
  const MasteryBandBadge({
    super.key,
    required this.band,
    this.scorePercentage,
    this.compact = false,
  });

  final MasteryBand band;
  final double? scorePercentage;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final style = context.lpColors.masteryStyle(band);
    final meta = switch (band) {
      MasteryBand.unassessed => (
        label: 'Unassessed',
        icon: Icons.radio_button_unchecked,
      ),
      MasteryBand.critical => (
        label: 'Critical',
        icon: Icons.priority_high_rounded,
      ),
      MasteryBand.developing => (
        label: 'Developing',
        icon: Icons.trending_flat_rounded,
      ),
      MasteryBand.proficient => (
        label: 'Proficient',
        icon: Icons.check_circle_outline_rounded,
      ),
      MasteryBand.mastered => (
        label: 'Mastered',
        icon: Icons.verified_outlined,
      ),
    };

    final text = scorePercentage != null
        ? '${meta.label} · ${scorePercentage!.round()}%'
        : meta.label;

    return Semantics(
      label: 'Mastery status: $text',
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? AppSpacing.xs : AppSpacing.sm,
          vertical: compact ? 3 : 5,
        ),
        decoration: BoxDecoration(
          color: style.background,
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          border: Border.all(color: style.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              meta.icon,
              size: compact ? 13 : 15,
              color: style.foreground,
            ),
            const SizedBox(width: 5),
            Text(
              text,
              style:
                  (compact
                          ? context.textStyles.labelSmall
                          : context.textStyles.labelMedium)
                      ?.copyWith(color: style.foreground),
            ),
          ],
        ),
      ),
    );
  }
}
