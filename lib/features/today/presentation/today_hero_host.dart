import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/content_providers.dart';
import '../../../core/router/route_observer.dart';
import '../../../core/services/toast_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/motion.dart';
import '../../../core/time/clock.dart';
import '../../../core/utils/app_date_format.dart';
import '../../../core/widgets/blister_slot.dart';
import '../../../domain/entities/dose.dart';
import '../../../domain/entities/medication.dart';
import '../../doses/presentation/undo_dose_dialog.dart';
import '../../medications/utils/blister_mapping.dart';
import '../providers/today_providers.dart';
import '../utils/today_hero.dart';
import '../widgets/clock_models.dart';
import '../widgets/today_hero_content.dart';

/// Owns only the hero. Dose changes rebuild this host, header, and body, not
/// the whole Today screen or the tab shell.
class TodayHeroHost extends ConsumerStatefulWidget {
  const TodayHeroHost({super.key});

  @override
  ConsumerState<TodayHeroHost> createState() => _TodayHeroHostState();
}

class _TodayHeroHostState extends ConsumerState<TodayHeroHost> with RouteAware {
  TodayData? _heroSnapshot;
  bool _freezing = false;
  bool _heroBusy = false;
  bool _celebrating = false;
  bool _celebrationPending = false;
  bool _tickerEnabled = true;
  Timer? _swapTimer;
  Timer? _clock;
  Timer? _celebrationTimer;
  ModalRoute<dynamic>? _route;

