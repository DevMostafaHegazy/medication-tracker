import 'package:material_ui/material_ui.dart';

import '../theme/app_tokens.dart';

/// Shared layout geometry. The floating tab bar clearance is defined once and
/// read by every page, form, detail page, and the Today sheet.
abstract final class AppLayout {
  static const double tabBarHeight = 58;
  static const double tabBarBottomMargin = 12;

  /// Extra breathing room between content and the tab bar.
  static const double tabBarBreathingRoom = AppSpacing.lg;

  /// Tab bar height + bottom margin + breathing room. A live screen adds the
  /// system bottom inset through [TabBarClearanceScope].
  static const double tabBarClearance =
      tabBarHeight + tabBarBottomMargin + tabBarBreathingRoom;

  /// Clearance published by the shell. Falls back to the same formula when a
  /// screen is rendered without the shell (for example in a widget test).
  static double clearanceOf(BuildContext context) {
    final double? scoped = TabBarClearanceScope.maybeOf(context);
    return scoped ?? tabBarClearance + MediaQuery.paddingOf(context).bottom;
  }

  /// Bottom padding for scrollable content. When the keyboard is visible the
  /// tab bar is hidden, so the keyboard inset replaces its clearance. Detail
  /// pages above the tab shell use only the safe-area inset.
  static double contentBottomPadding(
    BuildContext context, {
    bool hasTabBar = false,
  }) {
    final double keyboard = MediaQuery.viewInsetsOf(context).bottom;
    if (keyboard > 0) return keyboard + tabBarBreathingRoom;
    if (!hasTabBar) return MediaQuery.paddingOf(context).bottom;
    return clearanceOf(context);
  }

  /// Vertical distance from the bottom of the screen to the top of the
  /// floating tab bar, including its margin. Used by tests and overlays.
  static double tabBarTopInset(BuildContext context) {
    return tabBarHeight +
        tabBarBottomMargin +
        MediaQuery.paddingOf(context).bottom;
  }
}

/// Publishes the tab bar clearance to every screen inside the tab shell.
class TabBarClearanceScope extends InheritedWidget {
  const TabBarClearanceScope({
    super.key,
    required this.clearance,
    required super.child,
  });

  final double clearance;

  static double? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<TabBarClearanceScope>()
        ?.clearance;
  }

  @override
  bool updateShouldNotify(TabBarClearanceScope oldWidget) {
    return oldWidget.clearance != clearance;
  }
}
