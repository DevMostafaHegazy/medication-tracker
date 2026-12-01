// Generates the launcher icon, adaptive foreground, monochrome icon, splash
// artwork, and Android notification glyph. Run with:
//
//   dart run tool/generate_icons.dart
//
// Dev-only: the runtime app has no image-generation dependency.
import 'dart:io';
import 'dart:math' as math;

import 'package:image/image.dart' as img;

const int _outSize = 1024;
const int _superSample = 2;
const int _backgroundRed = 0xB5121B;
const int _ink = 0x0B0B0D;
const int _softWhite = 0xF4F4F6;

void main() {
  final Directory iconDir = Directory('assets/icon')
    ..createSync(recursive: true);

  final img.Image full = _renderIcon(background: true, monochrome: false);
  _write('assets/icon/icon_1024.png', full);
  // The in-app About card uses the same artwork.
  _write('assets/images/app_icon_1024.png', full);

  final img.Image foreground = _renderIcon(
    background: false,
    monochrome: false,
  );
  _write('assets/icon/icon_foreground.png', foreground);
  _write(
    'assets/icon/icon_monochrome.png',
    _renderIcon(background: false, monochrome: true),
  );
  _writeLegacyAndroid(full, foreground);

  const Map<String, int> densities = <String, int>{
    'mdpi': 24,
    'hdpi': 36,
    'xhdpi': 48,
    'xxhdpi': 72,
    'xxxhdpi': 96,
  };
  densities.forEach((String density, int size) {
    final Directory dir = Directory(
      'android/app/src/main/res/drawable-$density',
    )..createSync(recursive: true);
    final img.Image glyph = _notificationIcon(size);
    _write('${dir.path}/ic_stat_pill.png', glyph);
  });

  stdout.writeln('Generated icons in ${iconDir.absolute.path}');
}

void _writeLegacyAndroid(img.Image full, img.Image foreground) {
  const Map<String, int> launcherSizes = <String, int>{
    'mdpi': 48,
    'hdpi': 72,
    'xhdpi': 96,
    'xxhdpi': 144,
    'xxxhdpi': 192,
  };
  const Map<String, int> foregroundSizes = <String, int>{
    'mdpi': 108,
    'hdpi': 162,
    'xhdpi': 216,
    'xxhdpi': 324,
    'xxxhdpi': 432,
  };
  launcherSizes.forEach((String density, int size) {
    final img.Image round = img.copyResize(
      full,
      width: size,
      height: size,
      interpolation: img.Interpolation.linear,
    );
    final double center = size / 2;
    final double radius = size / 2 - 1;
    for (int y = 0; y < size; y++) {
      for (int x = 0; x < size; x++) {
        final double dx = x + 0.5 - center;
        final double dy = y + 0.5 - center;
        final double distance = math.sqrt(dx * dx + dy * dy);
        final double coverage = (radius + 0.5 - distance).clamp(0.0, 1.0);
        final img.Pixel pixel = round.getPixel(x, y);
        pixel.a = (pixel.a * coverage).round();
      }
    }
    _write(
      'android/app/src/main/res/mipmap-$density/ic_launcher_round.png',
      round,
    );
  });
  foregroundSizes.forEach((String density, int size) {
    _write(
      'android/app/src/main/res/mipmap-$density/ic_launcher_foreground.png',
      img.copyResize(
        foreground,
        width: size,
        height: size,
        interpolation: img.Interpolation.linear,
      ),
    );
  });
}

void _write(String path, img.Image image) {
  final File file = File(path)..parent.createSync(recursive: true);
  file.writeAsBytesSync(img.encodePng(image));
  stdout.writeln('  $path');
}

img.Image _renderIcon({required bool background, required bool monochrome}) {
  const int renderSize = _outSize * _superSample;
  final double scale = renderSize / _outSize;
  final img.Image out = img.Image(
    width: renderSize,
    height: renderSize,
    numChannels: 4,
  );
  for (int y = 0; y < renderSize; y++) {
    for (int x = 0; x < renderSize; x++) {
      final double px = (x + 0.5) / scale;
      final double py = (y + 0.5) / scale;
      final _Rgba pixel = _sample(px, py, background, monochrome);
      out.setPixelRgba(x, y, pixel.r, pixel.g, pixel.b, pixel.a);
    }
  }
  return img.copyResize(
    out,
    width: _outSize,
    height: _outSize,
    interpolation: img.Interpolation.linear,
  );
}

