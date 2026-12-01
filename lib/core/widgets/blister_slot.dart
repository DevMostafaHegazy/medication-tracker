import 'package:flutter/widgets.dart';

/// Visual state of one well in a blister strip.
enum BlisterSlotState { empty, filled, paused }

/// Data-agnostic slot model. The strip never imports medications or providers.
@immutable
class BlisterSlot {
  const BlisterSlot.empty()
    : id = null,
      name = null,
      accent = null,
      state = BlisterSlotState.empty;

  const BlisterSlot.filled({
    required this.id,
    required this.name,
    required this.accent,
    this.state = BlisterSlotState.filled,
  });

  final String? id;
  final String? name;
  final Color? accent;
  final BlisterSlotState state;

  bool get isFilled => state != BlisterSlotState.empty;

  bool get isPaused => state == BlisterSlotState.paused;

  /// Stable key source for animations and semantics.
  String get animationKey => id ?? 'empty';
}

/// The seven visible wells plus a hidden overflow count.
@immutable
class BlisterStripData {
  const BlisterStripData({required this.slots, this.overflow = 0});

  static const BlisterStripData empty = BlisterStripData(
    slots: <BlisterSlot>[
      BlisterSlot.empty(),
      BlisterSlot.empty(),
      BlisterSlot.empty(),
      BlisterSlot.empty(),
      BlisterSlot.empty(),
      BlisterSlot.empty(),
      BlisterSlot.empty(),
    ],
  );

  final List<BlisterSlot> slots;
  final int overflow;

  int get filledCount =>
      slots.where((BlisterSlot slot) => slot.isFilled).length;
}
