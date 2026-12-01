import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/directional_chevron.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shapes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/localized_values.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/press_scale.dart';
import '../../../domain/entities/doctor.dart';

/// Light-glass doctor row with a tinted initials avatar.
class DoctorCard extends StatelessWidget {
  const DoctorCard({
    super.key,
    required this.doctor,
    required this.onTap,
    this.heroTag,
  });

  final Doctor doctor;
  final VoidCallback onTap;
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final Widget card = PressScale(
      onTap: onTap,
      child: LightGlass(
        borderRadius: AppShapes.cardRadius,
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: <Widget>[
            InitialsAvatar(initials: doctor.initials, size: 50),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    doctor.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.texts.titleMedium,
                  ),
                  if (doctor.specialty.trim().isNotEmpty) ...<Widget>[
                    const SizedBox(height: 2),
                    Text(
                      doctor.specialty,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.texts.bodySmall,
                    ),
                  ],
                  if (doctor.clinic.trim().isNotEmpty) ...<Widget>[
                    const SizedBox(height: 2),
                    Text(
                      doctor.clinic,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.texts.labelSmall,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            DirectionalChevron(size: 16, color: colors.textSecondary),
          ],
        ),
      ),
    );
    if (heroTag == null) return card;
    return Hero(tag: heroTag!, child: card);
  }
}

/// Simple light-glass visit row shared by Records and doctor details.
class VisitRowCard extends StatelessWidget {
  const VisitRowCard({
    super.key,
    required this.date,
    required this.doctorName,
    required this.reason,
    required this.photoCount,
    required this.onTap,
  });

  final String date;
  final String doctorName;
  final String reason;
  final int photoCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    return PressScale(
      onTap: onTap,
      child: LightGlass(
        borderRadius: AppShapes.cardRadius,
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            LightGlass(
              width: 44,
              height: 44,
              borderRadius: AppShapes.smallRadius,
              tint: colors.sectionMidday,
              tintStrength: 0.18,
              child: Center(
                child: Icon(
                  CupertinoIcons.doc_text,
                  size: 20,
                  color: colors.sectionMidday,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(date, style: context.texts.titleSmall),
                      ),
                      if (photoCount > 0)
                        AppChip(
                          label: context.l10n.photoCount(
                            localizedCount(context, photoCount),
                          ),
                          icon: CupertinoIcons.photo,
                          dense: true,
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(doctorName, style: context.texts.bodySmall),
                  if (reason.trim().isNotEmpty) ...<Widget>[
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      reason,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.texts.bodyMedium?.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