_Rgba _sample(double px, double py, bool background, bool monochrome) {
  // Capsule: 610 x 300 logical px, rotated 40 degrees clockwise.
  const double centerX = 512;
  const double centerY = 500;
  const double theta = 40 * math.pi / 180;
  final double cosT = math.cos(theta);
  final double sinT = math.sin(theta);
  const double halfLength = 155;
  const double radius = 150;

  final double dx = px - centerX;
  final double dy = py - centerY;
  final double lx = dx * cosT + dy * sinT;
  final double ly = -dx * sinT + dy * cosT;
  final double bodyDistance = _capsuleDistance(lx, ly, halfLength, radius);

  if (monochrome) {
    if (bodyDistance > 0) return const _Rgba(0, 0, 0, 0);
    if (_cutout(lx, ly)) return const _Rgba(0, 0, 0, 0);
    return const _Rgba(255, 255, 255, 255);
  }

  _Rgba pixel = background
      ? const _Rgba(
          (_backgroundRed >> 16) & 0xFF,
          (_backgroundRed >> 8) & 0xFF,
          _backgroundRed & 0xFF,
          255,
        )
      : const _Rgba(0, 0, 0, 0);

  // Soft shadow under the capsule.
  final double shadowDx = px - centerX;
  final double shadowDy = py - (centerY + 26);
  final double shadowLx = shadowDx * cosT + shadowDy * sinT;
  final double shadowLy = -shadowDx * sinT + shadowDy * cosT;
  final double shadowDistance = _capsuleDistance(
    shadowLx,
    shadowLy,
    halfLength + 5,
    radius + 4,
  );
  if (shadowDistance < 55) {
    final double t = (1 - shadowDistance / 55).clamp(0.0, 1.0);
    final double alpha = 0.34 * math.pow(t, 1.7).toDouble();
    pixel = _blend(pixel, const _Rgba(0, 0, 0, 255), alpha);
  }

  if (bodyDistance > 0) return pixel;

  final bool darkHalf = lx < 0;
  int r = darkHalf ? (_ink >> 16) & 0xFF : (_softWhite >> 16) & 0xFF;
  int g = darkHalf ? (_ink >> 8) & 0xFF : (_softWhite >> 8) & 0xFF;
  int b = darkHalf ? _ink & 0xFF : _softWhite & 0xFF;

  if (!darkHalf) {
    final _FaceColor? face = _faceAt(lx, ly);
    if (face != null) {
      r = face.r;
      g = face.g;
      b = face.b;
    }
  }

  // Top-left lighting and a narrow specular strip.
  final double topLight = (-ly / radius).clamp(-1.0, 1.0);
  if (topLight > 0) {
    final double amount = topLight * 0.07;
    r = _mix(r, 255, amount);
    g = _mix(g, 255, amount);
    b = _mix(b, 255, amount);
  } else {
    final double amount = -topLight * 0.12;
    r = _mix(r, 0, amount);
    g = _mix(g, 0, amount);
    b = _mix(b, 0, amount);
  }
  final double stripCenter = -radius * 0.70;
  final double strip = 1 - (ly - stripCenter).abs() / (radius * 0.065);
  if (strip > 0 && lx.abs() < halfLength + radius * 0.72) {
    final double amount = strip.clamp(0.0, 1.0) * 0.18;
    r = _mix(r, 255, amount);
    g = _mix(g, 255, amount);
    b = _mix(b, 255, amount);
  }

  return _Rgba(r, g, b, 255);
}

double _capsuleDistance(
  double lx,
  double ly,
  double halfLength,
  double radius,
) {
  final double qx = lx.abs() - halfLength;
  final double qy = ly;
  final double dx = math.max(qx, 0.0);
  return math.sqrt(dx * dx + qy * qy) - radius;
}

