import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../theme/app_typography.dart';
import 'directional_chevron.dart';
import 'glass_sheet.dart';
import 'press_scale.dart';

/// A labeled option for [showChoiceSheet].
class SheetChoice<T> {
  const SheetChoice({
    required this.value,
    required this.title,
    this.subtitle,
    this.icon,
  });

  final T? value;
  final String title;
  final String? subtitle;
  final IconData? icon;
}

/// Presents a glass list of choices. Returns null when dismissed.
Future<SheetChoice<T>?> showChoiceSheet<T>({
  required BuildContext context,
  required String title,
  required List<SheetChoice<T>> choices,
}) {
  return showGlassSheet<SheetChoice<T>>(
    context: context,
    builder: (BuildContext sheetContext) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, style: context.texts.headlineSmall),
          const SizedBox(height: AppSpacing.md),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemCount: choices.length,
              separatorBuilder: (BuildContext context, int index) => Divider(
                height: 1,
                color: context.appColors.outline.withValues(alpha: 0.7),
              ),
              itemBuilder: (BuildContext context, int index) {
                final SheetChoice<T> choice = choices[index];
                return PressScale(
                  onTap: () =>
                      Navigator.of(sheetContext).pop<SheetChoice<T>>(choice),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      minHeight: AppSpacing.minTouch + AppSpacing.sm,
                    ),
                    child: Padding(
                      padding: const EdgeInsetsDirectional.symmetric(
                        vertical: AppSpacing.md,
                      ),
                      child: Row(
                        children: <Widget>[
                          if (choice.icon != null) ...<Widget>[
                            Icon(
                              choice.icon,
                              size: 20,
                              color: context.appColors.textSecondary,
                            ),
                            const SizedBox(width: AppSpacing.md),
                          ],
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  choice.title,
                                  style: context.texts.bodyLarge,
                                ),
                                if (choice.subtitle != null) ...<Widget>[
                                  const SizedBox(height: AppSpacing.xxs),
                                  Text(
                                    choice.subtitle!,
                                    style: context.texts.bodySmall,
                                  ),
                                ],
                              ],
                            ),
                          ),
                          DirectionalChevron(
                            size: 15,
                            color: context.appColors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      );
    },
  );
}
