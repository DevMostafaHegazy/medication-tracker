import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// One inset blister well. Cheap gradients only: no blur, no saveLayer.
class BlisterSlotPainter extends CustomPainter {
  const BlisterSlotPainter({this.lift = 0});

  /// A one-shot brightness lift at the slot edge after a capsule lands.
  final double lift;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final Rect rect = Offset.zero & size;
    final double radius = size.width * 0.5;
    final RRect well = RRect.fromRectAndRadius(rect, Radius.circular(radius));
    final Path path = Path()..addRRect(well);

    final Paint fill = Paint()
      ..shader = ui.Gradient.linear(
        rect.topLeft,
        rect.bottomRight,
        <Color>[
          AppPalette.black.withValues(alpha: 0.50),
          AppPalette.black.withValues(alpha: 0.18),
        ],
        <double>[0, 1],
      );
    canvas.drawPath(path, fill);

    // Soft inner shadow at the top-left edge.
    final Path inner = Path()..addRRect(well.deflate(1.1));
    final Paint shadow = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..shader = ui.Gradient.linear(rect.topLeft, rect.center, <Color>[
        AppPalette.black.withValues(alpha: 0.55),
        AppPalette.black.withValues(alpha: 0),
      ]);
    canvas.drawPath(inner, shadow);

    // Faint reflected light on the bottom-right rim.
    final Paint edge = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.9
      ..shader = ui.Gradient.linear(rect.bottomRight, rect.center, <Color>[
        AppPalette.white.withValues(alpha: 0.18 + lift * 0.20),
        AppPalette.white.withValues(alpha: 0),
      ]);
    canvas.drawPath(inner, edge);

    if (lift <= 0.001) return;
    final Paint liftStroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = AppPalette.white.withValues(alpha: lift * 0.18);
    canvas.drawRRect(well.deflate(0.6), liftStroke);
  }

  @override
  bool shouldRepaint(BlisterSlotPainter oldDelegate) =>
      oldDelegate.lift != lift;
}

/// Draws a two-tone capsule. The widget normally uses a cached raster of this
/// painter; the painter remains the renderer for software test surfaces.
class BlisterCapsulePainter extends CustomPainter {
  const BlisterCapsulePainter({required this.accent});

  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final Rect rect = Offset.zero & size;
    final double radius = size.height * 0.5;
    final RRect capsule = RRect.fromRectAndRadius(
      rect,
      Radius.circular(radius),
    );
    canvas.save();
    canvas.clipRRect(capsule);
    final Color red = Color.alphaBlend(
      accent.withValues(alpha: 0.28),
      AppPalette.blisterCapsuleRed,
    );
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width * 0.5, size.height),
      Paint()..color = AppPalette.white,
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.5, 0, size.width * 0.5, size.height),
      Paint()..color = red,
    );
    final Paint seam = Paint()
      ..shader = ui.Gradient.linear(
        Offset(size.width * 0.46, 0),
        Offset(size.width * 0.54, size.height),
        <Color>[
          AppPalette.black.withValues(alpha: 0),
          AppPalette.black.withValues(alpha: 0.12),
          AppPalette.black.withValues(alpha: 0),
        ],
        <double>[0, 0.5, 1],
      );
    canvas.drawRect(rect, seam);
    final Paint gloss = Paint()
      ..shader = ui.Gradient.linear(
        Offset(0, size.height * 0.10),
        Offset(0, size.height * 0.42),
        <Color>[
          AppPalette.white.withValues(alpha: 0.48),
          AppPalette.white.withValues(alpha: 0),
        ],
      );
    canvas.drawRect(rect, gloss);
    canvas.restore();
    canvas.drawRRect(
      capsule.deflate(0.5),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8
        ..color = AppPalette.white.withValues(alpha: 0.35),
    );
  }

  @override
  bool shouldRepaint(BlisterCapsulePainter oldDelegate) =>
      oldDelegate.accent != accent;
}

/// Session cache for capsule rasters. Keyed by logical size, pixel ratio, and
/// resolved accent. At most one raster per medication accent/size combination.
abstract final class BlisterCapsuleCache {
  static const int _maxEntries = 24;
  static final Map<_CapsuleKey, ui.Image> _images = <_CapsuleKey, ui.Image>{};

  static ui.Image? image({
    required double width,
    required double height,
    required double pixelRatio,
    required Color accent,
  }) {
    final double ratio = pixelRatio.clamp(1.0, 4.0);
    final _CapsuleKey key = _CapsuleKey(
      width: width,
      height: height,
      pixelRatio: ratio,
      accent: accent.toARGB32(),
    );
    final ui.Image? cached = _images[key];
    if (cached != null) return cached;
    final ui.Image? raster = _raster(
      width: width,
      height: height,
      pixelRatio: ratio,
      accent: accent,
    );
    if (raster != null) {
      if (_images.length >= _maxEntries) {
        _images.remove(_images.keys.first);
      }
      _images[key] = raster;
    }
    return raster;
  }

  static ui.Image? _raster({
    required double width,
    required double height,
    required double pixelRatio,
    required Color accent,
  }) {
    ui.Picture? picture;
    try {
      final ui.PictureRecorder recorder = ui.PictureRecorder();
      final Canvas canvas = Canvas(recorder);
      canvas.scale(pixelRatio);
      BlisterCapsulePainter(accent: accent).paint(canvas, Size(width, height));
      picture = recorder.endRecording();
      return picture.toImageSync(
        (width * pixelRatio).ceil(),
        (height * pixelRatio).ceil(),
      );
    } on Object {
      return null;
    } finally {
      picture?.dispose();
    }
  }
}

@immutable
class _CapsuleKey {
  const _CapsuleKey({
    required this.width,
    required this.height,
    required this.pixelRatio,
    required this.accent,
  });

  final double width;
  final double height;
  final double pixelRatio;
  final int accent;

  @override
  bool operator ==(Object other) {
    return other is _CapsuleKey &&
        other.width == width &&
        other.height == height &&
        other.pixelRatio == pixelRatio &&
        other.accent == accent;
  }

  @override
  int get hashCode => Object.hash(width, height, pixelRatio, accent);
}
