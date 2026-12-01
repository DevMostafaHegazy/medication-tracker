import 'dart:convert';

/// Stable notification IDs and JSON payloads for background actions.
abstract final class NotificationPayload {
  static const String doseType = 'dose';
  static const String visitType = 'visit';
  static const int testId = 987654321;

  static int doseBaseId(int medicationId, DateTime scheduledAt) {
    final int minute = scheduledAt.millisecondsSinceEpoch ~/ 60000;
    return 100000 + ((minute * 31 + medicationId * 9973) & 0x1FFFFFFF);
  }

  static int snoozeId(int baseId) => baseId + 4;

  static int refillId(int medicationId) {
    return 900000000 + (medicationId * 7919 & 0x3FFFFFF);
  }

  static int visitId(int visitId, DateTime date) {
    return 700000000 +
        (visitId * 104729 + date.day + date.month * 31) % 0x5FFFFFF;
  }

  static String dose({
    required int medicationId,
    required DateTime scheduledAt,
    required double dose,
    required String unit,
    required int phaseIndex,
    required int baseId,
  }) {
    return jsonEncode(<String, Object>{
      'type': doseType,
      'medicationId': medicationId,
      'scheduledAt': scheduledAt.toIso8601String(),
      'scheduledAtMs': scheduledAt.millisecondsSinceEpoch,
      'dose': dose,
      'unit': unit,
      'phaseIndex': phaseIndex,
      'baseId': baseId,
    });
  }

  static String visit({required int visitId, required DateTime date}) {
    return jsonEncode(<String, Object>{
      'type': visitType,
      'visitId': visitId,
      'date': date.toIso8601String(),
    });
  }

  static DosePayload? parseDose(String? raw) {
    if (raw == null) return null;
    try {
      final Object? decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return null;
      if (decoded['type'] != doseType) return null;
      return DosePayload(
        medicationId: decoded['medicationId'] as int,
        scheduledAt: DateTime.parse(decoded['scheduledAt'] as String),
        scheduledAtMs: decoded['scheduledAtMs'] as int?,
        dose: (decoded['dose'] as num).toDouble(),
        unit: decoded['unit'] as String,
        phaseIndex: decoded['phaseIndex'] as int?,
        baseId: decoded['baseId'] as int,
      );
    } on FormatException {
      return null;
    } on TypeError {
      return null;
    }
  }
}

/// Data needed to record a notification action without opening the app.
class DosePayload {
  const DosePayload({
    required this.medicationId,
    required this.scheduledAt,
    required this.dose,
    this.scheduledAtMs,
    required this.unit,
    required this.phaseIndex,
    required this.baseId,
  });

  final int medicationId;
  final DateTime scheduledAt;
  final double dose;
  final String unit;
  final int? phaseIndex;
  final int baseId;

  /// Absolute epoch milliseconds stored with newer notifications so a timezone
  /// change cannot alter the cancellation key.
  final int? scheduledAtMs;

  String get doseKey =>
      '$medicationId:${scheduledAtMs ?? scheduledAt.millisecondsSinceEpoch}';
}
