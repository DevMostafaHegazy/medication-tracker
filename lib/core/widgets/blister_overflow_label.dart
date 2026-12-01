import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import 'light_glass.dart';

/// The +N capsule at the end of a full strip.
class BlisterOverflowLabel extends StatelessWidget {
  const BlisterOverflowLabel({
    super.key,
    required this.label,
    required this.width,
  });

  final String label;
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: 24,
      child: LightGlass(
        borderRadius: const BorderRadius.all(Radius.circular(24)),
        fill: AppPalette.white.withValues(alpha: 0.16),
        borderStart: AppPalette.white.withValues(alpha: 0.34),
        borderEnd: AppPalette.white.withValues(alpha: 0.06),
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              textDirection: TextDirection.ltr,
              maxLines: 1,
              style: context.texts.labelSmall?.copyWith(
                color: AppPalette.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
