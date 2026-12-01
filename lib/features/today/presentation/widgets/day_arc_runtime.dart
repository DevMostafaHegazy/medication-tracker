import 'dart:async';

import '../../../../core/theme/motion.dart';
import 'day_arc_math.dart';

/// One aligned minute timer for the orb. No frame work happens at rest.
class DayArcClock {
  DayArcClock({required this.onTick, this.enabled = true});

  final void Function() onTick;
  final bool enabled;
  Timer? _timer;

  void start() {
    if (!enabled) return;
    _align();
  }

  void resume() {
    if (!enabled) return;
    onTick();
    _align();
  }

  void dispose() => _timer?.cancel();

  void _align() {
    _timer?.cancel();
    final DateTime now = DateTime.now();
    final DateTime next = DateTime(
      now.year,
      now.month,
      now.day,
      now.hour,
      now.minute,
    ).add(Motion.clockMinute);
    _timer = Timer(next.difference(now), () {
      onTick();
      _timer = Timer.periodic(Motion.clockMinute, (_) => onTick());
    });
  }
}

/// Tracks the previous mark states so only real taken/undo changes pop.
class DayArcStateTracker {
  DayArcStateTracker(List<DayArcDose> doses)
    : _states = <String, DayArcMarkState>{
        for (final DayArcDose dose in doses) dose.identityKey: dose.state,
      };

  Map<String, DayArcMarkState> _states;

  Set<String> update(List<DayArcDose> doses) {
    final Map<String, DayArcMarkState> next = <String, DayArcMarkState>{
      for (final DayArcDose dose in doses) dose.identityKey: dose.state,
    };
    final Set<String> changed = <String>{};
    for (final MapEntry<String, DayArcMarkState> entry in next.entries) {
      final DayArcMarkState? previous = _states[entry.key];
      if (previous != null && previous != entry.value) {
        changed.add(entry.key);
      }
    }
    _states = next;
    return changed;
  }
}
