import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../widgets/form_components.dart';

/// Name, free-form notes, accent, and pill count for a medication.
class MedicationDetailsSection extends StatelessWidget {
  const MedicationDetailsSection({
    super.key,
    required this.name,
    required this.notes,
    required this.pills,
    required this.accentIndex,
    required this.onAccentChanged,
  });

  final TextEditingController name;
  final TextEditingController notes;
  final TextEditingController pills;
  final int accentIndex;
  final ValueChanged<int> onAccentChanged;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return FormSection(
      title: l10n.medicationDetailsSection,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          AppFormField(
            label: l10n.medicationName,
            controller: name,
            hint: l10n.medicationNameHint,
            textInputAction: TextInputAction.next,
            validator: (String? value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.nameRequired;
              }
              return null;
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          FoodNotesField(controller: notes),
          const SizedBox(height: AppSpacing.lg),
          Text(l10n.accentColor, style: context.texts.labelMedium),
          const SizedBox(height: AppSpacing.sm),
          AccentSelector(
            selectedIndex: accentIndex,
            onSelected: onAccentChanged,
          ),
          const SizedBox(height: AppSpacing.lg),
          AppFormField(
            label: l10n.pillsRemaining,
            controller: pills,
            hint: l10n.pillsRemainingHint,
            keyboardType: TextInputType.number,
            validator: (String? value) {
              final String text = value?.trim() ?? '';
              if (text.isEmpty) return null;
              final int? count = int.tryParse(text);
              if (count == null || count < 0) return l10n.pillsInvalid;
              return null;
            },
          ),
        ],
      ),
    );
  }
}
