import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shapes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/app_date_format.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/glass_page_scaffold.dart';
import '../../settings/providers/settings_controller.dart';
import 'notice_content.dart';

/// Read-only copy of the accepted notice, reachable from Settings > About.
class NoticeScreen extends ConsumerWidget {
  const NoticeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    final DateTime? acceptedAt = ref.watch(
      settingsControllerProvider.select(
        (settings) => settings.noticeAcceptedAt,
      ),
    );
    final String language = Localizations.localeOf(context).languageCode;
    final String? acceptedDate = acceptedAt == null
        ? null
        : AppDate.date('yMMMMd', language).format(acceptedAt);
    return GlassPageScaffold(
      title: l10n.importantNotice,
      showBack: true,
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.screen,
          ),
          sliver: SliverToBoxAdapter(
            child: LightGlass(
              width: double.infinity,
              borderRadius: AppShapes.cardRadius,
              padding: const EdgeInsetsDirectional.all(AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  const NoticeContent(),
                  if (acceptedDate != null) ...<Widget>[
                    const SizedBox(height: AppSpacing.xl),
                    Row(
                      children: <Widget>[
                        Icon(
                          CupertinoIcons.checkmark_seal,
                          size: 18,
                          color: context.appColors.textSecondary,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            l10n.noticeAcceptedOn(acceptedDate),
                            style: context.texts.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),
      ],
    );
  }
}
