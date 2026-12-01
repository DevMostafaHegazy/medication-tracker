import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/motion.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/press_scale.dart';

class UndoDoseDialog extends StatefulWidget {
  const UndoDoseDialog({
    super.key,
    required this.title,
    required this.message,
    required this.cancelLabel,
    required this.confirmLabel,
    required this.destructive,
  });

  final String title;
  final String message;
  final String cancelLabel;
  final String confirmLabel;
  final bool destructive;

  @override
  State<UndoDoseDialog> createState() => _UndoDoseDialogState();
}

class _UndoDoseDialogState extends State<UndoDoseDialog>
    with SingleTickerProviderStateMixin {
  late final AnimationController _progress = AnimationController(
    vsync: this,
    duration: Motion.undoConfirmDelay,
  );
  Timer? _enableTimer;
  bool _enabled = false;
  bool _progressStarted = false;

  @override
  void initState() {
    super.initState();
    _enableTimer = Timer(Motion.undoConfirmDelay, () {
      if (mounted) setState(() => _enabled = true);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_progressStarted) return;
    _progressStarted = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _progress.value = 1;
    } else {
      _progress.forward();
    }
  }

  @override
  void dispose() {
    _enableTimer?.cancel();
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onVerticalDragEnd: (DragEndDetails details) {
        if ((details.primaryVelocity ?? 0) > Motion.toastSwipeVelocity) {
          Navigator.of(context).pop(false);
        }
      },
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 460,
              maxHeight: MediaQuery.sizeOf(context).height * 0.82,
            ),
            child: GlassContainer(
              borderRadius: const BorderRadius.all(
                Radius.circular(AppRadii.large),
              ),
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Flexible(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            widget.title,
                            style: context.texts.headlineSmall,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(widget.message, style: context.texts.bodyMedium),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Expanded(
                        child: Focus(
                          autofocus: true,
                          child: SecondaryButton(
                            label: widget.cancelLabel,
                            expand: true,
                            onPressed: () => Navigator.of(context).pop(false),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: _UndoConfirmButton(
                          label: widget.confirmLabel,
                          destructive: widget.destructive,
                          enabled: _enabled,
                          progress: _progress,
                          onPressed: () => Navigator.of(context).pop(true),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _UndoConfirmButton extends StatelessWidget {
  const _UndoConfirmButton({
    required this.label,
    required this.destructive,
    required this.enabled,
    required this.progress,
    required this.onPressed,
  });

  final String label;
  final bool destructive;
  final bool enabled;
  final Animation<double> progress;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final Color background = destructive
        ? scheme.error.withValues(alpha: enabled ? 0.72 : 0.34)
        : colors.glassButtonTint;
    final Color foreground = destructive ? scheme.onError : colors.onPrimary;
    return PressScale(
      onTap: enabled ? onPressed : null,
      child: Semantics(
        button: true,
        enabled: enabled,
        child: Opacity(
          opacity: enabled ? 1 : 0.70,
          child: LightGlass(
            borderRadius: AppRadii.pillRadius,
            fill: background,
            constraints: const BoxConstraints(minHeight: 54),
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.sm,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: <Widget>[
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: AppRadii.pillRadius,
                    child: AnimatedBuilder(
                      animation: progress,
                      builder: (BuildContext context, Widget? child) {
                        return Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: FractionallySizedBox(
                            widthFactor: progress.value.clamp(0.0, 1.0),
                            heightFactor: 1,
                            child: ColoredBox(
                              color: foreground.withValues(alpha: 0.14),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Text(
                  label,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: context.texts.labelLarge?.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
