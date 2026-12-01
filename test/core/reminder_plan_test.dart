import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/core/services/reminder_plan.dart';

void main() {
  final DateTime now = DateTime(2026, 12, 1, 8);
  final DateTime doseAt = DateTime(2026, 12, 1, 9);

  test('persistent Android gives main plus ten two-minute follow-ups', () {
    final List<ReminderAlert> alerts = ReminderPlan.build(
      doseAt: doseAt,
      now: now,
      persistent: true,
      platform: TargetPlatform.android,
    );

    expect(alerts, hasLength(11));
    expect(
      alerts.map((ReminderAlert alert) => alert.slot),
      List<int>.generate(11, (int index) => index),
    );
    for (int index = 0; index < alerts.length; index++) {
      expect(alerts[index].at.difference(doseAt), kFollowUpInterval * index);
      expect(alerts[index].insistent, isTrue);
    }
    for (final ReminderAlert alert in alerts.take(10)) {
      expect(alert.timeoutAfter, kFollowUpInterval);
    }
    expect(alerts.last.timeoutAfter, isNull);
  });

  test('persistent Android beyond 48 hours has no follow-up chain', () {
    final List<ReminderAlert> alerts = ReminderPlan.build(
      doseAt: now.add(const Duration(hours: 49)),
      now: now,
      persistent: true,
      platform: TargetPlatform.android,
    );

    expect(alerts, hasLength(1));
    expect(alerts.single.slot, 0);
    expect(alerts.single.insistent, isTrue);
    expect(alerts.single.timeoutAfter, isNull);
  });

  test('persistent off reproduces the old Android schedule', () {
    final List<ReminderAlert> alerts = ReminderPlan.build(
      doseAt: doseAt,
      now: now,
      persistent: false,
      platform: TargetPlatform.android,
    );

    expect(alerts, hasLength(4));
    expect(
      alerts.map((ReminderAlert alert) => alert.at.difference(doseAt)),
      <Duration>[
        Duration.zero,
        const Duration(minutes: 10),
        const Duration(minutes: 20),
        const Duration(minutes: 30),
      ],
    );
    expect(alerts.every((ReminderAlert alert) => !alert.insistent), isTrue);
    expect(
      alerts.every((ReminderAlert alert) => alert.timeoutAfter == null),
      isTrue,
    );
  });

  test('iOS persistent gives at most five follow-ups', () {
    final List<ReminderAlert> alerts = ReminderPlan.build(
      doseAt: doseAt,
      now: now,
      persistent: true,
      platform: TargetPlatform.iOS,
    );

    expect(alerts, hasLength(kIosFollowUpCount + 1));
    expect(alerts.last.slot, kIosFollowUpCount);
    expect(alerts.every((ReminderAlert alert) => !alert.insistent), isTrue);
    expect(
      alerts.every((ReminderAlert alert) => alert.timeoutAfter == null),
      isTrue,
    );
  });

  test('iOS persistent beyond 48 hours is a single alert', () {
    final List<ReminderAlert> alerts = ReminderPlan.build(
      doseAt: now.add(const Duration(hours: 72)),
      now: now,
      persistent: true,
      platform: TargetPlatform.iOS,
    );

    expect(alerts, hasLength(1));
  });

  test('iOS persistent off is a single alert', () {
    final List<ReminderAlert> alerts = ReminderPlan.build(
      doseAt: doseAt,
      now: now,
      persistent: false,
      platform: TargetPlatform.iOS,
    );

    expect(alerts, hasLength(1));
  });
}
