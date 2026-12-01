import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../layout/app_layout.dart';
import '../l10n/l10n.dart';
import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../theme/app_typography.dart';
import 'app_buttons.dart';
import 'glass_container.dart';

/// Scrollable page with an iOS-style collapsing large title and glass bar.
class GlassPageScaffold extends StatelessWidget {
  const GlassPageScaffold({
    super.key,
    required this.title,
    required this.slivers,
    this.actions = const <Widget>[],
    this.showBack = false,
    this.hasTabBar = false,
    this.floatingActionButton,
    this.onBack,
  });

  final String title;
  final List<Widget> slivers;
  final List<Widget> actions;
  final bool showBack;
  final bool hasTabBar;
  final Widget? floatingActionButton;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final double topInset = MediaQuery.paddingOf(context).top;
    final double bottomPadding = AppLayout.contentBottomPadding(
      context,
      hasTabBar: hasTabBar,
    );
    final double largeTitleExtent =
        (MediaQuery.textScalerOf(context).scale(34) * 1.12 + 12).clamp(
          56.0,
          96.0,
        );
    final AppColors colors = context.appColors;
    final Locale locale = Localizations.localeOf(context);
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    final Color topGlow = Color.alphaBlend(
      AppPalette.white.withValues(alpha: dark ? 0.055 : 0.35),
      colors.background,
    );
    return Scaffold(
      backgroundColor: colors.background,
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[topGlow, colors.background],
          ),
        ),
        child: Stack(
          children: <Widget>[
            CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: <Widget>[
                SliverPersistentHeader(
                  pinned: true,
                  delegate: _GlassHeaderDelegate(
                    title: title,
                    colors: colors,
                    locale: locale,
                    topInset: topInset,
                    largeTitleExtent: largeTitleExtent,
                    showBack: showBack,
                    actions: actions,
                    onBack: onBack ?? () => Navigator.of(context).maybePop(),
                  ),
                ),
                ...slivers,
                SliverToBoxAdapter(child: SizedBox(height: bottomPadding)),
              ],
            ),
            if (floatingActionButton != null)
              PositionedDirectional(
                end: AppSpacing.screen,
                bottom: bottomPadding + AppSpacing.sm,
                child: floatingActionButton!,
              ),
          ],
        ),
      ),
    );
  }
}

class _GlassHeaderDelegate extends SliverPersistentHeaderDelegate {
  _GlassHeaderDelegate({
    required this.title,
    required this.colors,
    required this.locale,
    required this.topInset,
    required this.largeTitleExtent,
    required this.showBack,
    required this.actions,
    required this.onBack,
  });

  final String title;
  final AppColors colors;
  final Locale locale;
  final double topInset;
  final double largeTitleExtent;
  final bool showBack;
  final List<Widget> actions;
  final VoidCallback onBack;

  static const double _barHeight = 56;

  @override
  double get minExtent => topInset + _barHeight;

  @override
  double get maxExtent => topInset + _barHeight + largeTitleExtent;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final double range = maxExtent - minExtent;
    final double progress = (shrinkOffset / range).clamp(0.0, 1.0);
    // Scroll-linked values are intentionally linear: no easing lag between the
    // finger and the title or the bar tint.
    final double glassOpacity = progress;
    final double largeOpacity = (1 - progress * 1.55).clamp(0.0, 1.0);
    final double titleOpacity = ((progress - 0.70) / 0.22).clamp(0.0, 1.0);
    final bool rtl = Directionality.of(context) == TextDirection.rtl;

    return Stack(
      children: <Widget>[
        Positioned.fill(
          child: IgnorePointer(
            child: GlassContainer(
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(AppRadii.card),
              ),
              // A light-glass nav bar keeps the global backdrop-filter budget
              // for the sheet, tab bar, and search field.
              useBlur: false,
              fill: colors.glassFillStrong,
              opacity: glassOpacity,
              padding: EdgeInsets.zero,
              child: const SizedBox.expand(),
            ),
          ),
        ),
        Positioned(
          top: topInset,
          left: 0,
          right: 0,
          height: _barHeight,
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.sm,
            ),
            child: Row(
              children: <Widget>[
                if (showBack)
                  AppIconButton(
                    icon: rtl
                        ? CupertinoIcons.chevron_forward
                        : CupertinoIcons.chevron_back,
                    tooltip: context.l10n.backTooltip,
                    onPressed: onBack,
                  )
                else
                  const SizedBox(width: AppSpacing.minTouch),
                Expanded(
                  child: Center(
                    child: Opacity(
                      opacity: titleOpacity,
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.texts.titleMedium,
                      ),
                    ),
                  ),
                ),
                ...actions,
                if (actions.isEmpty) const SizedBox(width: AppSpacing.minTouch),
              ],
            ),
          ),
        ),
        Positioned(
          top: topInset + _barHeight,
          left: 0,
          right: 0,
          height: largeTitleExtent,
          child: IgnorePointer(
            child: Transform.translate(
              offset: Offset(0, -progress * 10),
              child: Opacity(
                opacity: largeOpacity,
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: AppSpacing.screen,
                  ),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        title,
                        maxLines: 1,
                        softWrap: false,
                        style: context.texts.displayMedium,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  bool shouldRebuild(covariant _GlassHeaderDelegate oldDelegate) {
    return oldDelegate.title != title ||
        oldDelegate.colors != colors ||
        oldDelegate.locale != locale ||
        oldDelegate.topInset != topInset ||
        oldDelegate.largeTitleExtent != largeTitleExtent ||
        oldDelegate.showBack != showBack ||
        oldDelegate.actions != actions;
  }
}
