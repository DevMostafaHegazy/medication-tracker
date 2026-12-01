import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/content_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/localized_values.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/glass_page_scaffold.dart';
import '../../../core/widgets/glass_sheet.dart';
import '../../../domain/entities/doctor.dart';
import '../../../domain/entities/medication.dart';
import '../../../domain/entities/visit.dart';
import '../../../domain/usecases/taper_phase_resolver.dart';
import '../providers/medication_actions.dart';
import '../utils/schedule_summary.dart';
import '../widgets/taper_timeline.dart';
import 'medication_detail_actions.dart';
import 'medication_detail_widgets.dart';
import 'medication_hero_header.dart';
import '../../../core/utils/app_date_format.dart';
import '../../../core/services/toast_service.dart';
import '../../../core/time/clock.dart';

/// Scrollable medication profile and timeline.
class MedicationDetailsView extends ConsumerWidget {
  const MedicationDetailsView({
    super.key,
    required this.medication,
    this.heroTag,
  });

  final Medication medication;
  final String? heroTag;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    final List<Visit> visits = ref.watch(visitsProvider).value ?? <Visit>[];
    final List<Doctor> doctors = ref.watch(doctorsProvider).value ?? <Doctor>[];
    final Visit? visit = firstOrNull(
      visits.where((Visit visit) => visit.id == medication.visitId),
    );
    final Doctor? doctor = visit == null
        ? null
        : firstOrNull(
            doctors.where((Doctor doctor) => doctor.id == visit.doctorId),
          );
    final AccentColor accent = AccentPalette.at(medication.accentIndex);
    final DateTime now = ref.watch(clockProvider)();
    final DatedPhase? current = TaperPhaseResolver.currentPhase(
      medication,
      now: now,
    );
    final String locale = Localizations.localeOf(context).languageCode;

    return GlassPageScaffold(
      title: medication.name,
      showBack: true,
      actions: <Widget>[
        AppIconButton(
          icon: CupertinoIcons.pencil,
          glass: true,
          tooltip: l10n.edit,
          onPressed: () => context.push('/medications/${medication.id}/edit'),
        ),
      ],
      slivers: <Widget>[
        SliverToBoxAdapter(
          child: heroTag == null
              ? MedicationHeroHeader(
                  medication: medication,
                  accent: accent,
                  current: current,
                )
              : Hero(
                  tag: heroTag!,
                  child: MedicationHeroHeader(
                    medication: medication,
                    accent: accent,
                    current: current,
                  ),
                ),
        ),
        SliverPadding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.screen,
          ),
          sliver: SliverList.list(
            children: <Widget>[
              const SizedBox(height: AppSpacing.lg),
              if (medication.status != MedicationStatus.active) ...<Widget>[
                const SizedBox(height: AppSpacing.md),
                MedicationNotice(
                  text: medication.status == MedicationStatus.paused
                      ? l10n.phaseTimelineInactive
                      : l10n.phaseTimelineInactive,
                  icon: CupertinoIcons.pause_circle,
                ),
              ],
              const SizedBox(height: AppSpacing.xl),
              MedicationFactsGrid(
                medication: medication,
                current: current,
                accent: accent,
              ),
              if (medication.isTaper) ...<Widget>[
                const SizedBox(height: AppSpacing.xl),
                MedicationInfoSection(
                  title: l10n.taperTimeline,
                  child: TaperTimeline(
                    medication: medication,
                    accent: accent,
                    now: now,
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.xl),
              MedicationInfoSection(
                title: l10n.medicationDetailsTitle,
                child: Column(
                  children: <Widget>[
                    MedicationDetailRow(
                      icon: CupertinoIcons.clock,
                      label: l10n.schedule,
                      value: scheduleSummary(medication, l10n, locale),
                    ),
                    MedicationDetailRow(
                      icon: CupertinoIcons.calendar,
                      label: l10n.startDate,
                      value: AppDate.date(
                        'yMMMMd',
                        locale,
                      ).format(medication.startDate),
                    ),
                    MedicationDetailRow(
                      icon: CupertinoIcons.calendar_badge_minus,
                      label: l10n.endDate,
                      value: medication.endDate == null
                          ? l10n.ongoing
                          : AppDate.date(
                              'yMMMMd',
                              locale,
                            ).format(medication.endDate!),
                    ),
                    MedicationDetailRow(
                      icon: CupertinoIcons.text_alignleft,
                      label: l10n.notes,
                      value: medication.notes.trim().isEmpty
                          ? l10n.noNotes
                          : medication.notes.trim(),
                    ),
                    MedicationDetailRow(
                      icon: CupertinoIcons.capsule,
                      label: l10n.pillsRemaining,
                      value: medication.pillsRemaining == null
                          ? l10n.noPillsTracked
                          : l10n.pillsLeft(
                              localizedCount(
                                context,
                                medication.pillsRemaining!,
                              ),
                            ),
                    ),
                    if (visit != null)
                      MedicationDetailRow(
                        icon: CupertinoIcons.person,
                        label: l10n.prescribedBy,
                        value: doctor?.name ?? l10n.noDoctorsTitle,
                        onTap: () => context.push('/visits/${visit.id}'),
                      ),
                    if (visit != null)
                      MedicationDetailRow(
                        icon: CupertinoIcons.doc_text,
                        label: l10n.linkedVisit,
                        value: l10n.prescribedOn(
                          AppDate.date('yMMMMd', locale).format(visit.date),
                        ),
                        onTap: () => context.push('/visits/${visit.id}'),
                      )
                    else
                      MedicationDetailRow(
                        icon: CupertinoIcons.doc_text,
                        label: l10n.linkedVisit,
                        value: l10n.unlinkVisit,
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              MedicationDetailActions(medication: medication),
              const SizedBox(height: AppSpacing.sm),
              TextAction(
                label: l10n.deleteMedication,
                color: Theme.of(context).colorScheme.error,
                onPressed: () => _delete(context, ref, l10n),
              ),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final bool confirmed = await showGlassConfirmDialog(
      context: context,
      title: l10n.deleteMedication,
      message: l10n.deleteMedicationBody,
      cancelLabel: l10n.cancel,
      confirmLabel: l10n.delete,
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    try {
      await ref.read(medicationActionsProvider).delete(medication.id!);
    } on Exception {
      if (context.mounted) {
        toast.error(l10n.errorGeneric);
      }
      return;
    }
    if (context.mounted) {
      final String deleted = l10n.medicationDeleted;
      context.pop();
      toast.success(deleted);
    }
  }
}

T? firstOrNull<T>(Iterable<T> items) {
  for (final T item in items) {
    return item;
  }
  return null;
}
