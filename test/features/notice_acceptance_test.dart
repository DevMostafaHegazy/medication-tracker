import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/core/settings/app_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('notice acceptance stores the version and timestamp', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final SettingsStore store = SettingsStore(prefs);
    expect(store.read().noticeAccepted, isFalse);

    final DateTime acceptedAt = DateTime(2026, 11, 30, 9, 45);
    await store.write(
      store.read().copyWith(
        disclaimerAccepted: true,
        noticeVersion: kNoticeVersion,
        noticeAcceptedAt: acceptedAt,
      ),
    );

    final AppSettings reread = SettingsStore(prefs).read();
    expect(reread.noticeAccepted, isTrue);
    expect(reread.noticeVersion, kNoticeVersion);
    expect(reread.noticeAcceptedAt, acceptedAt);
    expect(prefs.getInt(PrefsKeys.noticeVersion), kNoticeVersion);
    expect(prefs.getString(PrefsKeys.noticeAcceptedAt), isNotNull);
  });

  test('an older accepted notice version requires acceptance again', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      PrefsKeys.disclaimerAccepted: true,
      PrefsKeys.noticeVersion: kNoticeVersion - 1,
      PrefsKeys.noticeAcceptedAt: DateTime(2026, 1, 1).toIso8601String(),
    });
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    expect(SettingsStore(prefs).read().noticeAccepted, isFalse);
  });
}
