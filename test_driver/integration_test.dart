import 'dart:io';

import 'package:integration_test/integration_test_driver_extended.dart';

/// Saves integration-test screenshots into promo/raw without resizing them.
Future<void> main() async {
  await integrationDriver(
    onScreenshot:
        (
          String name,
          List<int> bytes, [
          Map<String, Object?>? args,
        ]) async {
          final File file = File('promo/raw/$name.png');
          await file.parent.create(recursive: true);
          await file.writeAsBytes(bytes, flush: true);
          return true;
        },
  );
}
