import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_buttons.dart';

/// Shared read-only notice copy used by first launch and Settings > About.
class NoticeContent extends StatelessWidget {
  const NoticeContent({super.key, this.showTitle = true, this.titleStyle});

  final bool showTitle;
  final TextStyle? titleStyle;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final TextStyle? paragraph = context.texts.bodyLarge?.copyWith(
      color: context.appColors.textPrimary,
      fontSize: 18,
      height: 1.55,
    );
    final List<String> paragraphs = <String>[
      l10n.noticeBody1,
      l10n.noticeBody2,
      l10n.noticeBody3,
      l10n.noticeBody4,
      l10n.noticeBody5,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (showTitle) ...<Widget>[
          Text(
            l10n.noticeTitle,
            style:
                titleStyle ??
                context.texts.displayMedium?.copyWith(
                  color: context.appColors.textPrimary,
                ),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
        for (int index = 0; index < paragraphs.length; index++) ...<Widget>[
          if (index > 0) const SizedBox(height: AppSpacing.lg),
          Text(paragraphs[index], style: paragraph),
        ],
      ],
    );
  }
}

/// The one required acceptance action for the current notice version.
class NoticeAcceptButton extends StatelessWidget {
  const NoticeAcceptButton({
    super.key,
    required this.onPressed,
    required this.busy,
  });

  final VoidCallback? onPressed;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        PrimaryButton(
          label: context.l10n.noticeAccept,
          icon: CupertinoIcons.checkmark,
          busy: busy,
          onPressed: onPressed,
        ),
      ],
    );
  }
}
