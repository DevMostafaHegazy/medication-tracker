import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/content_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/app_pickers.dart';
import '../../../core/widgets/choice_sheet.dart';
import '../../../core/widgets/common.dart';
import '../../../domain/entities/doctor.dart';
import '../../../domain/entities/visit.dart';
import '../../medications/widgets/form_components.dart';
import '../widgets/photo_viewer.dart';
import '../../../core/utils/app_date_format.dart';

/// All visit form fields and the save action.
class VisitFormBody extends ConsumerWidget {
  const VisitFormBody({
    super.key,
    required this.formKey,
    required this.reason,
    required this.notes,
    required this.date,
    required this.nextVisit,
    required this.doctorId,
    required this.photos,
    required this.saving,
    required this.onDoctorChanged,
    required this.onDateChanged,
    required this.onNextVisitChanged,
    required this.onAddPhotos,
    required this.onRemovePhoto,
    required this.onSave,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController reason;
  final TextEditingController notes;
  final DateTime date;
  final DateTime? nextVisit;
  final int? doctorId;
  final List<VisitPhoto> photos;
  final bool saving;
  final ValueChanged<int> onDoctorChanged;
  final ValueChanged<DateTime> onDateChanged;
  final ValueChanged<DateTime?> onNextVisitChanged;
  final VoidCallback onAddPhotos;
  final ValueChanged<String> onRemovePhoto;
  final VoidCallback onSave;

  Future<void> _pickDoctor(BuildContext context, List<Doctor> doctors) async {
    final SheetChoice<int>? choice = await showChoiceSheet<int>(
      context: context,
      title: context.l10n.chooseDoctor,
      choices: <SheetChoice<int>>[
        for (final Doctor doctor in doctors)
          SheetChoice<int>(
            value: doctor.id,
            title: doctor.name,
            subtitle: <String>[
              if (doctor.specialty.trim().isNotEmpty) doctor.specialty,
              if (doctor.clinic.trim().isNotEmpty) doctor.clinic,
            ].join(' · '),
            icon: CupertinoIcons.person,
          ),
      ],
    );
    if (choice?.value != null) onDoctorChanged(choice!.value!);
  }

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showAppDatePicker(
      context: context,
      initialDate: date,
    );
    if (picked != null) onDateChanged(picked);
  }

  Future<void> _pickNextVisit(BuildContext context) async {
    final DateTime? picked = await showAppDatePicker(
      context: context,
      initialDate: nextVisit ?? date.add(const Duration(days: 7)),
      firstDate: date,
      lastDate: DateTime(2100),
    );
    if (picked != null) onNextVisitChanged(picked);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    final String locale = Localizations.localeOf(context).languageCode;
    final List<Doctor> doctors =
        ref.watch(doctorsProvider).value ?? const <Doctor>[];
    final Doctor? selectedDoctor = _firstOrNull(
      doctors.where((Doctor doctor) => doctor.id == doctorId),
    );
    return SliverList.list(
      children: <Widget>[
        Form(
          key: formKey,
          child: Column(
            children: <Widget>[
              FormSection(
                title: l10n.visitDetailsTitle,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    FormPickerField(
                      label: l10n.doctorLabel,
                      value: selectedDoctor?.name ?? l10n.chooseDoctor,
                      placeholder: selectedDoctor == null,
                      icon: CupertinoIcons.person,
                      onTap: () => _pickDoctor(context, doctors),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    FormPickerField(
                      label: l10n.visitDate,
                      value: AppDate.date('yMMMMd', locale).format(date),
                      icon: CupertinoIcons.calendar,
                      onTap: () => _pickDate(context),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    AppFormField(
                      label: l10n.visitReason,
                      controller: reason,
                      hint: l10n.visitReasonHint,
                      maxLines: 2,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    AppFormField(
                      label: l10n.visitNotes,
                      controller: notes,
                      maxLines: 4,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              FormSection(
                title: l10n.prescriptionPhotos,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    PrescriptionPhotoGrid(
                      paths: photos
                          .map((VisitPhoto photo) => photo.path)
                          .toList(),
                      onRemove: onRemovePhoto,
                    ),
                    if (photos.isNotEmpty)
                      const SizedBox(height: AppSpacing.md),
                    SecondaryButton(
                      label: l10n.addPhoto,
                      icon: CupertinoIcons.camera,
                      onPressed: onAddPhotos,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              FormSection(
                title: l10n.nextVisitDate,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    FormPickerField(
                      label: l10n.nextVisitDate,
                      value: nextVisit == null
                          ? l10n.noNextVisit
                          : AppDate.date('yMMMMd', locale).format(nextVisit!),
                      placeholder: nextVisit == null,
                      icon: CupertinoIcons.calendar_badge_plus,
                      onTap: () => _pickNextVisit(context),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      l10n.nextVisitReminderNote,
                      style: context.texts.bodySmall,
                    ),
                    if (nextVisit != null) ...<Widget>[
                      const SizedBox(height: AppSpacing.sm),
                      TextAction(
                        label: l10n.noNextVisit,
                        onPressed: () => onNextVisitChanged(null),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        PrimaryButton(
          label: l10n.saveVisit,
          icon: CupertinoIcons.checkmark,
          busy: saving,
          onPressed: saving ? null : onSave,
        ),
      ],
    );
  }
}

T? _firstOrNull<T>(Iterable<T> items) {
  for (final T item in items) {
    return item;
  }
  return null;
}
