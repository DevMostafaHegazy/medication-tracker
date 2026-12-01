import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';

import '../../data/database/app_database.dart';
import '../../data/repositories/dose_repository.dart';
import '../../data/repositories/medication_repository.dart';
import '../../domain/entities/dose.dart';
import '../../domain/entities/medication.dart';
import '../../domain/usecases/dose_schedule_builder.dart';
import '../l10n/l10n.dart';
import '../settings/app_settings.dart';
import '../utils/localized_values.dart';
import '../utils/app_date_format.dart';

/// Writes the next unlogged dose for the Android home-screen widget.
abstract final class HomeWidgetService {
  static const String provider =
      'com.medtracker.medication_tracker.MedicationWidgetProvider';

  static Future<void> update(AppDatabase db, AppSettings settings) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    try {
      final AppLocalizations l10n = lookupAppLocalizations(settings.locale);
      final List<Medication> medications = await MedicationRepositoryImpl(db)
          .getAll();
      final DateTime now = DateTime.now();
      final DateTime start = DateTime(now.year, now.month, now.day);
      final DateTime end = now.add(const Duration(days: 7));
      final List<DoseSlot> slots = DoseScheduleBuilder.slotsBetween(
        medications,
        start,
        end,
      );
      final List<DoseLog> logs = await DoseRepositoryImpl(db)
          .between(start, end);
      final Set<String> handled = <String>{
        for (final DoseLog log in logs)
          '${log.medicationId}:${log.scheduledAt.millisecondsSinceEpoch}',
      };
      DoseSlot? next;
      for (final DoseSlot slot in slots) {
        if (!handled.contains(
          '${slot.medication.id}:${slot.scheduledAt.millisecondsSinceEpoch}',
        )) {
          next = slot;
          break;
        }
      }
      final String heading = l10n.widgetTitle;
      if (next == null) {
        await _write(
          heading: heading,
          name: l10n.widgetNoDose,
          detail: l10n.widgetNoDoseHint,
        );
        return;
      }
      final String time = AppDate.date(
        'MMMEd',
        settings.locale.languageCode,
      ).add_jm().format(next.scheduledAt);
      final String dose =
          '${isolateLtr('${_number(next.dose)} ${next.unit}')} · $time';
      await _write(heading: heading, name: next.medication.name, detail: dose);
    } on Exception {
      // Widget updates are best-effort and never interrupt medication data.
    }
  }

  static Future<void> _write({
    required String heading,
    required String name,
    required String detail,
  }) async {
    await HomeWidget.saveWidgetData<String>('widget_heading', heading);
    await HomeWidget.saveWidgetData<String>('widget_name', name);
    await HomeWidget.saveWidgetData<String>('widget_detail', detail);
    await HomeWidget.updateWidget(qualifiedAndroidName: provider);
  }

  static String _number(double value) {
    return value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toStringAsFixed(1);
  }
}
