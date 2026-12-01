import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';

/// Deep base with a large solid red hero area. The sheet blurs this red, so
/// glass always has something colorful to read against.
class HeroBackdrop extends StatelessWidget {
  const HeroBackdrop({super.key, this.heightFraction = 0.70});

  final double heightFraction;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final bool light = Theme.of(context).brightness == Brightness.light;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        // Light glass over cream reads as a white fog. In light mode the red
        // hero continues behind the whole sheet so the glass stays red-tinted.
        final double fraction = light ? 1.0 : heightFraction;
        return Stack(
          fit: StackFit.expand,
          children: <Widget>[
            ColoredBox(color: colors.background),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: constraints.maxHeight * fraction.clamp(0.2, 1.0),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.hero,
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(AppRadii.sheet),
                  ),
                ),
                child: const SizedBox.expand(),
              ),
            ),
          ],
        );
      },
    );
  }
}
