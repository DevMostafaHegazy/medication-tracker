import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_shapes.dart';
import '../../../core/theme/app_tokens.dart';
import 'dose_check.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/motion.dart';
import '../../../core/utils/app_date_format.dart';
import '../../../core/utils/haptics.dart';
import '../../../core/utils/localized_values.dart';
import '../../medications/utils/schedule_summary.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/glass_text_action.dart';
import '../../../domain/entities/dose.dart';

/// A light-glass dose row. No backdrop filter, so long lists stay at the
/// display's highest refresh rate.
class DoseRow extends StatefulWidget {
  const DoseRow({
    super.key,
    required this.entry,
    required this.onTaken,
    required this.onSkipped,
    this.onUndo,
    this.index = 0,
    this.flashToken = 0,
  });

  final DoseEntry entry;
  final Future<void> Function() onTaken;
  final Future<void> Function() onSkipped;
  final Future<void> Function()? onUndo;
  final int index;

  /// Non-zero only when the day arc asked this exact row to lift once.
  final int flashToken;

  @override
  State<DoseRow> createState() => _DoseRowState();
}

class _DoseRowState extends State<DoseRow> with SingleTickerProviderStateMixin {
  bool _busy = false;
  late final AnimationController _flash = AnimationController(
    vsync: this,
    duration: Motion.fast,
  );

  @override
  void didUpdateWidget(covariant DoseRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.flashToken != oldWidget.flashToken && widget.flashToken > 0) {
      _flash.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _flash.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final DoseEntry entry = widget.entry;
    final AccentColor accent = AccentPalette.at(
      entry.slot.medication.accentIndex,
    );
    final Color ink = accent.ink;
    final bool taken = entry.state == DoseState.taken;
    final bool skipped = entry.state == DoseState.skipped;
    final bool dimmed = taken || skipped;
    final String language = Localizations.localeOf(context).languageCode;
    final String time = AppDate.date(
      'jm',
      language,
    ).format(entry.slot.scheduledAt);
    final String section = switch (periodForTime(entry.slot.scheduledAt)) {
      DosePeriod.morning => context.l10n.morning,
      DosePeriod.midday => context.l10n.midday,
      DosePeriod.evening => context.l10n.evening,
      DosePeriod.night => context.l10n.night,
    };

    final Widget row = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onLongPress: _busy || dimmed
          ? null
          : () {
              Haptics.select();
              _run(widget.onSkipped);
            },
      onHorizontalDragEnd: (DragEndDetails details) {
        final double velocity = details.primaryVelocity ?? 0;
        if (!_busy && !dimmed && velocity.abs() > Motion.swipeSkipVelocity) {
          Haptics.select();
          _run(widget.onSkipped);
        }
      },
      child: AnimatedOpacity(
        opacity: dimmed ? 0.55 : 1,
        duration: Motion.respect(context, Motion.medium),
        curve: Motion.easeOut,
        child: Stack(
          children: <Widget>[
            LightGlass(
              borderRadius: AppShapes.cardRadius,
              fill: accent.fill,
              borderStart: Colors.white.withValues(alpha: 0.52),
              borderEnd: Colors.white.withValues(alpha: 0.10),
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.md,
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.md,
              ),
              child: Row(
                children: <Widget>[
                  DoseCheckButton(
                    taken: taken,
                    skipped: skipped,
                    busy: _busy,
                    ink: ink,
                    onTap: () => _run(widget.onTaken),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          section.toUpperCase(),
                          style: context.texts.labelSmall?.copyWith(
                            color: ink.withValues(alpha: 0.72),
                            fontWeight: FontWeight.w700,
                            fontSize: 10,
                            letterSpacing: 0.7,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          entry.slot.medication.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.texts.titleSmall?.copyWith(
                            color: ink,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          isolateLtr(
                            '${formatDose(entry.slot.dose)} ${entry.slot.unit}',
                          ),
                          textDirection: TextDirection.ltr,
                          style: context.texts.bodySmall?.copyWith(
                            color: ink.withValues(alpha: 0.72),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        isolateLtr(time),
                        style: context.texts.labelMedium?.copyWith(
                          color: ink,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (dimmed && widget.onUndo != null) ...<Widget>[
                        const SizedBox(height: AppSpacing.xs),
                        GlassTextAction(
                          label: taken
                              ? context.l10n.undo
                              : context.l10n.undoSkip,
                          height: 30,
                          foreground: ink,
                          fill: context.appColors.glassFillStrong,
                          onPressed: _busy ? null : () => _run(widget.onUndo!),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: AnimatedBuilder(
                  animation: _flash,
                  builder: (BuildContext context, Widget? child) {
                    final double amount =
                        math.sin(math.pi * _flash.value).clamp(0.0, 1.0) * 0.12;
                    if (amount <= 0.001) return const SizedBox.shrink();
                    return Opacity(
                      opacity: amount,
                      child: DecoratedBox(
                        decoration: AppShapes.surface(color: AppPalette.white),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
    return row;
  }
}
