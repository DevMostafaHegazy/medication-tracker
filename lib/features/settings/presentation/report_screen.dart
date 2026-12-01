import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/providers/content_providers.dart';
import '../../../core/services/pdf_report_service.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/app_pickers.dart';
import '../../../core/widgets/glass_page_scaffold.dart';
import '../../medications/widgets/form_components.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/app_date_format.dart';
import '../../../core/theme/app_shapes.dart';
import '../../../core/services/toast_service.dart';

/// Date-range picker that generates and shares a PDF for the doctor.
class ReportScreen extends ConsumerStatefulWidget {
  const ReportScreen({super.key});

  @override
  ConsumerState<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends ConsumerState<ReportScreen> {
  DateTime _from = DateTime.now().subtract(const Duration(days: 30));
  DateTime _to = DateTime.now();
  bool _busy = false;

  Future<void> _pickFrom() async {
    final DateTime? picked = await showAppDatePicker(
      context: context,
      initialDate: _from,
      lastDate: DateTime.now(),
    );
    if (picked == null) return;
    setState(() {
      _from = picked;
      if (_to.isBefore(picked)) _to = picked;
    });
  }

  Future<void> _pickTo() async {
    final DateTime? picked = await showAppDatePicker(
      context: context,
      initialDate: _to,
      firstDate: _from,
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _to = picked);
  }

  Future<void> _generate() async {
    final AppLocalizations l10n = context.l10n;
    final medications = ref.read(medicationsProvider).value;
    if (medications == null || medications.isEmpty) {
      toast.info(l10n.reportNoData);
      return;
    }
    setState(() => _busy = true);
    try {
      await PdfReportService().shareReport(
        db: ref.read(databaseProvider),
        l10n: l10n,
        locale: Localizations.localeOf(context).languageCode,
        from: _from,
        to: _to,
      );
    } on Exception {
      if (mounted) {
        toast.error(l10n.reportFailed);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final String locale = Localizations.localeOf(context).languageCode;
    return GlassPageScaffold(
      title: l10n.reportsTitle,
      showBack: true,
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.screen,
          ),
          sliver: SliverList.list(
            children: <Widget>[
              LightGlass(
                borderRadius: AppShapes.cardRadius,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Row(
                  children: <Widget>[
                    Icon(
                      CupertinoIcons.doc_text,
                      size: 22,
                      color: context.appColors.textPrimary,
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Text(
                        l10n.reportsDescription,
                        style: context.texts.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              FormSection(
                title: l10n.dateRange,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    FormPickerField(
                      label: l10n.fromDate,
                      value: AppDate.date('yMMMMd', locale).format(_from),
                      icon: CupertinoIcons.calendar,
                      onTap: _pickFrom,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    FormPickerField(
                      label: l10n.toDate,
                      value: AppDate.date('yMMMMd', locale).format(_to),
                      icon: CupertinoIcons.calendar,
                      onTap: _pickTo,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              PrimaryButton(
                label: l10n.generateReport,
                icon: CupertinoIcons.square_arrow_up,
                busy: _busy,
                onPressed: _busy ? null : _generate,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
