import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../theme/app_colors.dart';
import '../theme/motion.dart';
import 'blister_pack_painter.dart';
import 'blister_slot.dart';
import 'press_scale.dart';

/// One well plus its optional capsule. The well paints the inset shading; the
/// capsule is a cached raster so the drop uses Transforms only.
class BlisterSlotView extends StatelessWidget {
  const BlisterSlotView({
    super.key,
    required this.slot,
    required this.width,
    required this.height,
    required this.reveal,
    required this.onTap,
    this.drop,
    this.land,
    this.dropping = false,
    this.landing = false,
  });

  final BlisterSlot slot;
  final double width;
  final double height;
  final Animation<double> reveal;
  final VoidCallback onTap;
  final Animation<double>? drop;
  final Animation<double>? land;
  final bool dropping;
  final bool landing;

  @override
  Widget build(BuildContext context) {
    final String label = slot.isFilled
        ? (slot.name ?? '')
        : context.l10n.blisterEmptySlotSemantics;
    Widget content = _content(context);
    if (dropping && drop != null && land != null) {
      content = AnimatedBuilder(
        key: ValueKey<String>('blister-filling-${slot.animationKey}'),
        animation: Listenable.merge(<Listenable>[drop!, land!]),
        builder: (BuildContext context, Widget? child) {
          final double t = drop!.value.clamp(0.0, 1.3);
          final double landT = land!.value.clamp(0.0, 1.0);
          final double squash = landing
              ? 1 - Motion.blisterLandSquash * (1 - landT)
              : 1.0;
          return Transform.translate(
            offset: Offset(0, (1 - t) * Motion.blisterDropDistance),
            child: Transform.rotate(
              angle: (1 - t) * Motion.blisterDropRotation * math.pi / 180,
              child: Transform.scale(
                scale:
                    Motion.blisterDropScale + (1 - Motion.blisterDropScale) * t,
                child: Transform.scale(
                  scaleY: squash,
                  child: Opacity(opacity: t.clamp(0.0, 1.0), child: child),
                ),
              ),
            ),
          );
        },
        child: content,
      );
    }
    Widget well = CustomPaint(
      painter: BlisterSlotPainter(lift: 0),
      child: Center(child: content),
    );
    if (landing && land != null) {
      well = AnimatedBuilder(
        animation: land!,
        builder: (BuildContext context, Widget? child) {
          return CustomPaint(
            painter: BlisterSlotPainter(
              lift: (1 - land!.value).clamp(0.0, 1.0),
            ),
            child: child,
          );
        },
        child: Center(child: content),
      );
    }
    return PressScale(
      scale: 0.94,
      onTap: onTap,
      child: Semantics(
        button: true,
        label: label,
        child: SizedBox(
          width: width,
          height: height,
          child: FadeTransition(
            opacity: reveal,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.94, end: 1).animate(reveal),
              child: well,
            ),
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context) {
    if (!slot.isFilled) {
      return const SizedBox.expand(key: ValueKey<String>('empty'));
    }
    final double capsuleWidth = width * 0.74;
    final double capsuleHeight = width * 0.34;
    final double pad = capsuleHeight * 0.55;
    final Widget capsule = _Capsule(
      width: capsuleWidth,
      height: capsuleHeight,
      pad: pad,
      accent: slot.accent ?? AppPalette.blisterCapsuleRed,
    );
    return AnimatedSwitcher(
      duration: Motion.respect(context, Motion.medium),
      switchInCurve: Motion.easeOut,
      switchOutCurve: Motion.easeIn,
      transitionBuilder: (Widget child, Animation<double> animation) {
        final Animation<double> curve = CurvedAnimation(
          parent: animation,
          curve: Motion.sheetCurve,
        );
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.86, end: 1).animate(curve),
            child: child,
          ),
        );
      },
      child: KeyedSubtree(
        key: ValueKey<String>(slot.animationKey),
        child: AnimatedOpacity(
          opacity: slot.isPaused ? 0.4 : 1,
          duration: Motion.respect(context, Motion.medium),
          curve: Motion.easeOut,
          child: Transform.rotate(angle: _tiltFor(slot.id), child: capsule),
        ),
      ),
    );
  }

  /// Deterministic FNV-1a hash keeps each capsule's tilt stable for the id.
  static double _tiltFor(String? id) {
    if (id == null || id.isEmpty) return 0;
    int hash = 2166136261;
    for (final int unit in id.codeUnits) {
      hash ^= unit;
      hash = (hash * 16777619) & 0x7fffffff;
    }
    return ((hash % 37) - 18) * math.pi / 180;
  }
}

class _Capsule extends StatelessWidget {
  const _Capsule({
    required this.width,
    required this.height,
    required this.pad,
    required this.accent,
  });

  final double width;
  final double height;
  final double pad;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final double dpr = MediaQuery.devicePixelRatioOf(context);
    final ui.Image? image = BlisterCapsuleCache.image(
      width: width,
      height: height,
      pixelRatio: dpr,
      accent: accent,
    );
    final Widget raster = image == null
        ? CustomPaint(
            size: Size(width, height),
            painter: BlisterCapsulePainter(accent: accent),
          )
        : RawImage(
            image: image,
            width: width,
            height: height,
            filterQuality: FilterQuality.low,
          );
    return SizedBox(
      width: width + pad * 2,
      height: height + pad * 2,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[Positioned(left: pad, top: pad, child: raster)],
      ),
    );
  }
}
