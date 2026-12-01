import 'dart:async';

import 'package:flutter/widgets.dart';

import '../../../../core/theme/motion.dart';
import 'day_arc_math.dart';

@immutable
class DayArcChipState {
  const DayArcChipState({required this.dose, required this.point});

  final DayArcDose dose;
  final Offset point;
}

/// Owns the chip's 2.5-second lifetime. A new tap replaces the previous chip;
/// route pushes and disposal cancel it.
class DayArcChipController {
  final ValueNotifier<DayArcChipState?> value = ValueNotifier<DayArcChipState?>(
    null,
  );
  Timer? _timer;

  void show(DayArcDose dose, Offset point) {
    _timer?.cancel();
    value.value = DayArcChipState(dose: dose, point: point);
    _timer = Timer(Motion.dayArcChipHold, () {
      value.value = null;
    });
  }

  void dismiss() {
    _timer?.cancel();
    value.value = null;
  }

  void dispose() {
    _timer?.cancel();
    value.dispose();
  }
}
