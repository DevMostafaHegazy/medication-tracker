import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/motion.dart';
import '../../../core/widgets/blister_pack.dart';
import '../../../core/widgets/blister_slot.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/press_scale.dart';
import 'hero_swap.dart';
import 'hero_typography.dart';

/// Empty Today hero: the honest zero, one clear action, and the strip that
/// will fill as medications are added.
class TodayEmptyHero extends StatelessWidget {
  const TodayEmptyHero({
    super.key,
    required this.onAdd,
    this.blister = BlisterStripData.empty,
    this.onEmptySlot,
    this.onFilledSlot,
    this.compact = false,
    this.blisterReady = true,
  });

  final VoidCallback onAdd;
  final BlisterStripData blister;
  final VoidCallback? onEmptySlot;
  final ValueChanged<BlisterSlot>? onFilledSlot;
  final bool compact;
  final bool blisterReady;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final AppLocalizations l10n = context.l10n;
    final bool isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        StaggeredHeroLine(
          index: 0,
          child: Text(
            l10n.medications,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: heroLabelStyle(context, colors),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        StaggeredHeroLine(
          index: 1,
          child: _ZeroReveal(
            child: Text(
              '0',
              maxLines: 1,
              textAlign: TextAlign.center,
              style: heroNumberStyle(context, colors, 92, isArabic),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        StaggeredHeroLine(
          index: 2,
          child: Text(
            l10n.addFirstMedication,
            maxLines: 2,
            textAlign: TextAlign.center,
            style: context.texts.bodyLarge?.copyWith(
              color: colors.onHero,
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        StaggeredHeroLine(
          index: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Align(
                alignment: Alignment.center,
                child: IntrinsicWidth(
                  child: _AddMedicationButton(
                    onTap: onAdd,
                    label: l10n.addMedication,
                  ),
                ),
              ),
              SizedBox(height: compact ? AppSpacing.xs : AppSpacing.md),
              BlisterPack(
                data: blister,
                compact: compact,
                allowFillAnimation: blisterReady,
                onEmptyTap: onEmptySlot ?? onAdd,
                onFilledTap: onFilledSlot ?? (BlisterSlot _) {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ZeroReveal extends StatefulWidget {
  const _ZeroReveal({required this.child});

  final Widget child;

  @override
  State<_ZeroReveal> createState() => _ZeroRevealState();
}

class _ZeroRevealState extends State<_ZeroReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: Motion.entrance,
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (BuildContext context, Widget? child) {
        final double t = Curves.easeOutCubic.transform(_controller.value);
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * 10),
            child: child,
          ),
        );
      },
    );
  }
}

class _AddMedicationButton extends StatelessWidget {
  const _AddMedicationButton({required this.onTap, required this.label});

  final VoidCallback onTap;
  final String label;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final Color fill = Color.alphaBlend(
      colors.hero.withValues(alpha: 0.30),
      GlassTokens.heroButtonFill,
    );
    return PressScale(
      scale: 0.95,
      onTap: onTap,
      child: Semantics(
        button: true,
        label: label,
        child: LightGlass(
          height: 44,
          borderRadius: AppRadii.pillRadius,
          fill: fill,
          borderStart: colors.glassEdgeBright,
          borderEnd: colors.glassEdgeDim,
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.lg,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(CupertinoIcons.add, size: 17, color: colors.onHero),
              const SizedBox(width: AppSpacing.sm),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: context.texts.labelLarge?.copyWith(
                    color: colors.onHero,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
