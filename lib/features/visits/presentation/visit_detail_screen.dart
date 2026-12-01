import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/content_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glass_page_scaffold.dart';
import '../../../core/widgets/glass_sheet.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../domain/entities/doctor.dart';
import '../../../domain/entities/medication.dart';
import '../../../domain/entities/visit.dart';
import '../../medications/widgets/medication_card.dart';
import '../providers/visit_actions.dart';
import 'visit_detail_widgets.dart';
import '../widgets/photo_viewer.dart';
import '../../../core/utils/app_date_format.dart';
import '../../../core/services/toast_service.dart';

/// Complete visit record with photos, clinical notes, and linked medications.
class VisitDetailScreen extends ConsumerWidget {
  const VisitDetailScreen({super.key, required this.visitId});

  final int visitId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    final AsyncValue<Visit?> async = ref.watch(visitProvider(visitId));
    if (!async.hasValue) {
      return GlassPageScaffold(
        title: l10n.visitDetailsTitle,
        showBack: true,
        slivers: <Widget>[
          if (async.hasError)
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
    final Visit? visit = async.requireValue;
    if (visit == null) {
      return GlassPageScaffold(
        title: l10n.visitDetailsTitle,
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
    final Doctor? doctor = _firstOrNull(
      (ref.watch(doctorsProvider).value ?? const <Doctor>[]).where(
        (Doctor doctor) => doctor.id == visit.doctorId,
      ),
    );
    final List<Medication> medications =
        (ref.watch(medicationsProvider).value ?? const <Medication>[])
            .where((Medication medication) => medication.visitId == visitId)
            .toList();
    final String locale = Localizations.localeOf(context).languageCode;
    final bool nextSoon =
        visit.nextVisitDate != null &&
        visit.nextVisitDate!.difference(DateTime.now()).inDays <= 1 &&
        !visit.nextVisitDate!.isBefore(DateTime.now());
    final DateTime now = DateTime.now();
    final DateTime? next = visit.nextVisitDate;
    final bool isTomorrow =
        next != null &&
        DateTime(next.year, next.month, next.day) ==
            DateTime(now.year, now.month, now.day).add(const Duration(days: 1));

    return GlassPageScaffold(
      title: l10n.visitDetailsTitle,
      showBack: true,
      actions: <Widget>[
        AppIconButton(
          icon: CupertinoIcons.pencil,
          glass: true,
          tooltip: l10n.edit,
          onPressed: () => context.push('/visits/${visit.id}/edit'),
        ),
      ],
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.screen,
          ),
          sliver: SliverList.list(
            children: <Widget>[
              VisitHeader(visit: visit, doctor: doctor, locale: locale),
              if (nextSoon) ...<Widget>[
                const SizedBox(height: AppSpacing.md),
                NextVisitNotice(
                  text: AppDate.date(
                    'yMMMMd',
                    locale,
                  ).format(visit.nextVisitDate!),
                  tomorrow: isTomorrow,
                ),
              ],
              const SizedBox(height: AppSpacing.xl),
              VisitSection(
                title: l10n.visitReason,
                child: Text(
                  visit.reason.trim().isEmpty ? l10n.noNotes : visit.reason,
                  style: context.texts.bodyLarge,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              VisitSection(
                title: l10n.visitNotes,
                child: Text(
                  visit.notes.trim().isEmpty ? l10n.noNotes : visit.notes,
                  style: context.texts.bodyMedium,
                ),
              ),
              if (visit.photos.isNotEmpty) ...<Widget>[
                const SizedBox(height: AppSpacing.md),
                VisitSection(
                  title: l10n.prescriptionPhotos,
                  child: PrescriptionPhotoGrid(
                    paths: visit.photos.map((photo) => photo.path).toList(),
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              NextVisitCard(visit: visit, locale: locale),
              const SizedBox(height: AppSpacing.xl),
              Text(
                l10n.prescribedMedications,
                style: context.texts.titleMedium,
              ),
              const SizedBox(height: AppSpacing.md),
              SecondaryButton(
                label: l10n.prescribeMedication,
                icon: CupertinoIcons.add,
                expand: true,
                onPressed: () =>
                    context.push('/medications/new?visitId=${visit.id}'),
              ),
              const SizedBox(height: AppSpacing.md),
              if (medications.isEmpty)
                VisitSection(
                  title: l10n.noMedications,
                  child: Text(
                    l10n.noMedicationsBody,
                    style: context.texts.bodySmall,
                  ),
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
                label: l10n.deleteVisit,
                color: Theme.of(context).colorScheme.error,
                onPressed: () => _delete(context, ref, l10n, visit),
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
    Visit visit,
  ) async {
    final bool confirmed = await showGlassConfirmDialog(
      context: context,
      title: l10n.deleteVisit,
      message: l10n.deleteVisitBody,
      cancelLabel: l10n.cancel,
      confirmLabel: l10n.delete,
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    try {
      await ref.read(visitActionsProvider).delete(visit.id!);
    } on Exception {
      if (context.mounted) {
        toast.error(l10n.errorGeneric);
      }
      return;
    }
    if (context.mounted) context.pop();
  }
}

T? _firstOrNull<T>(Iterable<T> items) {
  for (final T item in items) {
    return item;
  }
  return null;
}
