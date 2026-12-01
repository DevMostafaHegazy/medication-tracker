import 'package:material_ui/material_ui.dart';

import '../../../core/theme/motion.dart';
import '../../../core/widgets/blister_slot.dart';
import '../../../core/widgets/sheet_progress.dart';
import '../utils/today_hero.dart';
import 'clock_hero.dart';
import 'clock_models.dart';
import 'hero_copy.dart';
import 'hero_undo_wrap.dart';
import 'today_empty_hero.dart';

/// The large hero above Today's sheet: a single analog clock, the next-dose
/// countdown, the medication line, and the primary action.
class TodayHeroContent extends StatelessWidget {
  const TodayHeroContent({
    super.key,
    required this.model,
    required this.dayLabel,
    required this.busy,
    required this.onTaken,
    required this.onAdd,
    this.now,
    this.clock,
    this.loading = false,
    this.noMedications = false,
    this.undoLabel,
    this.onUndo,
    this.clockDoses = const <ClockDose>[],
    this.selectedDay,
    this.flashBusy = false,
    this.blister = BlisterStripData.empty,
    this.onEmptySlot,
    this.onFilledSlot,
    this.blisterReady = true,
  });

  final TodayHeroModel? model;
  final String dayLabel;
  final DateTime? now;
  final DateTime Function()? clock;
  final bool busy;
  final VoidCallback onTaken;
  final VoidCallback onAdd;
  final bool loading;
  final bool noMedications;
  final String? undoLabel;
  final VoidCallback? onUndo;
  final List<ClockDose> clockDoses;
  final DateTime? selectedDay;
  final bool flashBusy;
  final BlisterStripData blister;
  final VoidCallback? onEmptySlot;
  final ValueChanged<BlisterSlot>? onFilledSlot;
  final bool blisterReady;

  @override
  Widget build(BuildContext context) {
    final bool empty = noMedications;
    final Widget copy = empty
        ? TodayEmptyHero(
            onAdd: onAdd,
            blister: blister,
            onEmptySlot: onEmptySlot,
            onFilledSlot: onFilledSlot,
            compact: false,
            blisterReady: blisterReady,
          )
        : HeroCopy(
            model: model,
            dayLabel: dayLabel,
            now: now,
            busy: busy,
            loading: loading,
            onTaken: onTaken,
          );
    final Widget child = empty || onUndo == null
        ? copy
        : HeroUndoWrap(label: undoLabel ?? '', onPressed: onUndo!, child: copy);

    return SheetProgressBuilder(
      child: ClockHero(
        doses: clockDoses,
        nextDoseKey: model?.next?.slot.identityKey,
        flashBusy: flashBusy,
        selectedDay: selectedDay ?? now ?? DateTime.now(),
        clock: clock,
        child: child,
      ),
      builder: (BuildContext context, double progress, Widget? child) {
        final double p = progress.clamp(0.0, 1.0);
        final SheetProgressScope? scope = SheetProgressScope.maybeOf(context);
        final Animation<double> fade = scope == null
            ? const AlwaysStoppedAnimation<double>(1)
            : Tween<double>(begin: 1, end: 0).animate(scope.animation);
        return Stack(
          fit: StackFit.expand,
          children: <Widget>[
            IgnorePointer(
              ignoring: p > 0.55,
              child: FadeTransition(
                opacity: fade,
                child: Transform.translate(
                  offset: Offset(0, -p * Motion.heroParallaxY),
                  child: Transform.scale(
                    scale: 1 - p * Motion.heroScaleReduction,
                    alignment: AlignmentDirectional.topCenter,
                    child: child,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
