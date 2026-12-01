import 'package:drift/drift.dart' show ValueSerializer;

import 'backup_service.dart';

/// Shared JSON conversion helpers for the versioned backup format.
abstract final class BackupJson {
  static const ValueSerializer serializer = ValueSerializer.defaults(
    serializeDateTimeValuesAsString: true,
  );

  static List<T> rows<T>(
    Object? raw,
    T Function(Map<String, dynamic>) decoder,
  ) {
    return maps(raw).map(decoder).toList();
  }

  static List<Map<String, dynamic>> maps(Object? raw) {
    if (raw is! List) throw const BackupValidationException();
    return raw.map((Object? item) {
      if (item is! Map) throw const BackupValidationException();
      return Map<String, dynamic>.from(item);
    }).toList();
  }
}
