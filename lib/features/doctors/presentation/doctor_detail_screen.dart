import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/content_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/utils/localized_values.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glass_page_scaffold.dart';
import '../../../core/widgets/glass_sheet.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../domain/entities/doctor.dart';
import '../../../domain/repositories/doctor_repository.dart';
import '../../../domain/entities/medication.dart';
import '../../../domain/entities/visit.dart';
import '../../medications/widgets/medication_card.dart';
import '../providers/doctor_actions.dart';
import 'doctor_detail_widgets.dart';
import '../widgets/doctor_card.dart';
import '../../../core/utils/app_date_format.dart';
import '../../../core/services/toast_service.dart';

/// Doctor profile with their visits and all prescribed medications.
class DoctorDetailScreen extends ConsumerWidget {
  const DoctorDetailScreen({super.key, required this.doctorId, this.heroTag});

  final int doctorId;
  final String? heroTag;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    final AsyncValue<Doctor?> doctorAsync = ref.watch(doctorProvider(doctorId));
    if (!doctorAsync.hasValue) {
      return GlassPageScaffold(
        title: l10n.doctorDetailsTitle,
        showBack: true,
        slivers: <Widget>[
          if (doctorAsync.hasError)
            SliverToBoxAdapter(
              child: EmptyState(
                title: l10n.errorGeneric,
                body: l10n.errorGeneric,
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.all(AppSpacing.screen),
              sliver: const SliverToBoxAdapter(child: SkeletonList()),
            ),
        ],
      );
    }
    final Doctor? doctor = doctorAsync.requireValue;
    if (doctor == null) {
      return GlassPageScaffold(
        title: l10n.doctorDetailsTitle,
        showBack: true,
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: EmptyState(
              title: l10n.errorNotFound,
              body: l10n.errorGeneric,
            ),
          ),
        ],
      );
    }
    final List<Visit> allVisits =
        ref.watch(visitsProvider).value ?? const <Visit>[];
    final List<Medication> allMeds =
        ref.watch(medicationsProvider).value ?? const <Medication>[];
    final List<Visit> visits = allVisits
        .where((Visit visit) => visit.doctorId == doctorId)
        .toList();
    final Set<int> visitIds = visits.map((Visit visit) => visit.id!).toSet();
    final List<Medication> medications = allMeds
        .where(
          (Medication medication) =>
              medication.visitId != null &&
              visitIds.contains(medication.visitId),
        )
        .toList();
    final String locale = Localizations.localeOf(context).languageCode;
    return GlassPageScaffold(
      title: doctor.name,
      showBack: true,
      actions: <Widget>[
        AppIconButton(
          icon: CupertinoIcons.pencil,
          glass: true,
          tooltip: l10n.edit,
          onPressed: () => context.push('/doctors/${doctor.id}/edit'),
        ),
      ],
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.screen,
          ),
          sliver: SliverList.list(
            children: <Widget>[
              if (heroTag == null)
                DoctorHeader(doctor: doctor)
              else
                Hero(
                  tag: heroTag!,
                  child: DoctorHeader(doctor: doctor),
                ),
              const SizedBox(height: AppSpacing.xl),
              DoctorInformation(doctor: doctor),
              const SizedBox(height: AppSpacing.xl),
              DoctorSectionHeader(
                title: l10n.visits,
                trailing: Text(
                  localizedCount(context, visits.length),
                  style: context.texts.labelMedium,
                ),
              ),
              if (visits.isEmpty)
                DoctorEmptyLine(title: l10n.noVisits, body: l10n.noVisitsBody)
              else
                for (final Visit visit in visits)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      bottom: AppSpacing.md,
                    ),
                    child: VisitRowCard(
                      date: AppDate.date('yMMMMd', locale).format(visit.date),
                      doctorName: doctor.name,
                      reason: visit.reason,
                      photoCount: visit.photos.length,
                      onTap: () => context.push('/visits/${visit.id}'),
                    ),
                  ),
              const SizedBox(height: AppSpacing.xl),
              DoctorSectionHeader(
                title: l10n.prescribedMedications,
                trailing: Text(
                  localizedCount(context, medications.length),
                  style: context.texts.labelMedium,
                ),
              ),
              if (medications.isEmpty)
                DoctorEmptyLine(
                  title: l10n.noMedications,
                  body: l10n.noMedicationsBody,
                )
              else
                for (final Medication medication in medications)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      bottom: AppSpacing.md,
                    ),
                    child: MedicationCard(
                      medication: medication,
                      showStatus: true,
                      onTap: () =>
                          context.push('/medications/${medication.id}'),
                    ),
                  ),
              const SizedBox(height: AppSpacing.xl),
              TextAction(
                label: l10n.deleteDoctor,
                color: Theme.of(context).colorScheme.error,
                onPressed: () => _delete(context, ref, l10n, doctor),
              ),
              const SizedBox(height: AppSpacing.xxxl),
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
    Doctor doctor,
  ) async {
    final bool confirmed = await showGlassConfirmDialog(
      context: context,
      title: l10n.deleteDoctor,
      message: l10n.deleteDoctorBody,
      cancelLabel: l10n.cancel,
      confirmLabel: l10n.delete,
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    try {
      await ref.read(doctorActionsProvider).delete(doctor.id!);
      if (context.mounted) context.pop();
    } on DoctorInUseException {
      if (!context.mounted) return;
      toast.error(l10n.deleteDoctorBody);
    } on Exception {
      if (!context.mounted) return;
      toast.error(l10n.errorGeneric);
    }
  }
}
