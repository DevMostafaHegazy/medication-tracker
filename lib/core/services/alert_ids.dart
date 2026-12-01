import 'reminder_plan.dart';

/// The notification slot reserved for a single +10 minute snooze alert.
const int kSnoozeSlot = 12;

/// Stable key for one scheduled dose, usable in every isolate.
String doseKeyFor(int medicationId, DateTime scheduledAt) {
  return '$medicationId:${scheduledAt.millisecondsSinceEpoch}';
}

/// Deterministic 31-bit notification id for a dose and alert slot.
///
/// Structured keys pack the UTC minute and medication id so different doses
/// cannot collide inside the app's scheduling horizon. Unknown key formats
/// fall back to a stable 27-bit hash. Slot 0 is the main alert, 1..10 are
/// follow-ups, and 12 is the snooze alert.
int alertId(String doseKey, int slot) {
  final int slotPart = slot & 0x0F;
  final int separator = doseKey.indexOf(':');
  if (separator > 0) {
    final int? medicationId = int.tryParse(doseKey.substring(0, separator));
    final int? epochMs = int.tryParse(doseKey.substring(separator + 1));
    if (medicationId != null && epochMs != null) {
      final int minutes = epochMs ~/ 60000 - _epoch2025UtcMinutes;
      // 21 minutes bits + 6 medication bits + 4 slot bits = 31 bits.
      final int highMedication = (medicationId >> 6) & 0x1F;
      final int timePart = (minutes + highMedication * 7919) & 0x1FFFFF;
      final int medicationPart = medicationId & 0x3F;
      return (timePart << 10) | (medicationPart << 4) | slotPart;
    }
  }
  return (_fnv1a(doseKey) & 0x7FFFFFF0) | slotPart;
}

int snoozeAlertId(String doseKey) => alertId(doseKey, kSnoozeSlot);

/// Every id owned by one dose: main alert, all follow-ups, and its snooze.
List<int> doseAlertIds(String doseKey) {
  return <int>[
    for (int slot = 0; slot <= kFollowUpCount; slot++) alertId(doseKey, slot),
    snoozeAlertId(doseKey),
  ];
}

/// Cancels the main alert, every follow-up, and the snooze alert. The cancel
/// callback is supplied by the notification service so the id logic stays
/// pure and testable in every isolate.
Future<void> cancelDoseAlerts(
  String doseKey, {
  required Future<void> Function(int id) cancel,
}) async {
  for (final int id in doseAlertIds(doseKey)) {
    await cancel(id);
  }
}

int _fnv1a(String value) {
  int hash = 0x811C9DC5;
  for (final int unit in value.codeUnits) {
    hash ^= unit;
    hash = (hash * 0x01000193) & 0xFFFFFFFF;
  }
  return hash;
}

final int _epoch2025UtcMinutes =
    DateTime.utc(2025).millisecondsSinceEpoch ~/ 60000;
