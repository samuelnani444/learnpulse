import 'dart:math' as math;

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

/// Data point rendered by [MasteryTrendChart].
@immutable
class TrendChartPoint {
  const TrendChartPoint({
    required this.label,
    required this.valuePercent,
  });

  final String label;
  final double valuePercent;
}

/// Clean SaaS line-and-area chart for longitudinal mastery or progress trends.
class MasteryTrendChart extends StatelessWidget {
  const MasteryTrendChart({
    super.key,
    required this.points,
    this.height = 176,
    this.emptyMessage = 'Not enough mastery history yet.',
  });

  final List<TrendChartPoint> points;
  final double height;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    if (points.length < 2) {
      return SizedBox(
        height: height,
        child: Center(
          child: Text(emptyMessage, style: context.textStyles.bodySmall),
        ),
      );
    }

    return Semantics(
      label:
          'Mastery trend chart from ${points.first.label} (${points.first.valuePercent.round()}%) '
          'to ${points.last.label} (${points.last.valuePercent.round()}%)',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: height,
            child: CustomPaint(
              painter: _TrendLinePainter(
                points: points,
                lineColor: colors.brand,
                fillColor: colors.brand.withValues(alpha: 0.12),
                gridColor: colors.border,
                surfaceColor: colors.surface,
                labelStyle:
                    context.textStyles.labelSmall ??
                    TextStyle(fontSize: 11, color: colors.textMuted),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Padding(
            padding: const EdgeInsets.only(left: 42),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final point in points)
                  Flexible(
                    child: Text(
                      point.label,
                      style: context.textStyles.labelSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TrendLinePainter extends CustomPainter {
  _TrendLinePainter({
    required this.points,
    required this.lineColor,
    required this.fillColor,
    required this.gridColor,
    required this.surfaceColor,
    required this.labelStyle,
  });

  final List<TrendChartPoint> points;
  final Color lineColor;
  final Color fillColor;
  final Color gridColor;
  final Color surfaceColor;
  final TextStyle labelStyle;

  @override
  void paint(Canvas canvas, Size size) {
    const leftPad = 42.0;
    const topPad = 10.0;
    const bottomPad = 10.0;
    const rightPad = 8.0;

    final chartWidth = math.max(1.0, size.width - leftPad - rightPad);
    final chartHeight = math.max(1.0, size.height - topPad - bottomPad);

    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;

    for (final tick in [0, 50, 100]) {
      final y = topPad + chartHeight * (1 - tick / 100);
      canvas.drawLine(
        Offset(leftPad, y),
        Offset(size.width - rightPad, y),
        gridPaint,
      );

      final textPainter = TextPainter(
        text: TextSpan(text: '$tick%', style: labelStyle),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: leftPad - 6);
      textPainter.paint(
        canvas,
        Offset(0, y - textPainter.height / 2),
      );
    }

    final offsets = <Offset>[];
    for (var i = 0; i < points.length; i++) {
      final t = i / (points.length - 1);
      final clamped = points[i].valuePercent.clamp(0.0, 100.0);
      final x = leftPad + chartWidth * t;
      final y = topPad + chartHeight * (1 - clamped / 100);
      offsets.add(Offset(x, y));
    }

    final linePath = Path()..moveTo(offsets.first.dx, offsets.first.dy);
    for (var i = 1; i < offsets.length; i++) {
      final prev = offsets[i - 1];
      final curr = offsets[i];
      final midX = (prev.dx + curr.dx) / 2;
      linePath.cubicTo(midX, prev.dy, midX, curr.dy, curr.dx, curr.dy);
    }

    final fillPath = Path.from(linePath)
      ..lineTo(offsets.last.dx, topPad + chartHeight)
      ..lineTo(offsets.first.dx, topPad + chartHeight)
      ..close();

    canvas.drawPath(
      fillPath,
      Paint()
        ..color = fillColor
        ..style = PaintingStyle.fill,
    );

    canvas.drawPath(
      linePath,
      Paint()
        ..color = lineColor
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke,
    );

    final dotFill = Paint()..color = lineColor;
    final dotStroke = Paint()
      ..color = surfaceColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    for (final point in offsets) {
      canvas.drawCircle(point, 4.5, dotFill);
      canvas.drawCircle(point, 4.5, dotStroke);
    }
  }

  @override
  bool shouldRepaint(covariant _TrendLinePainter oldDelegate) {
    return oldDelegate.points != points ||
        oldDelegate.lineColor != lineColor ||
        oldDelegate.gridColor != gridColor;
  }
}

/// Segmented horizontal bar visualizing concept counts across [MasteryBand]s.
class MasteryDistributionBar extends StatelessWidget {
  const MasteryDistributionBar({
    super.key,
    required this.distribution,
    this.countUnitLabel,
    this.emptyMessage = 'No concepts assessed yet.',
  });

  final Map<MasteryBand, int> distribution;
  final String? countUnitLabel;
  final String emptyMessage;

  static const List<MasteryBand> _orderedBands = [
    MasteryBand.mastered,
    MasteryBand.proficient,
    MasteryBand.developing,
    MasteryBand.critical,
    MasteryBand.unassessed,
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.lpColors;
    final total = distribution.values.fold<int>(0, (sum, count) => sum + count);

    if (total == 0) {
      return Text(
        emptyMessage,
        style: context.textStyles.bodySmall,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          child: SizedBox(
            height: 12,
            child: Row(
              children: [
                for (final band in _orderedBands)
                  if ((distribution[band] ?? 0) > 0)
                    Expanded(
                      flex: distribution[band]!,
                      child: Container(
                        color: colors.masteryStyle(band).foreground,
                      ),
                    ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.xs,
          children: [
            for (final band in _orderedBands)
              if ((distribution[band] ?? 0) > 0)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: colors.masteryStyle(band).foreground,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      countUnitLabel != null && countUnitLabel!.isNotEmpty
                          ? '${_bandLabel(band)}: ${distribution[band]} $countUnitLabel'
                          : '${_bandLabel(band)}: ${distribution[band]}',
                      style: context.textStyles.labelMedium,
                    ),
                  ],
                ),
          ],
        ),
      ],
    );
  }

  String _bandLabel(MasteryBand band) {
    return switch (band) {
      MasteryBand.mastered => 'Mastered',
      MasteryBand.proficient => 'Proficient',
      MasteryBand.developing => 'Developing',
      MasteryBand.critical => 'Critical',
      MasteryBand.unassessed => 'Unassessed',
    };
  }
}
