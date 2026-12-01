import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../data/database/app_database.dart';
import '../../data/repositories/dose_repository.dart';
import '../../data/repositories/medication_repository.dart';
import '../../domain/entities/dose.dart';
import '../../domain/entities/medication.dart';
import '../../domain/usecases/dose_schedule_builder.dart';
import '../l10n/l10n.dart';
import 'pdf_report_tables.dart';
import '../utils/app_date_format.dart';

/// Builds and shares a doctor-facing PDF from local records.
class PdfReportService {
  Future<void> shareReport({
    required AppDatabase db,
    required AppLocalizations l10n,
    required String locale,
    required DateTime from,
    required DateTime to,
  }) async {
    final List<Medication> medications = await MedicationRepositoryImpl(db)
        .getAll();
    final List<Medication> current = medications
        .where(
          (Medication medication) =>
              medication.bucket == MedicationBucket.current,
        )
        .toList();
    final DateTime now = DateTime.now();
    final DateTime start = DateTime(from.year, from.month, from.day);
    final DateTime end = DateTime(to.year, to.month, to.day, 23, 59, 59, 999);
    final List<DoseSlot> slots = DoseScheduleBuilder.slotsBetween(
      medications,
      start,
      end,
    ).where((DoseSlot slot) => !slot.scheduledAt.isAfter(now)).toList();
    final Map<String, DoseLog> logs = <String, DoseLog>{
      for (final DoseLog log in await DoseRepositoryImpl(
        db,
      ).between(start, end))
        '${log.medicationId}:${log.scheduledAt.millisecondsSinceEpoch}': log,
    };

    final bool arabic = locale.startsWith('ar');
    final pw.Font base = pw.Font.ttf(
      await rootBundle.load(
        arabic
            ? 'assets/fonts/IBMPlexSansArabic-Regular.ttf'
            : 'assets/fonts/PlusJakartaSans-Regular.ttf',
      ),
    );
    final pw.Font bold = pw.Font.ttf(
      await rootBundle.load(
        arabic
            ? 'assets/fonts/IBMPlexSansArabic-SemiBold.ttf'
            : 'assets/fonts/PlusJakartaSans-SemiBold.ttf',
      ),
    );
    final pw.Font fallback = pw.Font.ttf(
      await rootBundle.load(
        arabic
            ? 'assets/fonts/PlusJakartaSans-Regular.ttf'
            : 'assets/fonts/IBMPlexSansArabic-Regular.ttf',
      ),
    );
    final pw.TextDirection direction = arabic
        ? pw.TextDirection.rtl
        : pw.TextDirection.ltr;
    final pw.Document document = pw.Document(
      theme: pw.ThemeData.withFont(
        base: base,
        bold: bold,
        fontFallback: <pw.Font>[fallback],
      ),
    );
    final String dateFormat = AppDate.date('yMMMd', locale).format(now);
    final String rangeText =
        '${AppDate.date('yMMMd', locale).format(start)} — '
        '${AppDate.date('yMMMd', locale).format(to)}';

    document.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        textDirection: direction,
        margin: const pw.EdgeInsets.all(38),
        header: (pw.Context context) => context.pageNumber == 1
            ? pw.SizedBox()
            : pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 12),
                child: pw.Text(
                  l10n.reportFor,
                  style: pw.TextStyle(
                    font: base,
                    fontSize: 9,
                    color: PdfColors.grey600,
                  ),
                ),
              ),
        footer: (pw.Context context) => pw.Padding(
          padding: const pw.EdgeInsets.only(top: 14),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: <pw.Widget>[
              pw.Text(
                l10n.pdfFooter,
                style: pw.TextStyle(
                  font: base,
                  fontSize: 8,
                  color: PdfColors.grey600,
                ),
              ),
              pw.Text(
                '${l10n.reportPage} ${context.pageNumber} / ${context.pagesCount}',
                style: pw.TextStyle(
                  font: base,
                  fontSize: 8,
                  color: PdfColors.grey600,
                ),
              ),
            ],
          ),
        ),
        build: (pw.Context context) => <pw.Widget>[
          pw.Container(
            padding: const pw.EdgeInsets.all(20),
            decoration: const pw.BoxDecoration(
              color: PdfColor.fromInt(0xFF1B4045),
              borderRadius: pw.BorderRadius.all(pw.Radius.circular(12)),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: <pw.Widget>[
                pw.Text(
                  l10n.reportFor,
                  style: pw.TextStyle(
                    font: bold,
                    fontSize: 24,
                    color: PdfColors.white,
                  ),
                ),
                pw.SizedBox(height: 8),
                pw.Text(
                  l10n.appTitle,
                  style: pw.TextStyle(
                    font: base,
                    fontSize: 12,
                    color: PdfColors.white,
                  ),
                ),
                pw.SizedBox(height: 6),
                pw.Text(
                  '${l10n.dateRange}: $rangeText',
                  style: pw.TextStyle(
                    font: base,
                    fontSize: 10,
                    color: PdfColors.white,
                  ),
                ),
                pw.Text(
                  l10n.generatedOn(dateFormat),
                  style: pw.TextStyle(
                    font: base,
                    fontSize: 9,
                    color: PdfColors.white,
                  ),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 22),
          _sectionTitle(l10n.currentMedications, bold),
          pw.SizedBox(height: 8),
          if (current.isEmpty)
            pw.Text(
              l10n.noActiveMedications,
              style: pw.TextStyle(font: base, fontSize: 10),
            )
          else
            PdfReportTables.medicationTable(current, l10n, locale, base, bold),
          pw.SizedBox(height: 24),
          _sectionTitle(l10n.doseHistory, bold),
          pw.SizedBox(height: 8),
          if (slots.isEmpty)
            pw.Text(
              l10n.noDoseHistoryInRange,
              style: pw.TextStyle(font: base, fontSize: 10),
            )
          else
            PdfReportTables.historyTable(slots, logs, l10n, locale, base, bold),
        ],
      ),
    );
    final String fileDate = AppDate.pattern('yyyy-MM-dd', locale).format(now);
    await Printing.sharePdf(
      bytes: await document.save(),
      filename: 'medication-report-$fileDate.pdf',
      subject: l10n.reportFor,
    );
  }

  pw.Widget _sectionTitle(String text, pw.Font bold) {
    return pw.Container(
      padding: const pw.EdgeInsets.only(bottom: 4),
      decoration: const pw.BoxDecoration(
        border: pw.Border(
          bottom: pw.BorderSide(color: PdfColors.grey400, width: 0.5),
        ),
      ),
      child: pw.Text(text, style: pw.TextStyle(font: bold, fontSize: 14)),
    );
  }
}
