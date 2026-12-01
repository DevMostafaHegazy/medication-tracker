import 'dart:async';

import 'package:flutter/services.dart';

/// Central haptic feedback so intensity stays consistent everywhere.
abstract final class Haptics {
  static void tap() {
    unawaited(HapticFeedback.lightImpact());
  }

  static void select() {
    unawaited(HapticFeedback.selectionClick());
  }

  static void success() {
    unawaited(HapticFeedback.mediumImpact());
  }

  static void warning() {
    unawaited(HapticFeedback.heavyImpact());
  }
}
