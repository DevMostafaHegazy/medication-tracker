import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/glass_page_scaffold.dart';
import '../../../core/theme/app_shapes.dart';
import 'developer_card.dart';
import 'settings_rows.dart';

/// App identity, source license, and third-party acknowledgements.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return GlassPageScaffold(
      title: l10n.about,
      showBack: true,
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.screen,
          ),
          sliver: SliverList.list(
            children: <Widget>[
              LightGlass(
                width: double.infinity,
                borderRadius: AppShapes.cardRadius,
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      width: 64,
                      height: 64,
                      decoration: ShapeDecoration(
                        shape: AppShapes.continuous(
                          AppRadii.card,
                          side: BorderSide(color: context.appColors.outline),
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.asset(
                        'assets/images/app_icon_1024.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(l10n.appTitle, style: context.texts.headlineSmall),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(l10n.versionLabel, style: context.texts.bodySmall),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      l10n.aboutDescription,
                      style: context.texts.bodyMedium,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(l10n.madeFor, style: context.texts.bodySmall),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      l10n.alertToneCredit,
                      style: context.texts.bodySmall?.copyWith(
                        color: context.appColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              LightGlass(
                width: double.infinity,
                borderRadius: AppShapes.cardRadius,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: SettingsActionRow(
                  icon: CupertinoIcons.exclamationmark_circle,
                  title: l10n.importantNotice,
                  subtitle: l10n.importantNoticeDescription,
                  onTap: () => context.push('/notice'),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              const DeveloperCard(),
              const SizedBox(height: AppSpacing.md),
              LightGlass(
                width: double.infinity,
                borderRadius: AppShapes.cardRadius,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Text(l10n.license, style: context.texts.titleSmall),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      l10n.licenseDescription,
                      style: context.texts.bodySmall,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    SecondaryButton(
                      label: l10n.license,
                      icon: CupertinoIcons.doc_text,
                      expand: true,
                      onPressed: () => context.push('/about/license'),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    SecondaryButton(
                      label: l10n.thirdPartyLicenses,
                      icon: CupertinoIcons.doc_on_doc,
                      expand: true,
                      onPressed: () => showLicensePage(
                        context: context,
                        applicationName: l10n.appTitle,
                        applicationVersion: l10n.versionLabel,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
        ),
      ],
    );
  }
}

/// The project's MIT license bundled as an asset.
class LicenseScreen extends StatelessWidget {
  const LicenseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return GlassPageScaffold(
      title: l10n.license,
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
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: FutureBuilder<String>(
                future: rootBundle.loadString('LICENSE'),
                builder:
                    (BuildContext context, AsyncSnapshot<String> snapshot) {
                      if (snapshot.hasData) {
                        return Directionality(
                          textDirection: TextDirection.ltr,
                          child: SelectableText(
                            snapshot.requireData,
                            style: context.texts.bodySmall?.copyWith(
                              color: context.appColors.textPrimary,
                              height: 1.6,
                            ),
                          ),
                        );
                      }
                      if (snapshot.hasError) {
                        return Text(l10n.errorGeneric);
                      }
                      return const SizedBox.shrink();
                    },
              ),
            ),
          ),
        ),
      ],
    );
  }
}
