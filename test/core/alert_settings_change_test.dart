import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/core/services/alert_settings_change.dart';

void main() {
  test('channel rebuild runs before the full reschedule', () async {
    final List<String> calls = <String>[];
    await AlertSettingsChange(
      rebuildChannels: () async => calls.add('rebuild'),
      reschedule: () async => calls.add('reschedule'),
    ).apply();

    expect(calls, <String>['rebuild', 'reschedule']);
  });
}
