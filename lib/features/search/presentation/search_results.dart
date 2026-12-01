import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/directional_chevron.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/press_scale.dart';
import '../../../core/utils/localized_values.dart';
import '../../../domain/entities/doctor.dart';
import '../../../domain/entities/medication.dart';
import '../../../domain/entities/visit.dart';
import '../../../domain/usecases/taper_phase_resolver.dart';
import '../../medications/utils/schedule_summary.dart';
import '../providers/search_providers.dart';
import '../../../core/utils/app_date_format.dart';
import '../../../core/theme/app_shapes.dart';

/// Grouped result list for local search.
class SearchResultsSliver extends StatelessWidget {
  const SearchResultsSliver({super.key, required this.results});

  final SearchResults results;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    if (results.isEmpty) {
      return SliverToBoxAdapter(
        child: EmptyState(
          title: l10n.noSearchResultsTitle,
          body: l10n.noSearchResultsBody,
        ),
      );
    }
    final String locale = Localizations.localeOf(context).languageCode;
    return SliverPadding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppSpacing.screen,
      ),
      sliver: SliverList.list(
        children: <Widget>[
          if (results.medications.isNotEmpty) ...<Widget>[
            SectionHeader(title: l10n.searchMedications),
            for (final Medication medication in results.medications)
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  bottom: AppSpacing.sm,
                ),
                child: _ResultTile(
                  icon: CupertinoIcons.capsule,
                  title: medication.name,
                  subtitle: _medicationSubtitle(medication, l10n, locale),
                  accent: AccentPalette.at(medication.accentIndex).fill,
                  onTap: () => context.push('/medications/${medication.id}'),
                ),
              ),
          ],
          if (results.doctors.isNotEmpty) ...<Widget>[
            SectionHeader(title: l10n.searchDoctors),
            for (final Doctor doctor in results.doctors)
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  bottom: AppSpacing.sm,
                ),
                child: _ResultTile(
                  icon: CupertinoIcons.person,
                  title: doctor.name,
                  subtitle: <String>[
                    if (doctor.specialty.trim().isNotEmpty) doctor.specialty,
                    if (doctor.clinic.trim().isNotEmpty) doctor.clinic,
                  ].join(' · '),
                  onTap: () => context.push('/doctors/${doctor.id}'),
                ),
              ),
          ],
          if (results.visits.isNotEmpty) ...<Widget>[
            SectionHeader(title: l10n.searchVisits),
            for (final Visit visit in results.visits)
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  bottom: AppSpacing.sm,
                ),
                child: _ResultTile(
                  icon: CupertinoIcons.doc_text,
                  title: AppDate.date('yMMMMd', locale).format(visit.date),
                  subtitle: <String>[
                    if (results.visitDoctors[visit.doctorId] != null)
                      results.visitDoctors[visit.doctorId]!.name,
                    if (visit.reason.trim().isNotEmpty) visit.reason,
                  ].join(' · '),
                  onTap: () => context.push('/visits/${visit.id}'),
                ),
              ),
          ],
        ],
      ),
    );
  }

  static String _medicationSubtitle(
    Medication medication,
    AppLocalizations l10n,
    String locale,
  ) {
    final phase =
        TaperPhaseResolver.currentPhase(medication)?.phase ??
        (medication.phases.isEmpty ? null : medication.phases.first);
    final String dose = phase == null
        ? ''
        : isolateLtr('${formatDose(phase.dose)} ${phase.unit}');
    return <String>[
      if (dose.isNotEmpty) dose,
      scheduleSummary(medication, l10n, locale),
    ].join(' · ');
  }
}

class _ResultTile extends StatelessWidget {
  const _ResultTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.accent,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: LightGlass(
        borderRadius: AppShapes.cardRadius,
        tint: accent,
        tintStrength: 0.14,
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: <Widget>[
            LightGlass(
              width: 42,
              height: 42,
              borderRadius: AppShapes.smallRadius,
              tint: accent ?? context.appColors.sectionMidday,
              tintStrength: 0.18,
              child: Center(
                child: Icon(
                  icon,
                  size: 19,
                  color: accent ?? context.appColors.sectionMidday,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(title, style: context.texts.titleSmall),
                  if (subtitle.trim().isNotEmpty) ...<Widget>[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
    );
  }
}
