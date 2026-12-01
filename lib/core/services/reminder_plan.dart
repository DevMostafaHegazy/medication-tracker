import 'package:flutter/foundation.dart';

/// The gap between persistent follow-up alerts.
const Duration kFollowUpInterval = Duration(minutes: 2);

/// Android follow-up count after the main alert (slots 1..10).
const int kFollowUpCount = 10;

/// iOS cannot loop a tone; five follow-ups keep the total near the 64 cap.
const int kIosFollowUpCount = 5;

/// Follow-up chains are only built for doses inside this window.
const Duration kFollowUpWindow = Duration(hours: 48);

/// The pre-persistent Android schedule: three repeats, every ten minutes.
const Duration kLegacyRepeatInterval = Duration(minutes: 10);
const int kLegacyRepeatCount = 3;

/// One alert in a dose's reminder plan.
@immutable
class ReminderAlert {
  const ReminderAlert({
    required this.at,
    required this.slot,
    required this.insistent,
    required this.timeoutAfter,
  });

  final DateTime at;
  final int slot;
  final bool insistent;
  final Duration? timeoutAfter;
}

/// Pure reminder schedule shared by the app, background isolate, and tests.
abstract final class ReminderPlan {
  /// Builds every notification for one dose.
  ///
  /// Persistent Android alerts ring together: the main alert and all but the
  /// last follow-up disappear exactly when the next one appears. Persistent
  /// iOS alerts are short follow-up notifications grouped by dose. Doses more
  /// than [kFollowUpWindow] away get only the main alert; the rolling
  /// rescheduler adds the chain later, which keeps pending alarms bounded.
  static List<ReminderAlert> build({
    required DateTime doseAt,
    required DateTime now,
    required bool persistent,
    required TargetPlatform platform,
  }) {
    final bool android = platform == TargetPlatform.android;
    final bool withinWindow = doseAt.difference(now) <= kFollowUpWindow;
    if (!persistent) {
      if (!android) {
        return <ReminderAlert>[_alert(doseAt, 0)];
      }
      return <ReminderAlert>[
        for (int slot = 0; slot <= kLegacyRepeatCount; slot++)
          _alert(doseAt.add(kLegacyRepeatInterval * slot), slot),
      ];
    }
    if (!withinWindow) {
      return <ReminderAlert>[_alert(doseAt, 0, insistent: android)];
    }
    if (!android) {
      return <ReminderAlert>[
        for (int slot = 0; slot <= kIosFollowUpCount; slot++)
          _alert(doseAt.add(kFollowUpInterval * slot), slot),
      ];
    }
    return <ReminderAlert>[
      for (int slot = 0; slot <= kFollowUpCount; slot++)
        _alert(
          doseAt.add(kFollowUpInterval * slot),
          slot,
          insistent: true,
          timeoutAfter: slot == kFollowUpCount ? null : kFollowUpInterval,
        ),
    ];
  }

  static ReminderAlert _alert(
    DateTime at,
    int slot, {
    bool insistent = false,
    Duration? timeoutAfter,
  }) {
    return ReminderAlert(
      at: at,
      slot: slot,
      insistent: insistent,
      timeoutAfter: timeoutAfter,
    );
  }
}
