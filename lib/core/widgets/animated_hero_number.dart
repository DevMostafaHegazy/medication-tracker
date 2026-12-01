import 'package:material_ui/material_ui.dart';

import '../theme/app_typography.dart';
import '../theme/motion.dart';
import '../utils/app_date_format.dart';

/// A number that transitions between values with a short count animation.
class AnimatedHeroNumber extends StatelessWidget {
  const AnimatedHeroNumber({
    super.key,
    required this.value,
    this.suffix = '',
    this.placeholder = '—',
    this.style,
    this.textAlign = TextAlign.start,
  });

  final num? value;
  final String suffix;
  final String placeholder;
  final TextStyle? style;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    if (value == null) {
      return Text(placeholder, style: style, textAlign: textAlign);
    }
    final String language = Localizations.localeOf(context).languageCode;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: value!.toDouble()),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : Motion.slow,
      curve: Motion.easeOut,
      builder: (BuildContext context, double current, Widget? child) {
        final String formatted = AppDate.formatNumber(
          current.round(),
          language,
        );
        return Text(
          '$formatted$suffix',
          style:
              style?.copyWith(
                fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
              ) ??
              context.texts.displayLarge,
          textAlign: textAlign,
        );
      },
    );
  }
}
