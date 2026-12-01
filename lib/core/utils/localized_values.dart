import 'package:material_ui/material_ui.dart';

import 'app_date_format.dart';

/// Wraps a Latin/numeric value so it keeps its natural left-to-right order
/// when embedded in an Arabic sentence or card.
String isolateLtr(String value) => '\u2066$value\u2069';

/// Formats a count with Latin digits in both Arabic and English.
String localizedCount(BuildContext context, num value) {
  return AppDate.number(Localizations.localeOf(context).languageCode)
      .format(value);
}
