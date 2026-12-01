import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/content_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/motion.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/app_date_format.dart';
import '../../../core/utils/localized_values.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glass_sheet_scaffold.dart';
import '../../../core/widgets/glass_segmented_control.dart';
import '../../../core/widgets/hero_backdrop.dart';
import '../../../core/widgets/hero_count.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/widgets/staggered_entrance.dart';
import '../../../domain/entities/doctor.dart';
import '../../../domain/entities/visit.dart';
import '../../doctors/widgets/doctor_card.dart';

/// Doctors and visits above a draggable glass sheet.
class RecordsScreen extends ConsumerStatefulWidget {
  const RecordsScreen({super.key});

  @override
  ConsumerState<RecordsScreen> createState() => _RecordsScreenState();
}

class _RecordsScreenState extends ConsumerState<RecordsScreen> {
  int _segment = 0;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AsyncValue<List<Doctor>> doctorAsync = ref.watch(doctorsProvider);
    final AsyncValue<List<Visit>> visitAsync = ref.watch(visitsProvider);
    final List<Doctor> doctors = doctorAsync.value ?? const <Doctor>[];
    final List<Visit> visits = visitAsync.value ?? const <Visit>[];
    final Map<int, Doctor> doctorById = <int, Doctor>{
      for (final Doctor doctor in doctors) doctor.id!: doctor,
    };
    final AsyncValue<Object> selected = _segment == 0
        ? doctorAsync
        : visitAsync;
    final String locale = Localizations.localeOf(context).languageCode;

    return GlassSheetScaffold(
      backdrop: const HeroBackdrop(heightFraction: 0.70),
      handleSemantics: l10n.sheetHandleSemantics,
      hero: HeroCountContent(
        label: l10n.doctorsTitle,
        value: localizedCount(context, doctors.length),
        caption: l10n.recordsTab,
      ),
      sheetHeader: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  l10n.recordsTab,
                  style: context.texts.headlineLarge,
                ),
              ),
              AppIconButton(
                icon: CupertinoIcons.add,
                tooltip: _segment == 0 ? l10n.addDoctor : l10n.addVisit,
                glass: true,
                onPressed: () => context.push(
                  _segment == 0 ? '/doctors/new' : '/visits/new',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          GlassSegmentedControl(
            labels: <String>[l10n.doctorsTitle, l10n.visitsTitle],
            selectedIndex: _segment,
            onChanged: (int index) => setState(() => _segment = index),
          ),
        ],
      ),
      sheetBody: _body(
        context,
        ref,
        l10n,
        locale,
        selected,
        doctors,
        visits,
        doctorById,
      ),
    );
  }

  Widget _body(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String locale,
    AsyncValue<Object> selected,
    List<Doctor> doctors,
    List<Visit> visits,
    Map<int, Doctor> doctorById,
  ) {
    if (selected.isLoading && !selected.hasValue) {
      return const SkeletonList();
    }
    if (selected.hasError && !selected.hasValue) {
      return _EmptyWithPill(
        title: l10n.errorGeneric,
        body: l10n.errorGeneric,
        actionLabel: l10n.retry,
        onAction: () =>
            ref.invalidate(_segment == 0 ? doctorsProvider : visitsProvider),
      );
    }
    if (_segment == 0 && doctors.isEmpty) {
      return _EmptyWithPill(
        title: l10n.noDoctorsTitle,
        body: l10n.noDoctorsBody,
        actionLabel: l10n.addDoctor,
        onAction: () => context.push('/doctors/new'),
      );
    }
    if (_segment == 1 && visits.isEmpty) {
      return _EmptyWithPill(
        title: l10n.noVisitsTitle,
        body: l10n.noVisitsYetBody,
        actionLabel: l10n.addVisit,
        onAction: () => context.push('/visits/new'),
      );
    }
    return AnimatedSwitcher(
      duration: Motion.respect(context, Motion.medium),
      switchInCurve: Motion.easeOut,
      switchOutCurve: Motion.easeIn,
      layoutBuilder: (Widget? current, List<Widget> previous) {
        return Stack(
          alignment: AlignmentDirectional.topStart,
          children: <Widget>[...previous, if (current != null) current],
        );
      },
      child: Column(
        key: ValueKey<String>(
          _segment == 0
              ? 'doctors-${doctors.length}'
              : 'visits-${visits.length}',
        ),
        children: <Widget>[
          if (_segment == 0)
            for (int index = 0; index < doctors.length; index++) ...<Widget>[
              if (index > 0) const SizedBox(height: AppSpacing.sm),
              StaggeredEntrance(
                index: index,
                child: DoctorCard(
                  doctor: doctors[index],
                  heroTag: 'doctor-${doctors[index].id}',
                  onTap: () => context.push(
                    '/doctors/${doctors[index].id}',
                    extra: 'doctor-${doctors[index].id}',
                  ),
                ),
              ),
            ]
          else
            for (int index = 0; index < visits.length; index++) ...<Widget>[
              if (index > 0) const SizedBox(height: AppSpacing.sm),
              StaggeredEntrance(
                index: index,
                child: VisitRowCard(
                  date: AppDate.date(
                    'yMMMMd',
                    locale,
                  ).format(visits[index].date),
                  doctorName: doctorById[visits[index].doctorId]?.name ?? '',
                  reason: visits[index].reason,
                  photoCount: visits[index].photos.length,
                  onTap: () => context.push('/visits/${visits[index].id}'),
                ),
              ),
            ],
        ],
      ),
    );
  }
}

class _EmptyWithPill extends StatelessWidget {
  const _EmptyWithPill({
    required this.title,
    required this.body,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String body;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        EmptyState(
          title: title,
          body: body,
          actionLabel: actionLabel,
          onAction: onAction,
          compact: true,
        ),
      ],
    );
  }
}