bool _cutout(double lx, double ly) {
  // Eyes and smile are transparent in the monochrome silhouette.
  if (_ellipse(lx, ly, 136, -9, 10, 14)) return true;
  if (_ellipse(lx, ly, 164, -9, 10, 14)) return true;
  final double dx = lx - 150;
  final double dy = ly - 2;
  final double distance = math.sqrt(dx * dx + dy * dy);
  final double angle = math.atan2(dy, dx);
  return distance > 21 && distance < 28 && angle > 0.55 && angle < 2.59;
}

_FaceColor? _faceAt(double lx, double ly) {
  if (_ellipse(lx, ly, 136, -9, 10, 14)) {
    return _glint(lx, ly, 136, -9)
        ? const _FaceColor(244, 244, 246)
        : const _FaceColor(11, 11, 13);
  }
  if (_ellipse(lx, ly, 164, -9, 10, 14)) {
    return _glint(lx, ly, 164, -9)
        ? const _FaceColor(244, 244, 246)
        : const _FaceColor(11, 11, 13);
  }
  final double dx = lx - 150;
  final double dy = ly - 2;
  final double distance = math.sqrt(dx * dx + dy * dy);
  final double angle = math.atan2(dy, dx);
  if (distance > 21 && distance < 28 && angle > 0.55 && angle < 2.59) {
    return const _FaceColor(11, 11, 13);
  }
  return null;
}

bool _glint(double lx, double ly, double eyeX, double eyeY) {
  return _ellipse(lx, ly, eyeX - 3.4, eyeY - 4.4, 3.0, 3.6);
}

bool _ellipse(double x, double y, double cx, double cy, double rx, double ry) {
  final double dx = (x - cx) / rx;
  final double dy = (y - cy) / ry;
  return dx * dx + dy * dy <= 1;
}

img.Image _notificationIcon(int size) {
  const int factor = 4;
  final int render = size * factor;
  final img.Image out = img.Image(
    width: render,
    height: render,
    numChannels: 4,
  );
  for (int y = 0; y < render; y++) {
    for (int x = 0; x < render; x++) {
      final double px = (x + 0.5) / factor;
      final double py = (y + 0.5) / factor;
      final double cx = size / 2;
      final double cy = size / 2;
      final double halfLength = size * 0.22;
      final double radius = size * 0.17;
      final double body = _capsuleDistance(
        px - cx,
        py - cy,
        halfLength,
        radius,
      );
      bool white = body <= 0;
      if (white) {
        final double ex = size * 0.17;
        if (_ellipse(
          px,
          py,
          cx - ex,
          cy - size * 0.025,
          size * 0.045,
          size * 0.06,
        )) {
          white = false;
        }
        if (_ellipse(
          px,
          py,
          cx + ex,
          cy - size * 0.025,
          size * 0.045,
          size * 0.06,
        )) {
          white = false;
        }
        final double dx = px - cx;
        final double dy = py - (cy + size * 0.045);
        final double distance = math.sqrt(dx * dx + dy * dy);
        final double angle = math.atan2(dy, dx);
        if (distance > size * 0.075 &&
            distance < size * 0.105 &&
            angle > 0.65 &&
            angle < 2.49) {
          white = false;
        }
      }
      out.setPixelRgba(
        x,
        y,
        white ? 255 : 0,
        white ? 255 : 0,
        white ? 255 : 0,
        white ? 255 : 0,
      );
    }
  }
  return img.copyResize(
    out,
    width: size,
    height: size,
    interpolation: img.Interpolation.linear,
  );
}

_Rgba _blend(_Rgba base, _Rgba top, double alpha) {
  return _Rgba(
    _mix(base.r, top.r, alpha),
    _mix(base.g, top.g, alpha),
    _mix(base.b, top.b, alpha),
    (base.a + (top.a - base.a) * alpha).round().clamp(0, 255),
  );
}

int _mix(int a, int b, double t) => (a + (b - a) * t).round().clamp(0, 255);

class _Rgba {
  const _Rgba(this.r, this.g, this.b, this.a);
  final int r;
  final int g;
  final int b;
  final int a;
}

class _FaceColor {
  const _FaceColor(this.r, this.g, this.b);
  final int r;
  final int g;
  final int b;
}
