import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/content_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_pickers.dart';
import '../../../core/widgets/choice_sheet.dart';
import '../../../core/widgets/common.dart';
import '../../../domain/entities/doctor.dart';
import '../../../domain/entities/visit.dart';
import '../widgets/form_components.dart';
import '../../../core/utils/app_date_format.dart';

/// Start/end dates, ongoing state, and optional visit link.
class MedicationDurationSection extends ConsumerWidget {
  const MedicationDurationSection({
    super.key,
    required this.startDate,
    required this.endDate,
    required this.ongoing,
    required this.visitId,
    required this.onStartChanged,
    required this.onEndChanged,
    required this.onOngoingChanged,
    required this.onVisitChanged,
  });

  final DateTime startDate;
  final DateTime? endDate;
  final bool ongoing;
  final int? visitId;
  final ValueChanged<DateTime> onStartChanged;
  final ValueChanged<DateTime> onEndChanged;
  final ValueChanged<bool> onOngoingChanged;
  final ValueChanged<int?> onVisitChanged;

  Future<void> _pickStart(BuildContext context) async {
    final DateTime? picked = await showAppDatePicker(
      context: context,
      initialDate: startDate,
      lastDate: DateTime(2100),
    );
    if (picked != null) onStartChanged(picked);
  }

  Future<void> _pickEnd(BuildContext context) async {
    final DateTime? picked = await showAppDatePicker(
      context: context,
      initialDate: endDate ?? startDate,
      firstDate: startDate,
      lastDate: DateTime(2100),
    );
    if (picked != null) onEndChanged(picked);
  }

  Future<void> _pickVisit(BuildContext context, WidgetRef ref) async {
    final List<Visit> visits =
        ref.read(visitsProvider).value ?? const <Visit>[];
    final List<Doctor> doctors =
        ref.read(doctorsProvider).value ?? const <Doctor>[];
    final Map<int, Doctor> byId = <int, Doctor>{
      for (final Doctor doctor in doctors) doctor.id!: doctor,
    };
    final String locale = Localizations.localeOf(context).languageCode;
    final SheetChoice<int>? result = await showChoiceSheet<int>(
      context: context,
      title: context.l10n.linkVisit,
      choices: <SheetChoice<int>>[
        SheetChoice<int>(value: null, title: context.l10n.noVisit),
        for (final Visit visit in visits)
          SheetChoice<int>(
            value: visit.id,
            title: AppDate.date('yMMMMd', locale).format(visit.date),
            subtitle: <String>[
              if (visit.reason.trim().isNotEmpty) visit.reason.trim(),
              if (byId[visit.doctorId] != null) byId[visit.doctorId]!.name,
            ].join(' · '),
          ),
      ],
    );
    if (result != null) onVisitChanged(result.value);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    final String locale = Localizations.localeOf(context).languageCode;
    final List<Visit> visits =
        ref.watch(visitsProvider).value ?? const <Visit>[];
    final List<Doctor> doctors =
        ref.watch(doctorsProvider).value ?? const <Doctor>[];
    final Visit? selectedVisit = _firstOrNull(
      visits.where((Visit visit) => visit.id == visitId),
    );
    final Doctor? selectedDoctor = selectedVisit == null
        ? null
        : _firstOrNull(
            doctors.where(
              (Doctor doctor) => doctor.id == selectedVisit.doctorId,
            ),
          );
    final String visitLabel = selectedVisit == null
        ? l10n.noVisit
        : <String>[
            AppDate.date('yMMMMd', locale).format(selectedVisit.date),
            if (selectedDoctor != null) selectedDoctor.name,
            if (selectedVisit.reason.trim().isNotEmpty)
              selectedVisit.reason.trim(),
          ].join(' · ');
    return FormSection(
      title: l10n.durationAndPrescriber,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FormPickerField(
            label: l10n.startDate,
            value: AppDate.date('yMMMMd', locale).format(startDate),
            icon: CupertinoIcons.calendar,
            onTap: () => _pickStart(context),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(l10n.endDate, style: context.texts.labelMedium),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(l10n.ongoing, style: context.texts.bodySmall),
                  ],
                ),
              ),
              AppSwitch(
                value: ongoing,
                onChanged: (bool value) {
                  onOngoingChanged(value);
                  if (!value) onEndChanged(endDate ?? startDate);
                },
              ),
            ],
          ),
          if (!ongoing) ...<Widget>[
            const SizedBox(height: AppSpacing.md),
            FormPickerField(
              label: l10n.endDate,
              value: AppDate.date(
                'yMMMMd',
                locale,
              ).format(endDate ?? startDate),
              icon: CupertinoIcons.calendar,
              onTap: () => _pickEnd(context),
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          FormPickerField(
            label: l10n.linkVisit,
            value: visitLabel,
            icon: CupertinoIcons.doc_text,
            placeholder: selectedVisit == null,
            onTap: () => _pickVisit(context, ref),
          ),
        ],
      ),
    );
  }
}

T? _firstOrNull<T>(Iterable<T> items) {
  for (final T item in items) {
    return item;
  }
  return null;
}
