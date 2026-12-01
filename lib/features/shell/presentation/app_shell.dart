import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/layout/app_layout.dart';
import '../../../core/services/toast_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/motion.dart';
import '../../../core/widgets/glass_config.dart';
import '../../../core/widgets/glass_tab_bar.dart';
import '../../../core/widgets/sheet_progress.dart';

/// Animated container for the five persistent tab navigators.
class AnimatedBranchContainer extends StatelessWidget {
  const AnimatedBranchContainer({
    super.key,
    required this.currentIndex,
    required this.children,
  });

  final int currentIndex;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        for (int index = 0; index < children.length; index++)
          _BranchTransition(
            key: ValueKey<int>(index),
            active: index == currentIndex,
            child: IgnorePointer(
              ignoring: index != currentIndex,
              child: ExcludeSemantics(
                excluding: index != currentIndex,
                child: TickerMode(
                  enabled: index == currentIndex,
                  child: RepaintBoundary(child: children[index]),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Retargetable fade-through with a six-point vertical shift. The subtree is
/// passed as AnimatedBuilder's child so tab changes never rebuild a screen.
class _BranchTransition extends StatefulWidget {
  const _BranchTransition({
    super.key,
    required this.active,
    required this.child,
  });

  final bool active;
  final Widget child;

  @override
  State<_BranchTransition> createState() => _BranchTransitionState();
}

class _BranchTransitionState extends State<_BranchTransition>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController.unbounded(
    vsync: this,
    value: widget.active ? 1 : 0,
  );
  late final Animation<double> _opacity = _controller.drive(
    Tween<double>(begin: 0, end: 1),
  );

  @override
  void didUpdateWidget(covariant _BranchTransition oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.active != widget.active) {
      Motion.springTo(
        _controller,
        widget.active ? 1 : 0,
        spring: Motion.smooth,
        reduceMotion: MediaQuery.disableAnimationsOf(context),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Lite glass is the default on low-end phones. Tabs swap without a
    // whole-screen opacity layer, which is the most expensive part of the
    // transition on old GPUs.
    if (GlassConfig.isLite) {
      return Offstage(offstage: !widget.active, child: widget.child);
    }
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (BuildContext context, Widget? child) {
        final double value = _controller.value.clamp(0.0, 1.0);
        final double shift = widget.active ? (1 - value) * 6 : -(1 - value) * 3;
        return FadeTransition(
          opacity: _opacity,
          child: Transform.translate(offset: Offset(0, shift), child: child),
        );
      },
    );
  }
}

/// Persistent tab scaffold with the floating Liquid Glass tab bar.
class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell>
    with SingleTickerProviderStateMixin {
  final SheetProgressHub _hub = SheetProgressHub();
  late final AnimationController _barVisibility = AnimationController.unbounded(
    vsync: this,
    value: 1,
  );
  bool _keyboardVisible = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final bool visible = MediaQuery.viewInsetsOf(context).bottom > 0;
    if (visible == _keyboardVisible) return;
    _keyboardVisible = visible;
    Motion.springTo(
      _barVisibility,
      visible ? 0 : 1,
      spring: Motion.snappy,
      reduceMotion: MediaQuery.disableAnimationsOf(context),
    );
  }

  @override
  void dispose() {
    _barVisibility.dispose();
    _hub.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final List<GlassTabItem> items = <GlassTabItem>[
      GlassTabItem(
        icon: CupertinoIcons.house,
        activeIcon: CupertinoIcons.house_fill,
        label: l10n.todayTab,
      ),
      GlassTabItem(
        icon: CupertinoIcons.capsule,
        activeIcon: CupertinoIcons.capsule_fill,
        label: l10n.medicationsTab,
      ),
      GlassTabItem(
        icon: CupertinoIcons.rectangle_stack,
        activeIcon: CupertinoIcons.rectangle_stack_fill,
        label: l10n.recordsTab,
      ),
      GlassTabItem(
        icon: CupertinoIcons.calendar,
        activeIcon: CupertinoIcons.calendar_today,
        label: l10n.historyTab,
      ),
      GlassTabItem(
        icon: CupertinoIcons.gear,
        activeIcon: CupertinoIcons.gear_alt_fill,
        label: l10n.settingsTab,
      ),
    ];
    return SheetHubScope(
      hub: _hub,
      child: TabBarClearanceScope(
        clearance:
            AppLayout.tabBarClearance + MediaQuery.paddingOf(context).bottom,
        child: ColoredBox(
          color: context.appColors.background,
          child: Stack(
            children: <Widget>[
              Positioned.fill(child: widget.navigationShell),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: _KeyboardTabBarTransition(
                  animation: _barVisibility,
                  child: _SheetTabBarTransition(
                    progress: _hub.progress,
                    enabled: widget.navigationShell.currentIndex == 0,
                    child: GlassTabBar(
                      items: items,
                      currentIndex: widget.navigationShell.currentIndex,
                      onSelected: (int index) {
                        toast.dismiss();
                        widget.navigationShell.goBranch(
                          index,
                          initialLocation:
                              index == widget.navigationShell.currentIndex,
                        );
                      },
                    ),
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

/// Keyboard choreography: the bar slides down and fades out on a spring.
class _KeyboardTabBarTransition extends StatelessWidget {
  const _KeyboardTabBarTransition({
    required this.animation,
    required this.child,
  });

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (BuildContext context, Widget? child) {
        final double value = animation.value.clamp(0.0, 1.0);
        if (value <= 0.001) {
          return Offstage(offstage: true, child: child);
        }
        return IgnorePointer(
          ignoring: value < 0.95,
          child: Opacity(
            opacity: value,
            child: Transform.translate(
              offset: Offset(0, (1 - value) * Motion.sheetTabBarTravel),
              child: child,
            ),
          ),
        );
      },
    );
  }
}

class _SheetTabBarTransition extends StatelessWidget {
  const _SheetTabBarTransition({
    required this.progress,
    required this.enabled,
    required this.child,
  });

  final ValueListenable<double> progress;
  final bool enabled;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<double>(
      valueListenable: progress,
      child: child,
      builder: (BuildContext context, double raw, Widget? child) {
        final double p = enabled ? raw.clamp(0.0, 1.0) : 0;
        return Offstage(
          offstage: p >= 0.999,
          child: IgnorePointer(
            ignoring: p > 0.15,
            child: Opacity(
              opacity: (1 - p).clamp(0.0, 1.0),
              child: Transform.translate(
                offset: Offset(0, p * Motion.sheetTabBarTravel),
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}
