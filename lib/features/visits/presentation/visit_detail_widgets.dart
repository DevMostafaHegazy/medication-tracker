import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/directional_chevron.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/press_scale.dart';
import '../../../domain/entities/doctor.dart';
import '../../../domain/entities/visit.dart';
import '../../../core/utils/app_date_format.dart';
import '../../../core/theme/app_shapes.dart';

/// Doctor and date header for a visit.
class VisitHeader extends StatelessWidget {
  const VisitHeader({
    super.key,
    required this.visit,
    required this.doctor,
    required this.locale,
  });

  final Visit visit;
  final Doctor? doctor;
  final String locale;

  @override
  Widget build(BuildContext context) {
    return LightGlass(
      borderRadius: AppShapes.cardRadius,
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            AppDate.date('yMMMMEEEEd', locale).format(visit.date),
            style: context.texts.headlineSmall,
          ),
          const SizedBox(height: AppSpacing.md),
          PressScale(
            onTap: doctor == null
                ? null
                : () => context.push('/doctors/${doctor!.id}'),
            child: Row(
              children: <Widget>[
                InitialsAvatar(initials: doctor?.initials ?? '', size: 42),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        doctor?.name ?? context.l10n.noDoctorsTitle,
                        style: context.texts.titleSmall,
                      ),
                      if (doctor != null && doctor!.specialty.trim().isNotEmpty)
                        Text(doctor!.specialty, style: context.texts.bodySmall),
                    ],
                  ),
                ),
                if (doctor != null)
                  DirectionalChevron(
                    size: 16,
                    color: context.appColors.textSecondary,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Read-only next-appointment summary.
class NextVisitCard extends StatelessWidget {
  const NextVisitCard({super.key, required this.visit, required this.locale});

  final Visit visit;
  final String locale;

  @override
  Widget build(BuildContext context) {
    return VisitSection(
      title: context.l10n.nextVisitDate,
      child: Row(
        children: <Widget>[
          Icon(
            CupertinoIcons.calendar_badge_plus,
            size: 17,
            color: context.appColors.textSecondary,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              visit.nextVisitDate == null
                  ? context.l10n.noNextVisit
                  : AppDate.date('yMMMMd', locale).format(visit.nextVisitDate!),
              style: context.texts.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

/// Prominent reminder when the next visit is imminent.
class NextVisitNotice extends StatelessWidget {
  const NextVisitNotice({
    super.key,
    required this.text,
    required this.tomorrow,
  });

  final String text;
  final bool tomorrow;

  @override
  Widget build(BuildContext context) {
    return LightGlass(
      borderRadius: AppShapes.cardRadius,
      tint: context.appColors.upcoming,
      tintStrength: 0.22,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: <Widget>[
          Icon(
            CupertinoIcons.calendar,
            size: 17,
            color: context.appColors.onUpcoming,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              tomorrow
                  ? context.l10n.visitTomorrow
                  : context.l10n.visitUpcoming(text),
              style: context.texts.bodySmall?.copyWith(
                color: context.appColors.onUpcoming,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Solid information section used on a visit.
class VisitSection extends StatelessWidget {
  const VisitSection({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LightGlass(
      width: double.infinity,
      borderRadius: AppShapes.cardRadius,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, style: context.texts.titleSmall),
          const SizedBox(height: AppSpacing.sm),
          child,
        ],
      ),
    );
  }
}
