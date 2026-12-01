import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show ValueListenable, ValueNotifier;
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import '../settings/app_settings.dart';
import '../theme/app_tokens.dart';

/// The session-stable glass configuration.
///
/// A glass tier is chosen in Settings (default Lite) and never changes because
/// of frame timings. Both tiers share the exact same fill, edge, and top wash,
/// so a tier change is only a blur-cost change, never a colour change.
abstract final class GlassConfig {
  static GlassQuality _quality = GlassQuality.lite;
  static bool _reduceTransparency = false;

  /// A user-visible accessibility override: keeps the same dark fill, drops
  /// the backdrop filter. It is not driven by performance.
  static bool get isLite =>
      _quality == GlassQuality.lite || _reduceTransparency;
  static bool get isFull => !isLite;
  static bool get blurEnabled => isFull;

  static final ValueNotifier<bool> _changed = ValueNotifier<bool>(true);
  static ValueListenable<bool> get changes => _changed;

  /// Called by Settings when the persisted choice changes.
  static void configure({
    GlassQuality quality = GlassQuality.lite,
    bool reduceTransparency = false,
  }) {
    final bool previous = isLite;
    _quality = quality;
    _reduceTransparency = reduceTransparency;
    final bool next = isLite;
    if (previous != next && _changed.value != next) {
      _changed.value = next;
    }
  }
}

/// Watches frame timings for diagnostics only.
///
/// It may silently turn off optional idle/entrance motion and persist a
/// recommendation for the NEXT launch. It never changes glass colours, the
/// blur tier, or any surface in the running session.
abstract final class GlassPerformanceMonitor {
  static bool _started = false;
  static int _slowFrames = 0;
  static bool _recommended = false;
  static final Stopwatch _warmup = Stopwatch();

  static const int _slowFramesToRecommend = 36;
  static const Duration _warmupDuration = Duration(seconds: 3);

  /// Optional idle floats and entrance staggers read this.
  static final ValueNotifier<bool> optionalAnimations = ValueNotifier<bool>(
    true,
  );

  static Future<void> Function()? onRecommend;

  static void start({Future<void> Function()? recommend}) {
    if (_started) return;
    onRecommend = recommend;
    _started = true;
    _warmup.start();
    SchedulerBinding.instance.addTimingsCallback(_onTimings);
  }

  static void _onTimings(List<FrameTiming> timings) {
    if (_recommended) return;
    if (_warmup.elapsed < _warmupDuration) return;
    final double refresh = _refreshRate();
    final double budgetMicros = (1000 / refresh) * 1000;
    for (final FrameTiming timing in timings) {
      final int ui = timing.buildDuration.inMicroseconds;
      final int raster = timing.rasterDuration.inMicroseconds;
      if (ui > budgetMicros || raster > budgetMicros) {
        _slowFrames++;
      } else {
        _slowFrames = 0;
      }
    }
    if (_slowFrames < _slowFramesToRecommend) return;
    _recommended = true;
    optionalAnimations.value = false;
    onRecommend?.call();
  }

  static double _refreshRate() {
    final List<ui.Display> displays = ui.PlatformDispatcher.instance.displays
        .toList(growable: false);
    if (displays.isEmpty) return 60;
    final double rate = displays.first.refreshRate;
    if (rate <= 0) return 60;
    return rate.clamp(50, 144);
  }
}

/// Cached backdrop filters for Full glass. Sigma and saturation never change
/// at runtime. Lite never constructs or uses a filter.
abstract final class GlassFilters {
  static final ui.ImageFilter _saturatedBlur = ui.ImageFilter.compose(
    outer: ui.ColorFilter.matrix(_saturationMatrix(GlassTokens.saturation)),
    inner: ui.ImageFilter.blur(
      sigmaX: GlassTokens.blurSigma,
      sigmaY: GlassTokens.blurSigma,
      tileMode: TileMode.decal,
    ),
  );

  static ui.ImageFilter get saturatedBlur => _saturatedBlur;

  static List<double> _saturationMatrix(double s) {
    const double lumaR = 0.213;
    const double lumaG = 0.715;
    const double lumaB = 0.072;
    return <double>[
      lumaR * (1 - s) + s,
      lumaG * (1 - s),
      lumaB * (1 - s),
      0,
      0,
      lumaR * (1 - s),
      lumaG * (1 - s) + s,
      lumaB * (1 - s),
      0,
      0,
      lumaR * (1 - s),
      lumaG * (1 - s),
      lumaB * (1 - s) + s,
      0,
      0,
      0,
      0,
      0,
      1,
      0,
    ];
  }
}
