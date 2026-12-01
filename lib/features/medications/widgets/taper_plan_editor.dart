import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/localized_values.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/choice_sheet.dart';
import '../../../core/widgets/press_scale.dart';
import '../../../domain/entities/medication.dart';
import 'form_components.dart';
import '../../../core/theme/app_shapes.dart';

/// Mutable controllers for one taper phase while editing.
class PhaseDraft {
  PhaseDraft({int? key, MedicationPhase? phase})
    : key = key ?? DateTime.now().microsecondsSinceEpoch,
      dose = TextEditingController(
        text: phase == null ? '' : formatNumber(phase.dose),
      ),
      duration = TextEditingController(
        text: phase?.durationDays?.toString() ?? '',
      ),
      unit = phase?.unit ?? 'mg';

  final int key;
  final TextEditingController dose;
  final TextEditingController duration;
  String unit;

  MedicationPhase? read() {
    final double? amount = double.tryParse(dose.text.trim());
    final int? days = int.tryParse(duration.text.trim());
    if (amount == null) return null;
    return MedicationPhase(dose: amount, unit: unit, durationDays: days);
  }

  void dispose() {
    dose.dispose();
    duration.dispose();
  }

  static String formatNumber(double value) {
    return value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toStringAsFixed(1);
  }
}

/// Ordered phase editor used for both steady doses and taper plans.
class TaperPlanEditor extends StatefulWidget {
  const TaperPlanEditor({
    super.key,
    required this.phases,
    required this.onAdd,
    required this.onRemove,
  });

  final List<PhaseDraft> phases;
  final VoidCallback onAdd;
  final ValueChanged<PhaseDraft> onRemove;

  @override
  State<TaperPlanEditor> createState() => _TaperPlanEditorState();
}

class _TaperPlanEditorState extends State<TaperPlanEditor> {
  static const List<String> _units = <String>[
    'mg',
    'mcg',
    'g',
    'ml',
    'IU',
    '%',
  ];

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColors colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        for (int index = 0; index < widget.phases.length; index++) ...<Widget>[
          _PhaseCard(
            index: index,
            draft: widget.phases[index],
            units: _units,
            isLast: index == widget.phases.length - 1,
            onRemove: widget.phases.length == 1
                ? null
                : () => widget.onRemove(widget.phases[index]),
            onUnitChanged: (String unit) {
              setState(() => widget.phases[index].unit = unit);
            },
          ),
          if (index != widget.phases.length - 1)
            const SizedBox(height: AppSpacing.md),
        ],
        const SizedBox(height: AppSpacing.md),
        SecondaryButton(
          label: l10n.addPhase,
          icon: CupertinoIcons.add,
          onPressed: widget.onAdd,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.taperPlanDescription,
          style: context.texts.bodySmall?.copyWith(color: colors.textSecondary),
        ),
      ],
    );
  }
}

class _PhaseCard extends StatelessWidget {
  const _PhaseCard({
    required this.index,
    required this.draft,
    required this.units,
    required this.isLast,
    required this.onRemove,
    required this.onUnitChanged,
  });

  final int index;
  final PhaseDraft draft;
  final List<String> units;
  final bool isLast;
  final VoidCallback? onRemove;
  final ValueChanged<String> onUnitChanged;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColors colors = context.appColors;
    return LightGlass(
      borderRadius: AppShapes.cardRadius,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  l10n.phase(localizedCount(context, index + 1)),
                  style: context.texts.titleSmall,
                ),
              ),
              if (onRemove != null)
                AppIconButton(
                  icon: CupertinoIcons.xmark,
                  tooltip: l10n.removePhase,
                  size: 17,
                  onPressed: onRemove,
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Expanded(
                child: AppFormField(
                  label: l10n.dose,
                  controller: draft.dose,
                  hint: '0',
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: (String? value) {
                    final double? dose = double.tryParse(value?.trim() ?? '');
                    if (dose == null || dose <= 0) return l10n.doseInvalid;
                    return null;
                  },
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(l10n.unit, style: context.texts.labelMedium),
                  const SizedBox(height: AppSpacing.sm),
                  PressScale(
                    onTap: () async {
                      final SheetChoice<String>? choice =
                          await showChoiceSheet<String>(
                            context: context,
                            title: l10n.unit,
                            choices: <SheetChoice<String>>[
                              for (final String unit in units)
                                SheetChoice<String>(value: unit, title: unit),
                            ],
                          );
                      if (!context.mounted) return;
                      if (choice?.value != null) {
                        onUnitChanged(choice!.value!);
                      }
                    },
                    child: LightGlass(
                      height: 52,
                      constraints: const BoxConstraints(minWidth: 92),
                      borderRadius: AppRadii.pillRadius,
                      padding: const EdgeInsetsDirectional.only(
                        start: AppSpacing.lg,
                        end: AppSpacing.md,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(draft.unit, style: context.texts.labelLarge),
                          const SizedBox(width: AppSpacing.xs),
                          Icon(
                            CupertinoIcons.chevron_down,
                            size: 14,
                            color: colors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          AppFormField(
            label: l10n.durationDays,
            controller: draft.duration,
            hint: isLast ? l10n.ongoing : '14',
            keyboardType: TextInputType.number,
            validator: (String? value) {
              final String text = value?.trim() ?? '';
              if (text.isEmpty) {
                if (isLast) return null;
                return l10n.durationInvalid;
              }
              final int? days = int.tryParse(text);
              if (days == null || days <= 0) return l10n.durationInvalid;
              return null;
            },
          ),
          if (isLast) ...<Widget>[
            const SizedBox(height: AppSpacing.xs),
            Text(l10n.phaseOngoingDescription, style: context.texts.bodySmall),
          ],
        ],
      ),
    );
  }
}
