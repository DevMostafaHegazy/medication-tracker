import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/core/services/alert_ids.dart';

void main() {
  test('alert ids are unique across many doses and every slot', () {
    final Set<int> ids = <int>{};
    final DateTime start = DateTime.utc(2026, 1, 1, 6);
    for (int medication = 1; medication <= 40; medication++) {
      for (int dose = 0; dose < 120; dose++) {
        final String key = doseKeyFor(
          medication,
          start.add(Duration(hours: dose * 6)),
        );
        for (int slot = 0; slot <= 12; slot++) {
          final int id = alertId(key, slot);
          expect(id, inInclusiveRange(0, 0x7FFFFFFF));
          expect(ids.add(id), isTrue, reason: 'collision for $key slot $slot');
        }
      }
    }
    expect(ids, hasLength(40 * 120 * 13));
  });

  test('alertId is deterministic for the same dose and slot', () {
    final DateTime at = DateTime.utc(2026, 5, 4, 12, 30);
    final String key = doseKeyFor(7, at);
    expect(alertId(key, 0), alertId(key, 0));
    expect(alertId(key, 0), isNot(alertId(key, 1)));
    expect(alertId(key, 10), alertId(key, 10));
  });

  test('cancelDoseAlerts cancels the main alert and every follow-up', () async {
    final String key = doseKeyFor(3, DateTime.utc(2026, 6, 1, 9));
    final List<int> cancelled = <int>[];
    await cancelDoseAlerts(key, cancel: (int id) async => cancelled.add(id));

    expect(cancelled, doseAlertIds(key));
    expect(cancelled, contains(alertId(key, 0)));
    for (int slot = 1; slot <= 10; slot++) {
      expect(cancelled, contains(alertId(key, slot)));
    }
    expect(cancelled, contains(snoozeAlertId(key)));
  });
}
