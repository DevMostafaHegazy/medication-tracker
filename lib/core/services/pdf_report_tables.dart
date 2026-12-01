import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../l10n/l10n.dart';
import '../../domain/entities/dose.dart';
import '../../domain/entities/medication.dart';
import '../../domain/usecases/taper_phase_resolver.dart';
import '../../features/medications/utils/schedule_summary.dart';
import '../utils/app_date_format.dart';

/// PDF tables shared by the doctor report builder.
class PdfReportTables {
  static pw.Widget medicationTable(
    List<Medication> medications,
    AppLocalizations l10n,
    String locale,
    pw.Font base,
    pw.Font bold,
  ) {
    final List<List<String>> rows = <List<String>>[
      for (final Medication medication in medications)
        <String>[
          medication.name,
          _currentDose(medication, l10n),
          scheduleSummary(medication, l10n, locale),
          AppDate.date('yMMMd', locale).format(medication.startDate),
          medication.endDate == null
              ? l10n.ongoing
              : AppDate.date('yMMMd', locale).format(medication.endDate!),
        ],
    ];
    return _table(
      headers: <String>[
        l10n.medicationName,
        l10n.dose,
        l10n.schedule,
        l10n.startDate,
        l10n.endDate,
      ],
      rows: rows,
      base: base,
      bold: bold,
    );
  }

  static pw.Widget historyTable(
    List<DoseSlot> slots,
    Map<String, DoseLog> logs,
    AppLocalizations l10n,
    String locale,
    pw.Font base,
    pw.Font bold,
  ) {
    final date = AppDate.date('yMMMd', locale);
    final time = AppDate.date('jm', locale);
    final List<List<String>> rows = <List<String>>[
      for (final DoseSlot slot in slots)
        <String>[
          date.format(slot.scheduledAt),
          time.format(slot.scheduledAt),
          slot.medication.name,
          '${number(slot.dose)} ${slot.unit}',
          _status(slot, logs, l10n),
        ],
    ];
    return _table(
      headers: <String>[
        l10n.dateLabel,
        l10n.timeLabel,
        l10n.medicationName,
        l10n.dose,
        l10n.statusLabel,
      ],
      rows: rows,
      base: base,
      bold: bold,
    );
  }

  static pw.Widget _table({
    required List<String> headers,
    required List<List<String>> rows,
    required pw.Font base,
    required pw.Font bold,
  }) {
    return pw.TableHelper.fromTextArray(
      headers: headers,
      data: rows,
      headerStyle: pw.TextStyle(
        font: bold,
        fontSize: 9,
        color: PdfColors.white,
      ),
      headerDecoration: const pw.BoxDecoration(
        color: PdfColor.fromInt(0xFF1B4045),
      ),
      cellStyle: pw.TextStyle(font: base, fontSize: 8.5),
      oddRowDecoration: const pw.BoxDecoration(
        color: PdfColor.fromInt(0xFFF5F3EA),
      ),
      cellPadding: const pw.EdgeInsets.all(5),
      border: const pw.TableBorder(
        horizontalInside: pw.BorderSide(color: PdfColors.grey300, width: 0.4),
      ),
    );
  }

  static String _status(
    DoseSlot slot,
    Map<String, DoseLog> logs,
    AppLocalizations l10n,
  ) {
    final DoseLog? log =
        logs['${slot.medication.id}:${slot.scheduledAt.millisecondsSinceEpoch}'];
    if (log != null) {
      return log.isTaken ? l10n.taken : l10n.skipped;
    }
    return slot.scheduledAt.isBefore(DateTime.now())
        ? l10n.missed
        : l10n.upcoming;
  }

  static String _currentDose(Medication medication, AppLocalizations l10n) {
    final MedicationPhase? phase =
        TaperPhaseResolver.currentPhase(medication)?.phase ??
        (medication.phases.isEmpty ? null : medication.phases.first);
    return phase == null
        ? l10n.notScheduled
        : '${number(phase.dose)} ${phase.unit}';
  }

  static String number(double value) {
    return value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toStringAsFixed(1);
  }
}
