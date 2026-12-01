import 'dart:ui' show Color;

/// One unhandled dose shown as a colored dash on the clock rim.
class ClockDose {
  const ClockDose({
    required this.identityKey,
    required this.scheduledAt,
    required this.color,
  });

  final String identityKey;
  final DateTime scheduledAt;
  final Color color;

  @override
  bool operator ==(Object other) {
    return other is ClockDose &&
        other.identityKey == identityKey &&
        other.scheduledAt == scheduledAt &&
        other.color == color;
  }

  @override
  int get hashCode => Object.hash(identityKey, scheduledAt, color);
}

/// Mutable frame shared by the clock ticker and painter.
///
/// The painter listens to a repaint notifier, so a new frame is painted
/// without rebuilding the widget tree.
class ClockFrame {
  DateTime now = DateTime.now();
  Duration elapsed = Duration.zero;
  double entrance = 1;
}
