import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/press_scale.dart';
import 'form_fields.dart';

/// Eight flat medication colors presented as selectable swatches.
class AccentSelector extends StatelessWidget {
  const AccentSelector({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = (constraints.maxWidth - AppSpacing.sm * 3) / 4;
        return Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: <Widget>[
            for (int index = 0; index < AccentPalette.values.length; index++)
              Semantics(
                button: true,
                selected: selectedIndex == index,
                child: PressScale(
                  scale: 0.92,
                  hapticType: HapticType.select,
                  onTap: () => onSelected(index),
                  child: LightGlass(
                    width: width,
                    height: 44,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(AppSpacing.md),
                    ),
                    tint: AccentPalette.values[index].fill,
                    tintStrength: 0.55,
                    selected: selectedIndex == index,
                    borderStart: selectedIndex == index
                        ? context.appColors.textPrimary
                        : null,
                    child: selectedIndex == index
                        ? Center(
                            child: Icon(
                              CupertinoIcons.checkmark,
                              size: 17,
                              color: AccentPalette.values[index].ink,
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Food timing shortcuts that populate the free-form notes field.
class FoodNotesField extends StatelessWidget {
  const FoodNotesField({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final List<String> options = <String>[
      l10n.beforeFood,
      l10n.afterFood,
      l10n.withFood,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (BuildContext context, TextEditingValue value, Widget? _) {
            return Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: <Widget>[
                for (final String option in options)
                  PressScale(
                    hapticType: HapticType.select,
                    scale: 0.95,
                    onTap: () {
                      controller.text = controller.text.trim() == option
                          ? ''
                          : option;
                      controller.selection = TextSelection.collapsed(
                        offset: controller.text.length,
                      );
                    },
                    child: LightGlass(
                      borderRadius: AppRadii.pillRadius,
                      padding: const EdgeInsetsDirectional.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      selected: controller.text.trim() == option,
                      tint: controller.text.trim() == option
                          ? context.appColors.primary
                          : null,
                      tintStrength: 0.42,
                      child: Text(
                        option,
                        style: context.texts.labelMedium?.copyWith(
                          color: context.appColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: AppSpacing.md),
        AppFormField(
          label: l10n.notes,
          controller: controller,
          hint: l10n.notesHint,
          maxLines: 3,
          textInputAction: TextInputAction.newline,
        ),
      ],
    );
  }
}
