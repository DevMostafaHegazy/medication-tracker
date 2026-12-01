import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/light_glass.dart';

/// The live white dot. It is a separate widget moved with Transform only.
class DayArcOrb extends StatelessWidget {
  const DayArcOrb({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            AppPalette.white,
            AppPalette.white.withValues(alpha: 0.80),
          ],
        ),
        border: Border.all(
          color: AppPalette.white.withValues(alpha: 0.92),
          width: 0.7,
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppPalette.black.withValues(alpha: 0.28),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
    );
  }
}

/// Positions a chip above a mark without letting it leave the arc box.
class DayArcChipAt extends StatelessWidget {
  const DayArcChipAt({
    super.key,
    required this.label,
    required this.point,
    required this.canvasSize,
  });

  final String label;
  final Offset point;
  final Size canvasSize;

  @override
  Widget build(BuildContext context) {
    final double chipWidth = math.min(
      220.0,
      math.max(120.0, canvasSize.width - 16),
    );
    final double left = (point.dx - chipWidth / 2).clamp(
      8.0,
      math.max(8.0, canvasSize.width - chipWidth - 8),
    );
    final double top = (point.dy - 46).clamp(0.0, canvasSize.height - 24);
    return Positioned(
      left: left,
      top: top,
      width: chipWidth,
      child: DayArcChip(label: label),
    );
  }
}

/// A small light-glass chip shown above a tapped dose mark.
class DayArcChip extends StatelessWidget {
  const DayArcChip({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return LightGlass(
      borderRadius: const BorderRadius.all(Radius.circular(999)),
      fill: AppPalette.white.withValues(alpha: 0.16),
      borderStart: AppPalette.white.withValues(alpha: 0.44),
      borderEnd: AppPalette.white.withValues(alpha: 0.08),
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: context.texts.labelMedium?.copyWith(
          color: AppPalette.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
