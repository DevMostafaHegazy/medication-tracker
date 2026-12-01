import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/services/external_link_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shapes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/services/toast_service.dart';
import '../../../core/widgets/brand_glyphs.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/press_scale.dart';

/// Developer identity and the only two outbound links in the app.
class DeveloperCard extends StatelessWidget {
  const DeveloperCard({super.key});

  static final Uri _github = Uri.parse('https://github.com/DevMostafaHegazy');
  static final Uri _facebook = Uri.parse(
    'https://www.facebook.com/profile.php?id=61577195227674',
  );

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return Semantics(
      container: true,
      label: l10n.developer,
      child: LightGlass(
        width: double.infinity,
        borderRadius: AppShapes.cardRadius,
        padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(l10n.developer, style: context.texts.labelMedium),
                ),
                Text(
                  l10n.openSource,
                  style: context.texts.labelSmall?.copyWith(
                    color: context.appColors.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(l10n.developerName, style: context.texts.headlineSmall),
            const SizedBox(height: AppSpacing.md),
            DeveloperLinkRow(
              glyph: BrandGlyph.github,
              label: l10n.github,
              onTap: () => _open(context, _github),
            ),
            const SizedBox(height: AppSpacing.sm),
            DeveloperLinkRow(
              glyph: BrandGlyph.facebook,
              label: l10n.facebook,
              onTap: () => _open(context, _facebook),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _open(BuildContext context, Uri uri) async {
    final bool opened = await ExternalLinkService.open(uri);
    if (!opened && context.mounted) {
      toast.error(context.l10n.couldNotOpenLink);
    }
  }
}

/// One light-glass link row with a brand glyph and an external-link marker.
class DeveloperLinkRow extends StatelessWidget {
  const DeveloperLinkRow({
    super.key,
    required this.glyph,
    required this.label,
    required this.onTap,
  });

  final BrandGlyph glyph;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: Semantics(
        button: true,
        label: context.l10n.openLink(label),
        child: LightGlass(
          width: double.infinity,
          borderRadius: AppShapes.smallRadius,
          fill: context.appColors.glassRowTint,
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            children: <Widget>[
              LightGlass(
                width: 38,
                height: 38,
                borderRadius: AppShapes.smallRadius,
                selected: true,
                child: Center(
                  child: BrandGlyphIcon(
                    glyph: glyph,
                    size: 18,
                    color: context.appColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.texts.titleSmall,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Icon(
                CupertinoIcons.arrow_up_right,
                size: 15,
                color: context.appColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
