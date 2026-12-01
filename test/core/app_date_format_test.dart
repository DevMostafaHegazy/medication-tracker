import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:medication_tracker/core/utils/app_date_format.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
  });

  test('Arabic keeps Arabic month names with Latin digits', () {
    final String formatted = AppDate.formatDate(
      DateTime(2026, 11, 30),
      'yMMMMd',
      'ar',
    );
    expect(formatted, contains('نوفمبر'));
    expect(formatted, contains('2026'));
    expect(RegExp(r'[0-9]').hasMatch(formatted), isTrue);
    expect(RegExp(r'[\u0660-\u0669]').hasMatch(formatted), isFalse);
  });

  test('Arabic times, counts, and percentages use Latin digits', () {
    final String time = AppDate.formatDate(
      DateTime(2026, 11, 30, 14, 5),
      'jm',
      'ar',
    );
    expect(RegExp(r'[0-9]').hasMatch(time), isTrue);
    expect(RegExp(r'[\u0660-\u0669]').hasMatch(time), isFalse);
    final String count = AppDate.formatNumber(1234, 'ar');
    expect(count, '1,234');
    expect(RegExp(r'[\u0660-\u0669]').hasMatch(count), isFalse);
  });

  test(
    'Arabic digits stay Latin even when Intl defaults to a native-digit locale',
    () {
      final String? previous = Intl.defaultLocale;
      Intl.defaultLocale = 'ar_EG';
      final String formatted = AppDate.formatDate(
        DateTime(2026, 11, 30, 14, 5),
        'yMMMMEEEEdjm',
        'ar',
      );
      Intl.defaultLocale = previous;
      expect(formatted, contains('نوفمبر'));
      expect(RegExp(r'[0-9]').hasMatch(formatted), isTrue);
      expect(RegExp(r'[٠-٩]').hasMatch(formatted), isFalse);
    },
  );

  test('English date uses the standard en locale', () {
    final String formatted = AppDate.formatDate(
      DateTime(2026, 11, 30),
      'yMMMMd',
      'en',
    );
    expect(formatted, 'November 30, 2026');
  });
}
