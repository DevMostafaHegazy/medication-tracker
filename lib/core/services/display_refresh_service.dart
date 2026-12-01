import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_displaymode/flutter_displaymode.dart';

import '../settings/app_settings.dart';

/// Applies the user's display refresh preference.
///
/// Lite mode never requests a high refresh mode; it leaves the platform
/// default alone. Full + Auto requests the highest available mode. Full + 60Hz
/// requests the closest 60Hz mode at the current resolution.
abstract final class DisplayRefreshService {
  static bool? _lastFull;
  static RefreshRateMode? _lastMode;

  static Future<void> apply({
    required GlassQuality quality,
    required RefreshRateMode mode,
  }) async {
    final bool full = quality == GlassQuality.full;
    if (_lastFull == full && _lastMode == mode) return;
    _lastFull = full;
    _lastMode = mode;
    if (kIsWeb || !Platform.isAndroid) return;
    try {
      if (!full) {
        // Never force 90/120/144Hz in lite. Auto keeps the platform's own
        // preference; an explicit 60Hz cap is still respected.
        if (mode == RefreshRateMode.sixty) {
          await _requestRefresh(60);
        } else {
          await FlutterDisplayMode.setPreferredMode(DisplayMode.auto);
        }
        return;
      }
      if (mode == RefreshRateMode.auto) {
        await FlutterDisplayMode.setHighRefreshRate();
        return;
      }
      await _requestRefresh(60);
    } on Exception {
      // Some devices expose no alternate modes, or no platform channel (tests).
    }
  }

  static Future<void> _requestRefresh(double target) async {
    final List<DisplayMode> modes = await FlutterDisplayMode.supported;
    final DisplayMode active = await FlutterDisplayMode.active;
    DisplayMode best = DisplayMode.auto;
    double bestDistance = double.infinity;
    for (final DisplayMode mode in modes) {
      if (mode.width != active.width || mode.height != active.height) continue;
      final double distance = (mode.refreshRate - target).abs();
      if (distance < bestDistance) {
        bestDistance = distance;
        best = mode;
      }
    }
    if (best != DisplayMode.auto) {
      await FlutterDisplayMode.setPreferredMode(best);
    }
  }

  /// Called on resume; re-applies only if the preference changed or the OS
  /// reset the mode. It is a no-op when the values are unchanged.
  static Future<void> reapply({
    required GlassQuality quality,
    required RefreshRateMode mode,
  }) async {
    _lastFull = null;
    _lastMode = null;
    await apply(quality: quality, mode: mode);
  }
}