  @override
  void initState() {
    super.initState();
    _clock = Timer.periodic(Motion.clockTick, (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _tickerEnabled = TickerMode.valuesOf(context).enabled;
    final ModalRoute<dynamic>? next = ModalRoute.of(context);
    if (next != _route) {
      if (_route != null) appRouteObserver.unsubscribe(this);
      _route = next;
      if (next != null) appRouteObserver.subscribe(this, next);
    }
  }

  @override
  void didPopNext() {
    if (_celebrationPending) _beginCelebration();
  }

  @override
  void dispose() {
    _swapTimer?.cancel();
    _clock?.cancel();
    _celebrationTimer?.cancel();
    if (_route != null) appRouteObserver.unsubscribe(this);
    super.dispose();
  }

  void _beginFreeze() {
    if (!_freezing) {
      _heroSnapshot = ref.read(todayDataProvider).value;
    }
    _freezing = true;
    _swapTimer?.cancel();
    _swapTimer = Timer(Motion.heroSwapDelay, _releaseFreeze);
  }

  void _releaseFreeze() {
    if (!mounted) return;
    setState(() {
      _freezing = false;
      _heroSnapshot = ref.read(todayDataProvider).value;
    });
  }

  void _externalFreeze() {
    if (!mounted) return;
    _swapTimer?.cancel();
    setState(() {
      if (!_freezing) {
        _heroSnapshot = ref.read(todayDataProvider).value;
      }
      _freezing = true;
    });
    _swapTimer = Timer(Motion.heroSwapDelay, _releaseFreeze);
  }

  void _onMedications(
    AsyncValue<List<Medication>>? previous,
    AsyncValue<List<Medication>> next,
  ) {
    final bool wasEmpty = previous?.value?.isEmpty ?? false;
    final bool nowEmpty = next.value?.isEmpty ?? true;
    if (nowEmpty) {
      _celebrationTimer?.cancel();
      _celebrationPending = false;
      if (_celebrating && mounted) setState(() => _celebrating = false);
      return;
    }
    if (!wasEmpty) return;
    if (!_tickerEnabled) return;
    final ModalRoute<dynamic>? route = _route;
    if (route != null && !route.isCurrent) {
      _celebrationPending = true;
      return;
    }
    _beginCelebration();
  }

  void _beginCelebration() {
    if (!mounted) return;
    _celebrationPending = false;
    _celebrationTimer?.cancel();
    setState(() => _celebrating = true);
    _celebrationTimer = Timer(Motion.firstMedicationCelebration, () {
      if (!mounted) return;
      setState(() => _celebrating = false);
    });
  }

  Future<void> _takeHero(DoseEntry entry) async {
    if (_heroBusy || _freezing) return;
    setState(() => _heroBusy = true);
    await _mark(entry, DoseStatus.taken);
    if (mounted) setState(() => _heroBusy = false);
  }

  Future<void> _mark(DoseEntry entry, DoseStatus status) async {
    _beginFreeze();
    try {
      final DoseLog? log = await ref
          .read(doseActionsProvider)
          .mark(entry, status);
      if (!mounted || log == null) return;
      final AppLocalizations l10n = context.l10n;
      final DoseEntry handled = DoseEntry(
        slot: entry.slot,
        log: log,
        now: ref.read(clockProvider)(),
      );
      toast.action(
        status == DoseStatus.taken
            ? l10n.doseMarkedTaken
            : l10n.doseMarkedSkipped,
        status == DoseStatus.taken ? l10n.undo : l10n.undoSkip,
        () {
          if (!mounted) return;
          confirmAndUndoDose(context: context, ref: ref, entry: handled);
        },
      );
    } on Exception {
      _swapTimer?.cancel();
      if (mounted) {
        setState(() {
          _freezing = false;
          _heroSnapshot = ref.read(todayDataProvider).value;
        });
        toast.error(context.l10n.errorGeneric);
      }
    }
  }

  void _openMedication(BlisterSlot slot) {
    final String? id = slot.id;
    if (id == null) return;
    context.push('/medications/$id', extra: 'medication-$id');
  }

  @override
  Widget build(BuildContext context) {
    final DateTime selected = ref.watch(selectedDayProvider);
    final AsyncValue<TodayData> async = ref.watch(todayDataProvider);
    final AsyncValue<List<Medication>> medsAsync = ref.watch(
      medicationsProvider,
    );
    final List<Medication> medications =
        medsAsync.value ?? const <Medication>[];
    final bool liveNoMedications = medsAsync.value?.isEmpty ?? false;
    ref.listen<AsyncValue<List<Medication>>>(
      medicationsProvider,
      _onMedications,
    );
    final LastDoseActionState? lastAction = ref.watch(lastDoseActionProvider);
    final bool canUndo =
        lastAction != null &&
        lastAction.entry.slot.scheduledAt.year == selected.year &&
        lastAction.entry.slot.scheduledAt.month == selected.month &&
        lastAction.entry.slot.scheduledAt.day == selected.day;
    final AppLocalizations l10n = context.l10n;
    ref.listen<DateTime>(selectedDayProvider, (
      DateTime? previous,
      DateTime next,
    ) {
      if (previous == next) return;
      _swapTimer?.cancel();
      _celebrationTimer?.cancel();
      _celebrationPending = false;
      _freezing = false;
      _heroBusy = false;
      _heroSnapshot = null;
      if (_celebrating) {
        setState(() => _celebrating = false);
      }
    });
    ref.listen<int>(todayFreezeProvider, (int? previous, int next) {
      if (previous == next) return;
      _externalFreeze();
    });

    final TodayData? live = async.value;
    if (!_freezing && live != null) {
      _heroSnapshot = live;
    }
    final TodayData? heroData = _freezing ? (_heroSnapshot ?? live) : live;
    final List<DoseEntry> heroEntries = heroData == null
        ? const <DoseEntry>[]
        : <DoseEntry>[
            for (final PeriodDoses section in heroData.sections)
              ...section.entries,
          ];
    final TodayHeroModel? model = heroData == null
        ? null
        : resolveTodayHero(
            entries: heroEntries,
            taken: heroData.taken,
            total: heroData.total,
          );
    final List<ClockDose> clockDoses = _clockDoses(heroData);
    final bool noMedications = _celebrating || liveNoMedications;

    return TodayHeroContent(
      model: model,
      dayLabel: _dayLabel(context, selected),
      now: ref.watch(clockProvider)(),
      clock: ref.read(clockProvider),
      busy: _heroBusy || _freezing,
      flashBusy: _heroBusy,
      loading: async.isLoading && !async.hasValue,
      noMedications: noMedications,
      clockDoses: clockDoses,
      selectedDay: selected,
      blister: blisterStripFor(medications),
      blisterReady: medsAsync.hasValue,
      onEmptySlot: () => context.push('/medications/new'),
      onFilledSlot: _openMedication,
      onAdd: () => context.push('/medications/new'),
      onTaken: () {
        final DoseEntry? next = model?.next;
        if (next != null) _takeHero(next);
      },
      undoLabel: canUndo
          ? (lastAction.status == DoseStatus.taken ? l10n.undo : l10n.undoSkip)
          : null,
      onUndo: canUndo
          ? () => confirmAndUndoDose(
              context: context,
              ref: ref,
              entry: lastAction.entry,
            )
          : null,
    );
  }

  List<ClockDose> _clockDoses(TodayData? data) {
    if (data == null) return const <ClockDose>[];
    final List<DoseEntry> entries =
        <DoseEntry>[
          for (final PeriodDoses section in data.sections) ...section.entries,
        ]..sort((DoseEntry a, DoseEntry b) {
          final int byTime = a.slot.scheduledAt.compareTo(b.slot.scheduledAt);
          return byTime != 0
              ? byTime
              : a.slot.identityKey.compareTo(b.slot.identityKey);
        });
    return <ClockDose>[
      for (final DoseEntry entry in entries)
        if (!entry.isHandled)
          ClockDose(
            identityKey: entry.slot.identityKey,
            scheduledAt: entry.slot.scheduledAt,
            color: AccentPalette.at(entry.slot.medication.accentIndex).fill,
          ),
    ];
  }

  String _dayLabel(BuildContext context, DateTime selected) {
    final DateTime now = ref.read(clockProvider)();
    final bool isToday =
        selected.year == now.year &&
        selected.month == now.month &&
        selected.day == now.day;
    if (isToday) return context.l10n.today;
    return AppDate.date(
      'MMMMd',
      Localizations.localeOf(context).languageCode,
    ).format(selected);
  }
}
