import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/app_pickers.dart';
import '../../../core/widgets/glass_segmented_control.dart';
import '../../../domain/entities/medication.dart';
import 'schedule_chips.dart';
import 'form_components.dart';
import '../../../core/utils/app_date_format.dart';

/// Schedule type, time picker, and weekday selector for the medication form.
class ScheduleFields extends StatelessWidget {
  const ScheduleFields({
    super.key,
    required this.scheduleType,
    required this.onTypeChanged,
    required this.times,
    required this.intervalController,
    required this.weekdays,
    required this.onAddTime,
    required this.onRemoveTime,
    required this.onSetFirstTime,
    required this.onEditTime,
    required this.onToggleWeekday,
  });

  final MedicationScheduleType scheduleType;
  final ValueChanged<MedicationScheduleType> onTypeChanged;
  final List<int> times;
  final TextEditingController intervalController;
  final Set<int> weekdays;
  final ValueChanged<int> onAddTime;
  final ValueChanged<int> onRemoveTime;
  final ValueChanged<int> onSetFirstTime;
  final void Function(int oldMinutes, int newMinutes) onEditTime;
  final ValueChanged<int> onToggleWeekday;

  Future<void> _pickEditTime(BuildContext context, int current) async {
    final TimeOfDay? picked = await showAppTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current ~/ 60, minute: current % 60),
    );
    if (picked == null) return;
    onEditTime(current, picked.hour * 60 + picked.minute);
  }

  Future<void> _pickTime(
    BuildContext context, {
    required bool replaceFirst,
  }) async {
    final int initial = times.isEmpty ? 8 * 60 : times.first;
    final TimeOfDay? picked = await showAppTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: initial ~/ 60, minute: initial % 60),
    );
    if (picked == null) return;
    final int minutes = picked.hour * 60 + picked.minute;
    if (replaceFirst) {
      onSetFirstTime(minutes);
    } else {
      onAddTime(minutes);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final String locale = Localizations.localeOf(context).languageCode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        GlassSegmentedControl(
          labels: <String>[
            l10n.fixedTimes,
            l10n.everyXHours,
            l10n.specificDays,
          ],
          selectedIndex: scheduleType.index,
          onChanged: (int index) {
            onTypeChanged(MedicationScheduleType.values[index]);
          },
        ),
        const SizedBox(height: AppSpacing.md),
        Text(switch (scheduleType) {
          MedicationScheduleType.fixed => l10n.scheduleHelpFixed,
          MedicationScheduleType.interval => l10n.scheduleHelpInterval,
          MedicationScheduleType.weekly => l10n.scheduleHelpWeekly,
        }, style: context.texts.bodySmall),
        const SizedBox(height: AppSpacing.lg),
        if (scheduleType == MedicationScheduleType.interval) ...<Widget>[
          AppFormField(
            label: l10n.intervalHours,
            controller: intervalController,
            keyboardType: TextInputType.number,
            validator: (String? value) {
              final int? hours = int.tryParse(value?.trim() ?? '');
              if (hours == null || hours < 1 || hours > 24) {
                return l10n.intervalInvalid;
              }
              return null;
            },
          ),
          const SizedBox(height: AppSpacing.md),
          FormPickerField(
            label: l10n.firstDoseTime,
            value: _timeText(times, locale),
            icon: CupertinoIcons.clock,
            onTap: () => _pickTime(context, replaceFirst: true),
          ),
        ] else ...<Widget>[
          if (scheduleType == MedicationScheduleType.weekly) ...<Widget>[
            Text(l10n.daysOfWeek, style: context.texts.labelMedium),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: <Widget>[
                for (int day = DateTime.monday; day <= DateTime.sunday; day++)
                  ScheduleDayChip(
                    label: _dayLabel(l10n, day),
                    selected: weekdays.contains(day),
                    onTap: () => onToggleWeekday(day),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
          Text(l10n.times, style: context.texts.labelMedium),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: <Widget>[
              for (final int minutes in times)
                ScheduleTimeChip(
                  minutes: minutes,
                  locale: locale,
                  onEdit: () => _pickEditTime(context, minutes),
                  onRemove: times.length == 1
                      ? null
                      : () => onRemoveTime(minutes),
                ),
              SecondaryButton(
                label: l10n.addTime,
                icon: CupertinoIcons.add,
                onPressed: () => _pickTime(context, replaceFirst: false),
              ),
            ],
          ),
          if (times.isEmpty) ...<Widget>[
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.timesRequired,
              style: context.texts.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ],
        ],
      ],
    );
  }

  static String _timeText(List<int> times, String locale) {
    if (times.isEmpty) return '';
    return AppDate.date(
      'jm',
      locale,
    ).format(DateTime(2024, 1, 1, times.first ~/ 60, times.first % 60));
  }

  static String _dayLabel(AppLocalizations l10n, int day) {
    return switch (day) {
      DateTime.monday => l10n.mondayShort,
      DateTime.tuesday => l10n.tuesdayShort,
      DateTime.wednesday => l10n.wednesdayShort,
      DateTime.thursday => l10n.thursdayShort,
      DateTime.friday => l10n.fridayShort,
      DateTime.saturday => l10n.saturdayShort,
      _ => l10n.sundayShort,
    };
  }
}
