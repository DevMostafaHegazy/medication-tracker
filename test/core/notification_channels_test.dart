import 'dart:ui' show Locale;

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/core/constants/alert_sounds.dart';
import 'package:medication_tracker/core/l10n/l10n.dart';
import 'package:medication_tracker/core/services/notification_channels.dart';

class _FakeStore implements NotificationChannelStore {
  _FakeStore(this.existing);

  final List<String> existing;
  final List<AndroidNotificationChannel> created =
      <AndroidNotificationChannel>[];
  final List<String> deleted = <String>[];

  @override
  Future<List<String>> existingIds() async => List<String>.of(existing);

  @override
  Future<void> create(AndroidNotificationChannel channel) async {
    created.add(channel);
  }

  @override
  Future<void> delete(String channelId) async {
    deleted.add(channelId);
  }
}

void main() {
  final AppLocalizations l10n = lookupAppLocalizations(const Locale('en'));

  test(
    'rebuild creates the selected channel and deletes stale dose channels',
    () async {
      final String stalePolite = NotificationChannels.dose(
        AlertSounds.polite,
        false,
      );
      final String staleSystem = NotificationChannels.dose(
        AlertSounds.system,
        true,
      );
      final _FakeStore store = _FakeStore(<String>[
        NotificationChannels.doseLegacy,
        stalePolite,
        staleSystem,
        NotificationChannels.refill,
        NotificationChannels.visit,
      ]);

      final DoseChannelPlan plan = await DoseChannelRebuilder(store)
          .rebuild(sound: AlertSounds.polite, vibrate: true, l10n: l10n);

      final String active = NotificationChannels.dose(AlertSounds.polite, true);
      expect(plan.activeId, active);
      expect(store.created.single.id, active);
      expect(store.deleted, contains(NotificationChannels.doseLegacy));
      expect(store.deleted, contains(stalePolite));
      expect(store.deleted, contains(staleSystem));
      expect(store.deleted, isNot(contains(active)));
      expect(store.deleted, isNot(contains(NotificationChannels.refill)));
      expect(store.deleted, isNot(contains(NotificationChannels.visit)));
    },
  );

  test('channel ids change with sound and vibration', () {
    final String politeVibrate = NotificationChannels.dose(
      AlertSounds.polite,
      true,
    );
    final String politeSilent = NotificationChannels.dose(
      AlertSounds.polite,
      false,
    );
    final String system = NotificationChannels.dose(AlertSounds.system, true);
    expect(politeVibrate, isNot(politeSilent));
    expect(politeVibrate, isNot(system));
    expect(politeVibrate, startsWith('dose_alert_polite_vib1_'));
    expect(politeSilent, contains('_vib0_'));
  });

  test(
    'bundled channel uses the raw tone, alarm usage, and strong vibration',
    () {
      final AndroidNotificationChannel channel = buildDoseChannel(
        sound: AlertSounds.polite,
        vibrate: true,
        l10n: l10n,
      );
      expect(channel.importance, Importance.max);
      expect(channel.audioAttributesUsage, AudioAttributesUsage.alarm);
      expect(channel.playSound, isTrue);
      expect(channel.sound, isA<RawResourceAndroidNotificationSound>());
      expect(
        (channel.sound! as RawResourceAndroidNotificationSound).sound,
        'polite',
      );
      expect(channel.enableVibration, isTrue);
      expect(channel.vibrationPattern, isNotNull);
    },
  );

  test(
    'system channel plays the platform default and vibration only is silent',
    () {
      final AndroidNotificationChannel system = buildDoseChannel(
        sound: AlertSounds.system,
        vibrate: false,
        l10n: l10n,
      );
      expect(system.playSound, isTrue);
      expect(system.sound, isNull);
      expect(system.enableVibration, isFalse);

      final AndroidNotificationChannel vibration = buildDoseChannel(
        sound: AlertSounds.vibration,
        vibrate: false,
        l10n: l10n,
      );
      expect(vibration.playSound, isFalse);
      expect(vibration.sound, isNull);
      expect(vibration.enableVibration, isTrue);
    },
  );
}
