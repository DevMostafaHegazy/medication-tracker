import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/core/constants/alert_sounds.dart';

void main() {
  test('every bundled sound has its raw resource, iOS file, and preview', () {
    final Set<String> ids = <String>{};
    for (final AlertSound sound in AlertSounds.all) {
      expect(ids.add(sound.id), isTrue, reason: 'duplicate id ${sound.id}');
      if (!sound.isBundled) continue;
      expect(sound.rawResource, isNotNull);
      expect(sound.iosFile, isNotNull);
      expect(sound.assetPath, isNotNull);
      expect(
        File('android/app/src/main/res/raw/${sound.rawResource}.wav')
            .existsSync(),
        isTrue,
        reason: 'missing Android raw resource for ${sound.id}',
      );
      expect(
        File('ios/Runner/${sound.iosFile}').existsSync(),
        isTrue,
        reason: 'missing iOS bundle sound for ${sound.id}',
      );
      expect(
        File(sound.assetPath!).existsSync(),
        isTrue,
        reason: 'missing Flutter preview asset for ${sound.id}',
      );
    }
    expect(ids, contains(AlertSounds.defaultSound.id));
  });

  test('every registry label exists in both ARB files', () {
    final Map<String, dynamic> en = _arb('lib/core/l10n/app_en.arb');
    final Map<String, dynamic> ar = _arb('lib/core/l10n/app_ar.arb');
    for (final AlertSound sound in AlertSounds.all) {
      expect(en.containsKey(sound.labelKey), isTrue, reason: sound.labelKey);
      expect(ar.containsKey(sound.labelKey), isTrue, reason: sound.labelKey);
    }
  });

  test('iOS hides vibration only while Android offers the full registry', () {
    expect(
      AlertSounds.forPlatform(TargetPlatform.iOS).map((AlertSound s) => s.id),
      isNot(contains('vibration')),
    );
    expect(
      AlertSounds.forPlatform(TargetPlatform.android)
          .map((AlertSound s) => s.id),
      containsAll(<String>['polite', 'system', 'vibration']),
    );
  });
}

Map<String, dynamic> _arb(String path) {
  return jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
}
