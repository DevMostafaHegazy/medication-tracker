import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/app_tokens.dart';
import '../theme/app_typography.dart';
import 'app_buttons.dart';
import 'pill_3d.dart';

/// Empty state with the drawn 3D pill and one clear next action.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    required this.body,
    this.actionLabel,
    this.onAction,
    this.compact = false,
  });

  final String title;
  final String body;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: compact ? AppSpacing.xl : AppSpacing.xxl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Pill3D(width: compact ? 34 : 44, showShadow: compact ? false : true),
          SizedBox(height: compact ? AppSpacing.lg : AppSpacing.xl),
          Text(
            title,
            textAlign: TextAlign.center,
            style: context.texts.titleLarge,
          ),
          const SizedBox(height: AppSpacing.sm),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: Text(
              body,
              textAlign: TextAlign.center,
              style: context.texts.bodyMedium,
            ),
          ),
          if (actionLabel != null && onAction != null) ...<Widget>[
            const SizedBox(height: AppSpacing.xl),
            SecondaryButton(
              label: actionLabel!,
              icon: CupertinoIcons.add,
              onPressed: onAction,
            ),
          ],
        ],
      ),
    );
  }
}
