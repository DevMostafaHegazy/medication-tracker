import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../domain/entities/medication.dart';
import '../widgets/form_components.dart';
import '../widgets/schedule_fields.dart';
import '../widgets/taper_plan_editor.dart';
import 'medication_details_section.dart';
import 'medication_duration_section.dart';

/// All form fields and the save action, separated from form state management.
class MedicationFormBody extends StatelessWidget {
  const MedicationFormBody({
    super.key,
    required this.formKey,
    required this.name,
    required this.notes,
    required this.pills,
    required this.interval,
    required this.phases,
    required this.scheduleType,
    required this.startDate,
    required this.endDate,
    required this.ongoing,
    required this.visitId,
    required this.times,
    required this.weekdays,
    required this.accentIndex,
    required this.saving,
    required this.onAccentChanged,
    required this.onScheduleTypeChanged,
    required this.onAddTime,
    required this.onRemoveTime,
    required this.onSetFirstTime,
    required this.onEditTime,
    required this.onToggleWeekday,
    required this.onAddPhase,
    required this.onRemovePhase,
    required this.onStartChanged,
    required this.onEndChanged,
    required this.onOngoingChanged,
    required this.onVisitChanged,
    required this.onSave,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController name;
  final TextEditingController notes;
  final TextEditingController pills;
  final TextEditingController interval;
  final List<PhaseDraft> phases;
  final MedicationScheduleType scheduleType;
  final DateTime startDate;
  final DateTime? endDate;
  final bool ongoing;
  final int? visitId;
  final List<int> times;
  final Set<int> weekdays;
  final int accentIndex;
  final bool saving;
  final ValueChanged<int> onAccentChanged;
  final ValueChanged<MedicationScheduleType> onScheduleTypeChanged;
  final ValueChanged<int> onAddTime;
  final ValueChanged<int> onRemoveTime;
  final ValueChanged<int> onSetFirstTime;
  final void Function(int oldMinutes, int newMinutes) onEditTime;
  final ValueChanged<int> onToggleWeekday;
  final VoidCallback onAddPhase;
  final ValueChanged<PhaseDraft> onRemovePhase;
  final ValueChanged<DateTime> onStartChanged;
  final ValueChanged<DateTime> onEndChanged;
  final ValueChanged<bool> onOngoingChanged;
  final ValueChanged<int?> onVisitChanged;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return SliverList.list(
      children: <Widget>[
        Form(
          key: formKey,
          child: Column(
            children: <Widget>[
              MedicationDetailsSection(
                name: name,
                notes: notes,
                pills: pills,
                accentIndex: accentIndex,
                onAccentChanged: onAccentChanged,
              ),
              const SizedBox(height: AppSpacing.md),
              FormSection(
                title: l10n.schedule,
                child: ScheduleFields(
                  scheduleType: scheduleType,
                  onTypeChanged: onScheduleTypeChanged,
                  times: times,
                  intervalController: interval,
                  weekdays: weekdays,
                  onAddTime: onAddTime,
                  onRemoveTime: onRemoveTime,
                  onSetFirstTime: onSetFirstTime,
                  onEditTime: onEditTime,
                  onToggleWeekday: onToggleWeekday,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              FormSection(
                title: l10n.taperPlan,
                child: TaperPlanEditor(
                  phases: phases,
                  onAdd: onAddPhase,
                  onRemove: onRemovePhase,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              MedicationDurationSection(
                startDate: startDate,
                endDate: endDate,
                ongoing: ongoing,
                visitId: visitId,
                onStartChanged: onStartChanged,
                onEndChanged: onEndChanged,
                onOngoingChanged: onOngoingChanged,
                onVisitChanged: onVisitChanged,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        PrimaryButton(
          label: l10n.saveMedication,
          icon: CupertinoIcons.checkmark,
          busy: saving,
          onPressed: saving ? null : onSave,
        ),
      ],
    );
  }
}
