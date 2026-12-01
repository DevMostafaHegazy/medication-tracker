import 'package:intl/intl.dart' hide TextDirection;

/// Central locale/numeral policy for dates, times, counts, percentages, and
/// doses.
///
/// The product uses Latin digits (0-9) in both languages. Arabic month and day
/// names stay Arabic; only the numbering system changes. Passing
/// `ar-u-nu-latn` to Intl applies Latin digits while preserving Arabic ICU
/// date symbols. English keeps its normal locale. No other file may build a
/// [DateFormat] or [NumberFormat] directly.
abstract final class AppDate {
  static final Map<String, DateFormat> _dates = <String, DateFormat>{};
  static final Map<String, DateFormat> _patterns = <String, DateFormat>{};
  static final Map<String, NumberFormat> _numbers = <String, NumberFormat>{};

  static String tag(String languageCode) {
    return languageCode == 'ar' ? 'ar-u-nu-latn' : 'en';
  }

  /// Skeleton formatter, for example `'yMMMMd'` or `'jm'`.
  static DateFormat date(String skeleton, String languageCode) {
    final String tag = AppDate.tag(languageCode);
    return _dates.putIfAbsent(
      '$skeleton|$tag',
      () => DateFormat(skeleton, tag)..useNativeDigits = false,
    );
  }

  /// Explicit pattern formatter, for example `'yyyy-MM-dd'`.
  static DateFormat pattern(String pattern, String languageCode) {
    final String tag = AppDate.tag(languageCode);
    return _patterns.putIfAbsent(
      '$pattern|$tag',
      () => DateFormat(pattern, tag)..useNativeDigits = false,
    );
  }

  /// Counts, percentages, and other plain numbers with Latin digits.
  static NumberFormat number(String languageCode) {
    final String tag = AppDate.tag(languageCode);
    return _numbers.putIfAbsent(tag, () => NumberFormat.decimalPattern(tag));
  }

  static String formatNumber(num value, String languageCode) {
    return number(languageCode).format(value);
  }

  static String formatDate(DateTime value, String skeleton, String language) {
    return date(skeleton, language).format(value);
  }
}
