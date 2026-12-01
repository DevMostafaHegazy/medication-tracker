import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import 'pill_3d_painter.dart';

/// A capsule drawn once into a cached raster, then animated with Transform
/// only. No gradient, shadow, or mask filter is repainted per frame.
class Pill3D extends StatelessWidget {
  const Pill3D({
    super.key,
    this.width = 62,
    this.topColor = const Color(0xFF131318),
    this.bottomColor = const Color(0xFFF4F2EC),
    this.accent,
    this.rotation = 0.4538, // 26 degrees
    this.showShadow = true,
    this.face = false,
    this.blink = false,
  });

  final double width;
  final Color topColor;
  final Color bottomColor;
  final Color? accent;
  final double rotation;
  final bool showShadow;
  final bool face;
  final bool blink;

  double get height => width * 2.5;

  double get _padding => showShadow ? width * 0.72 : 0;

  @override
  Widget build(BuildContext context) {
    final double dpr = MediaQuery.devicePixelRatioOf(context);
    final double pad = _padding;
    final ui.Image? image = PillRasterCache.image(
      width: width,
      height: height,
      pixelRatio: dpr,
      topColor: topColor,
      bottomColor: bottomColor,
      accent: accent,
      showShadow: showShadow,
      face: face,
      blink: blink,
    );
    final Widget raster = image == null
        ? CustomPaint(
            size: Size(width + pad * 2, height + pad * 2),
            painter: Pill3DPainter(
              width: width,
              height: height,
              topColor: topColor,
              bottomColor: bottomColor,
              accent: accent,
              showShadow: showShadow,
              padding: pad,
              face: face,
              blink: blink,
            ),
          )
        : RawImage(
            image: image,
            width: width + pad * 2,
            height: height + pad * 2,
            filterQuality: FilterQuality.low,
          );
    // The shadow is baked into transparent padding, so the layout footprint
    // stays width x height while the soft shadow can breathe outside it.
    final Widget boxed = SizedBox(
      width: width,
      height: height,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Positioned(
            left: -pad,
            top: -pad,
            width: width + pad * 2,
            height: height + pad * 2,
            child: raster,
          ),
        ],
      ),
    );
    return RepaintBoundary(
      child: Transform.rotate(angle: rotation, child: boxed),
    );
  }
}

/// Rasterised capsules keyed by size, pixel ratio, and colours. Images live
/// for the app session; one 52 pt pill is only a few hundred kilobytes.
abstract final class PillRasterCache {
  static const int _maxEntries = 12;
  static final Map<_PillKey, ui.Image> _images = <_PillKey, ui.Image>{};

  static ui.Image? image({
    required double width,
    required double height,
    required double pixelRatio,
    required Color topColor,
    required Color bottomColor,
    required Color? accent,
    required bool showShadow,
    required bool face,
    required bool blink,
  }) {
    final double ratio = pixelRatio.clamp(1.0, 4.0);
    final _PillKey key = _PillKey(
      width: width,
      height: height,
      pixelRatio: ratio,
      top: topColor.toARGB32(),
      bottom: bottomColor.toARGB32(),
      accent: accent?.toARGB32(),
      shadow: showShadow,
      face: face,
      blink: blink,
    );
    final ui.Image? cached = _images[key];
    if (cached != null) return cached;
    final ui.Image? raster = _raster(
      width: width,
      height: height,
      pixelRatio: ratio,
      topColor: topColor,
      bottomColor: bottomColor,
      accent: accent,
      showShadow: showShadow,
      face: face,
      blink: blink,
    );
    if (raster != null) {
      if (_images.length >= _maxEntries) {
        final _PillKey oldest = _images.keys.first;
        // Do not dispose immediately: a RawImage in the current tree may still
        // reference it. The bounded map keeps memory small.
        _images.remove(oldest);
      }
      _images[key] = raster;
    }
    return raster;
  }

  /// Builds the raster offscreen once so the first hero entrance has no
  /// gradient or mask-filter hitch.
  static void warmUp({
    double width = 52,
    double pixelRatio = 3,
    Color topColor = const Color(0xFF131318),
    Color bottomColor = const Color(0xFFF4F2EC),
  }) {
    image(
      width: width,
      height: width * 2.5,
      pixelRatio: pixelRatio,
      topColor: topColor,
      bottomColor: bottomColor,
      accent: null,
      showShadow: true,
      face: false,
      blink: false,
    );
  }

  static ui.Image? _raster({
    required double width,
    required double height,
    required double pixelRatio,
    required Color topColor,
    required Color bottomColor,
    required Color? accent,
    required bool showShadow,
    required bool face,
    required bool blink,
  }) {
    ui.Picture? picture;
    try {
      final double pad = showShadow ? width * 0.72 : 0;
      final double canvasWidth = width + pad * 2;
      final double canvasHeight = height + pad * 2;
      final ui.PictureRecorder recorder = ui.PictureRecorder();
      final Canvas canvas = Canvas(recorder);
      canvas.scale(pixelRatio);
      Pill3DPainter(
        width: width,
        height: height,
        topColor: topColor,
        bottomColor: bottomColor,
        accent: accent,
        showShadow: showShadow,
        padding: pad,
        face: face,
        blink: blink,
      ).paint(canvas, Size(canvasWidth, canvasHeight));
      picture = recorder.endRecording();
      return picture.toImageSync(
        (canvasWidth * pixelRatio).ceil(),
        (canvasHeight * pixelRatio).ceil(),
      );
    } on Object {
      // A software/test renderer may not support toImageSync. The widget falls
      // back to the same painter, so visuals stay identical.
      return null;
    } finally {
      picture?.dispose();
    }
  }
}

@immutable
class _PillKey {
  const _PillKey({
    required this.width,
    required this.height,
    required this.pixelRatio,
    required this.top,
    required this.bottom,
    required this.accent,
    required this.shadow,
    required this.face,
    required this.blink,
  });

  final double width;
  final double height;
  final double pixelRatio;
  final int top;
  final int bottom;
  final int? accent;
  final bool shadow;
  final bool face;
  final bool blink;

  @override
  bool operator ==(Object other) {
    return other is _PillKey &&
        other.width == width &&
        other.height == height &&
        other.pixelRatio == pixelRatio &&
        other.top == top &&
        other.bottom == bottom &&
        other.accent == accent &&
        other.shadow == shadow &&
        other.face == face &&
        other.blink == blink;
  }

  @override
  int get hashCode => Object.hash(
    width,
    height,
    pixelRatio,
    top,
    bottom,
    accent,
    shadow,
    face,
    blink,
  );
}
