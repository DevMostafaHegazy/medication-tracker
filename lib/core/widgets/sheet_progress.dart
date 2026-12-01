import 'package:material_ui/material_ui.dart';

/// Shared, mutable sheet progress. The sheet writes a normalized 0..1 value;
/// the shell tab bar and the hero read it without rebuilding the page tree.
class SheetProgressHub {
  final ValueNotifier<double> progress = ValueNotifier<double>(0);
  final ValueNotifier<double> velocity = ValueNotifier<double>(0);

  void publish(double value, double velocityValue) {
    final double clamped = value.clamp(0.0, 1.0);
    if ((progress.value - clamped).abs() > 0.0001) {
      progress.value = clamped;
    }
    velocity.value = velocityValue;
  }

  void reset() {
    progress.value = 0;
    velocity.value = 0;
  }

  void dispose() {
    progress.dispose();
    velocity.dispose();
  }
}

/// Provides the shell-level progress hub. Screens publish their sheet value
/// into it; the floating tab bar listens without rebuilding the page.
class SheetHubScope extends InheritedWidget {
  const SheetHubScope({super.key, required this.hub, required super.child});

  final SheetProgressHub hub;

  static SheetProgressHub? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<SheetHubScope>()?.hub;
  }

  @override
  bool updateShouldNotify(SheetHubScope oldWidget) => oldWidget.hub != hub;
}

/// Provides the live sheet animation to hero content without exposing the
/// scaffold's state. Descendants listen with AnimatedBuilder and keep their
/// subtrees as the `child` argument.
class SheetProgressScope extends InheritedWidget {
  const SheetProgressScope({
    super.key,
    required this.animation,
    required this.hub,
    required super.child,
  });

  final Animation<double> animation;
  final SheetProgressHub hub;

  static SheetProgressScope? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<SheetProgressScope>();
  }

  static SheetProgressScope of(BuildContext context) {
    final SheetProgressScope? scope = maybeOf(context);
    assert(scope != null, 'No SheetProgressScope above this widget.');
    return scope!;
  }

  @override
  bool updateShouldNotify(SheetProgressScope oldWidget) {
    return oldWidget.animation != animation || oldWidget.hub != hub;
  }
}

/// Rebuilds only the small animated subtree that depends on sheet progress.
class SheetProgressBuilder extends StatelessWidget {
  const SheetProgressBuilder({
    super.key,
    required this.builder,
    this.child,
    this.fallback = 0,
  });

  final Widget Function(BuildContext context, double progress, Widget? child)
  builder;
  final Widget? child;
  final double fallback;

  @override
  Widget build(BuildContext context) {
    final SheetProgressScope? scope = SheetProgressScope.maybeOf(context);
    if (scope == null) {
      return builder(context, fallback, child);
    }
    return AnimatedBuilder(
      animation: scope.animation,
      child: child,
      builder: (BuildContext context, Widget? child) {
        return builder(context, scope.animation.value.clamp(0.0, 1.0), child);
      },
    );
  }
}

/// Small helper for content that only appears after the sheet is half open.
class SheetProgressReveal extends StatelessWidget {
  const SheetProgressReveal({
    super.key,
    required this.child,
    this.threshold = 0.5,
  });

  final Widget child;
  final double threshold;

  @override
  Widget build(BuildContext context) {
    return SheetProgressBuilder(
      builder: (BuildContext context, double progress, Widget? child) {
        final double t = ((progress - threshold) / (1 - threshold)).clamp(
          0.0,
          1.0,
        );
        return IgnorePointer(
          ignoring: t <= 0,
          child: Opacity(
            opacity: t,
            child: Transform.translate(
              offset: Offset(0, (1 - t) * 16),
              child: child,
            ),
          ),
        );
      },
      child: child,
    );
  }
}
