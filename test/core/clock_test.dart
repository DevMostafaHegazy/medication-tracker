import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medication_tracker/core/time/clock.dart';

void main() {
  test('clock provider defaults to the system clock', () {
    final ProviderContainer container = ProviderContainer();
    addTearDown(container.dispose);

    final DateTime before = DateTime.now();
    final DateTime value = container.read(clockProvider)();
    final DateTime after = DateTime.now();

    expect(value.isBefore(before), isFalse);
    expect(value.isAfter(after), isFalse);
  });

  test('clock provider can be overridden with a fixed time', () {
    final DateTime fixed = DateTime(2026, 11, 30, 7, 45);
    final ProviderContainer container = ProviderContainer(
      overrides: [
        clockProvider.overrideWithValue(() => fixed),
      ],
    );
    addTearDown(container.dispose);

    expect(container.read(clockProvider)(), fixed);
  });
}
