import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../theme/app_colors.dart';
import '../theme/motion.dart';
import '../utils/haptics.dart';
import '../utils/localized_values.dart';
import 'blister_overflow_label.dart';
import 'blister_pack_slot.dart';
import 'blister_slot.dart';
import 'glass_config.dart';
import 'light_glass.dart';

/// A data-agnostic glass blister strip with seven wells.
///
/// The strip never imports medications or providers. Callers map domain data
/// to [BlisterStripData], tap a filled slot, or ask to add a medication.
class BlisterPack extends StatefulWidget {
  const BlisterPack({
    super.key,
    required this.data,
    required this.onEmptyTap,
    required this.onFilledTap,
    this.compact = false,
    this.allowFillAnimation = true,
  });

  final BlisterStripData data;
  final VoidCallback onEmptyTap;
  final ValueChanged<BlisterSlot> onFilledTap;

  /// Hides extra vertical breathing room when the hero is short.
  final bool compact;

  /// False while the first real list is still loading. The first data load
  /// then fills silently instead of pretending a medication was just added.
  final bool allowFillAnimation;

  @override
  State<BlisterPack> createState() => _BlisterPackState();
}

class _BlisterPackState extends State<BlisterPack>
    with TickerProviderStateMixin {
  static const int _slotCount = 7;

  late final AnimationController _entrance = AnimationController(
    vsync: this,
    duration: Motion.blisterEntrance,
  );
  late final AnimationController _drop = AnimationController.unbounded(
    vsync: this,
    value: 0,
  );
  late final AnimationController _land = AnimationController.unbounded(
    vsync: this,
    value: 0,
  );
  List<String?> _previousIds = const <String?>[];
  int? _dropIndex;
  String? _dropId;
  bool _landing = false;
  bool _started = false;
  bool _reduceMotion = false;
  bool _tickerEnabled = true;

  @override
  void initState() {
    super.initState();
    _remember(widget.data);
    _drop.addStatusListener(_onDropStatus);
    _land.addStatusListener(_onLandStatus);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.disableAnimationsOf(context);
    _tickerEnabled = TickerMode.valuesOf(context).enabled;
    if (_started) return;
    _started = true;
    if (_reduceMotion ||
        !_tickerEnabled ||
        !GlassPerformanceMonitor.optionalAnimations.value) {
      _entrance.value = 1;
    } else {
      _entrance.forward();
    }
  }

  @override
  void didUpdateWidget(covariant BlisterPack oldWidget) {
    super.didUpdateWidget(oldWidget);
    final List<String?> nextIds = _idsFor(widget.data);
    final int previousFilled = _previousIds.whereType<String>().length;
    final int nextFilled = nextIds.whereType<String>().length;
    if (nextFilled > previousFilled &&
        widget.allowFillAnimation &&
        oldWidget.allowFillAnimation &&
        _tickerEnabled &&
        !_reduceMotion) {
      for (int index = 0; index < _slotCount; index++) {
        final String? next = index < nextIds.length ? nextIds[index] : null;
        final String? previous = index < _previousIds.length
            ? _previousIds[index]
            : null;
        if (next != null && next != previous) {
          _startDrop(index);
          break;
        }
      }
    }
    _remember(widget.data);
    if (_dropIndex != null) {
      final List<BlisterSlot> slots = _paddedSlots();
      final BlisterSlot slot = slots[_dropIndex!];
      if (slot.id != _dropId) _clearDrop();
    }
  }

  @override
  void dispose() {
    _drop.removeStatusListener(_onDropStatus);
    _land.removeStatusListener(_onLandStatus);
    _entrance.dispose();
    _drop.dispose();
    _land.dispose();
    super.dispose();
  }

  List<String?> _idsFor(BlisterStripData data) {
    return <String?>[
      for (int index = 0; index < _slotCount; index++)
        index < data.slots.length && data.slots[index].isFilled
            ? data.slots[index].id
            : null,
    ];
  }

  List<BlisterSlot> _paddedSlots() {
    return <BlisterSlot>[
      for (int index = 0; index < _slotCount; index++)
        index < widget.data.slots.length
            ? widget.data.slots[index]
            : const BlisterSlot.empty(),
    ];
  }

  void _remember(BlisterStripData data) {
    _previousIds = _idsFor(data);
  }

  void _startDrop(int index) {
    final List<BlisterSlot> slots = _paddedSlots();
    final BlisterSlot slot = slots[index];
    if (!slot.isFilled) return;
    setState(() {
      _dropIndex = index;
      _dropId = slot.id;
      _landing = false;
    });
    _drop.stop();
    _land.stop();
    _drop.value = 0;
    _land.value = 0;
    Motion.springTo(_drop, 1, spring: Motion.bouncy);
  }

  void _onDropStatus(AnimationStatus status) {
    if (!mounted || status != AnimationStatus.completed || _dropIndex == null) {
      return;
    }
    Haptics.tap();
    setState(() => _landing = true);
    Motion.springTo(_land, 1, spring: Motion.snappy);
  }

  void _onLandStatus(AnimationStatus status) {
    if (!mounted || status != AnimationStatus.completed) return;
    _clearDrop();
  }

  void _clearDrop() {
    if (!mounted) return;
    setState(() {
      _dropIndex = null;
      _dropId = null;
      _landing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final List<BlisterSlot> slots = _paddedSlots();
    final int filled = slots.where((BlisterSlot slot) => slot.isFilled).length;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: l10n.blisterFilledSemantics(
        localizedCount(context, filled),
        localizedCount(context, _slotCount),
      ),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double width = constraints.hasBoundedWidth
              ? constraints.maxWidth
              : 280;
          const double horizontalPadding = 10;
          final bool hasOverflow = widget.data.overflow > 0;
          final double gap = width < 300 ? 4 : 6;
          final double overflowWidth = hasOverflow ? 34 : 0;
          final double usable = width - horizontalPadding * 2;
          final double slotWidth =
              ((usable -
                          gap * (_slotCount - 1) -
                          (hasOverflow ? gap + overflowWidth : 0)) /
                      _slotCount)
                  .clamp(18.0, 30.0);
          final double slotHeight = slotWidth * 46 / 30;
          final int totalMs = Motion.blisterEntrance.inMilliseconds;
          final List<Widget> children = <Widget>[];
          for (int index = 0; index < _slotCount; index++) {
            if (index > 0) children.add(SizedBox(width: gap));
            final BlisterSlot slot = slots[index];
            final bool dropping =
                _dropIndex == index && _dropId == slot.id && slot.isFilled;
            final double startMs =
                (index * Motion.blisterStagger.inMilliseconds)
                    .clamp(0, totalMs - 1)
                    .toDouble();
            final double endMs = (startMs + Motion.blisterReveal.inMilliseconds)
                .clamp(1, totalMs)
                .toDouble();
            final Animation<double> reveal = CurvedAnimation(
              parent: _entrance,
              curve: Interval(
                startMs / totalMs,
                endMs / totalMs,
                curve: Motion.easeOut,
              ),
            );
            children.add(
              BlisterSlotView(
                key: ValueKey<String>('blister-slot-$index'),
                slot: slot,
                width: slotWidth,
                height: slotHeight,
                reveal: reveal,
                drop: dropping ? _drop : null,
                land: dropping ? _land : null,
                dropping: dropping,
                landing: dropping && _landing,
                onTap: slot.isFilled
                    ? () => widget.onFilledTap(slot)
                    : widget.onEmptyTap,
              ),
            );
          }
          if (hasOverflow) {
            children.add(SizedBox(width: gap));
            children.add(
              BlisterOverflowLabel(
                width: overflowWidth,
                label: l10n.blisterOverflow(
                  localizedCount(context, widget.data.overflow),
                ),
              ),
            );
          }
          return LightGlass(
            key: const ValueKey<String>('blister-strip'),
            borderRadius: const BorderRadius.all(Radius.circular(26)),
            fill: AppPalette.blisterGlass,
            borderStart: AppPalette.white.withValues(alpha: 0.30),
            borderEnd: AppPalette.white.withValues(alpha: 0.06),
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: horizontalPadding,
              vertical: widget.compact ? 8 : 9,
            ),
            child: Row(mainAxisSize: MainAxisSize.max, children: children),
          );
        },
      ),
    );
  }
}
