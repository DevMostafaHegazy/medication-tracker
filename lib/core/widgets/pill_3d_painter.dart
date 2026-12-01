import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Paints the two-tone capsule once. [Pill3D] rasterises this into a cached
/// ui.Image, so animating the pill only moves an image.
class Pill3DPainter extends CustomPainter {
  Pill3DPainter({
    required this.width,
    required this.height,
    required this.topColor,
    required this.bottomColor,
    required this.accent,
    required this.showShadow,
    this.padding = 0,
    this.face = false,
    this.blink = false,
  }) : _palette = _PillPalette.of(topColor, bottomColor, accent);

  final double width;
  final double height;
  final Color topColor;
  final Color bottomColor;
  final Color? accent;
  final bool showShadow;
  final double padding;
  final bool face;
  final bool blink;
  final _PillPalette _palette;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.translate(padding, padding);
    final double w = width;
    final double h = height;
    final Rect body = Rect.fromLTWH(w * 0.08, 0, w * 0.84, h);
    final RRect capsule = RRect.fromRectAndRadius(
      body,
      Radius.circular(w * 0.42),
    );

    if (showShadow) {
      canvas.save();
      canvas.translate(0, h * 0.035);
      // Soft capsule-shaped ambient shadow. The raster has enough transparent
      // padding all round, so this never gets cropped into a rectangle.
      canvas.drawRRect(
        capsule.inflate(w * 0.02),
        Paint()
          ..color = const Color(0x57000000)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 0.18),
      );
      canvas.restore();
    }

    canvas.save();
    canvas.clipRRect(capsule);

    final Rect topHalf = Rect.fromLTWH(
      body.left,
      body.top,
      body.width,
      h * 0.53,
    );
    final Rect bottomHalf = Rect.fromLTWH(
      body.left,
      body.top + h * 0.47,
      body.width,
      h * 0.58,
    );
    canvas.drawRect(
      topHalf,
      Paint()
        ..shader = _palette.topGradient.createShader(
          Rect.fromLTWH(body.left, body.top, body.width, h * 0.55),
        ),
    );
    canvas.drawRect(
      bottomHalf,
      Paint()
        ..shader = _palette.bottomGradient.createShader(
          Rect.fromLTWH(body.left, body.top + h * 0.45, body.width, h * 0.6),
        ),
    );

    final Rect specular = Rect.fromLTWH(
      body.left + w * 0.08,
      h * 0.105,
      w * 0.13,
      h * 0.66,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(specular, Radius.circular(w)),
      Paint()..shader = _palette.specularGradient.createShader(specular),
    );

    canvas.drawRect(
      body,
      Paint()
        ..shader = _palette.shadingGradient.createShader(
          Rect.fromLTWH(body.left, 0, body.width, h),
        ),
    );

    final double seamY = h * 0.505;
    canvas.drawLine(
      Offset(body.left + w * 0.02, seamY),
      Offset(body.right - w * 0.02, seamY + h * 0.004),
      Paint()
        ..strokeWidth = math.max(0.7, w * 0.012)
        ..color = _palette.seam,
    );

    if (face) _paintFace(canvas, body, w, h);

    canvas.restore();

    canvas.drawRRect(
      capsule.deflate(0.5),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(0.8, w * 0.015)
        ..shader = _palette.rimGradient.createShader(body),
    );
    canvas.restore();
  }

  void _paintFace(Canvas canvas, Rect body, double w, double h) {
    final double eyeY = h * 0.605;
    final double eyeGap = body.width * 0.15;
    final Paint ink = Paint()
      ..color = const Color(0xD91A1A1F)
      ..isAntiAlias = true;
    final Offset leftEye = Offset(body.center.dx - eyeGap, eyeY);
    final Offset rightEye = Offset(body.center.dx + eyeGap, eyeY);
    if (blink) {
      final Paint lid = Paint()
        ..color = ink.color
        ..strokeWidth = math.max(1.3, w * 0.028)
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(
        leftEye.translate(-w * 0.032, 0),
        leftEye.translate(w * 0.032, 0),
        lid,
      );
      canvas.drawLine(
        rightEye.translate(-w * 0.032, 0),
        rightEye.translate(w * 0.032, 0),
        lid,
      );
    } else {
      canvas.drawCircle(leftEye, w * 0.026, ink);
      canvas.drawCircle(rightEye, w * 0.026, ink);
      canvas.drawCircle(
        leftEye.translate(w * 0.008, -w * 0.008),
        w * 0.007,
        Paint()..color = const Color(0xAAFFFFFF),
      );
    }
    final Rect smile = Rect.fromCenter(
      center: Offset(body.center.dx, h * 0.665),
      width: body.width * 0.24,
      height: h * 0.05,
    );
    canvas.drawArc(
      smile,
      0.12 * math.pi,
      0.76 * math.pi,
      false,
      Paint()
        ..color = ink.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(1.2, w * 0.026)
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(Pill3DPainter oldDelegate) {
    return oldDelegate.width != width ||
        oldDelegate.height != height ||
        oldDelegate.topColor != topColor ||
        oldDelegate.bottomColor != bottomColor ||
        oldDelegate.accent != accent ||
        oldDelegate.showShadow != showShadow ||
        oldDelegate.padding != padding ||
        oldDelegate.face != face ||
        oldDelegate.blink != blink;
  }
}

class _PillPalette {
  _PillPalette({
    required this.topGradient,
    required this.bottomGradient,
    required this.specularGradient,
    required this.shadingGradient,
    required this.rimGradient,
    required this.seam,
  });

  final LinearGradient topGradient;
  final LinearGradient bottomGradient;
  final LinearGradient specularGradient;
  final LinearGradient shadingGradient;
  final LinearGradient rimGradient;
  final Color seam;

  static final Map<int, _PillPalette> _cache = <int, _PillPalette>{};

  static _PillPalette of(Color top, Color bottom, Color? accent) {
    final int key = Object.hash(
      top.toARGB32(),
      bottom.toARGB32(),
      accent?.toARGB32(),
    );
    return _cache.putIfAbsent(key, () {
      final Color topTint = accent == null
          ? top
          : Color.alphaBlend(accent.withValues(alpha: 0.20), top);
      final Color bottomTint = accent == null
          ? bottom
          : Color.alphaBlend(accent.withValues(alpha: 0.12), bottom);
      return _PillPalette(
        topGradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color.alphaBlend(Colors.white.withValues(alpha: 0.10), topTint),
            topTint,
            Color.alphaBlend(Colors.black.withValues(alpha: 0.22), topTint),
          ],
          stops: const <double>[0, 0.55, 1],
        ),
        bottomGradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color.alphaBlend(Colors.white.withValues(alpha: 0.35), bottomTint),
            bottomTint,
            Color.alphaBlend(Colors.black.withValues(alpha: 0.12), bottomTint),
          ],
          stops: const <double>[0, 0.58, 1],
        ),
        specularGradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[
            Colors.white.withValues(alpha: 0.64),
            Colors.white.withValues(alpha: 0.18),
            Colors.white.withValues(alpha: 0),
          ],
          stops: const <double>[0, 0.62, 1],
        ),
        shadingGradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color(0x24FFFFFF),
            Color(0x00FFFFFF),
            Color(0x33FFFFFF),
            Color(0x52000000),
          ],
          stops: <double>[0, 0.32, 0.65, 1],
        ),
        rimGradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Colors.white.withValues(alpha: 0.55),
            Colors.white.withValues(alpha: 0.08),
            Colors.black.withValues(alpha: 0.30),
          ],
          stops: const <double>[0, 0.55, 1],
        ),
        seam: Colors.black.withValues(alpha: 0.20),
      );
    });
  }
}
