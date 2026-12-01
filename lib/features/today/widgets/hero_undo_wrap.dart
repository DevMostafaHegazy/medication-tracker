import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/glass_text_action.dart';

/// Appends the hero's post-take Undo action below the main hero copy.
class HeroUndoWrap extends StatelessWidget {
  const HeroUndoWrap({
    super.key,
    required this.child,
    required this.label,
    required this.onPressed,
  });

  final Widget child;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        child,
        const SizedBox(height: AppSpacing.md),
        GlassTextAction(
          label: label,
          height: 32,
          foreground: context.appColors.onHero,
          fill: GlassTokens.heroButtonFill,
          onPressed: onPressed,
          icon: CupertinoIcons.arrow_uturn_left,
        ),
      ],
    );
  }
}
