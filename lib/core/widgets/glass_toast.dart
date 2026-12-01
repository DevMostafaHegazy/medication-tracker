import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../layout/app_layout.dart';
import '../l10n/l10n.dart';
import '../services/toast_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../theme/app_typography.dart';
import '../theme/motion.dart';
import 'glass_container.dart';
import 'press_scale.dart';

/// The single persistent toast host. Insert it once above the router, inside
/// the app lock gate, so one toast is visible above every screen.
class GlassToastHost extends StatefulWidget {
  const GlassToastHost({super.key});

  @override
  State<GlassToastHost> createState() => _GlassToastHostState();
}

class _GlassToastHostState extends State<GlassToastHost> {
  @override
  void initState() {
    super.initState();
    ToastService.instance.attach();
  }

  @override
  Widget build(BuildContext context) {
    final bool reduceMotion = MediaQuery.disableAnimationsOf(context);
    return ValueListenableBuilder<ToastMessage?>(
      valueListenable: ToastService.instance.current,
      builder: (BuildContext context, ToastMessage? message, _) {
        return PositionedDirectional(
          start: AppSpacing.screen,
          end: AppSpacing.screen,
          bottom: _bottom(context),
          child: IgnorePointer(
            ignoring: message == null,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: AnimatedSwitcher(
                  duration: reduceMotion ? Duration.zero : Motion.toastOut,
                  reverseDuration: reduceMotion
                      ? Duration.zero
                      : Motion.toastOut,
                  switchInCurve: Motion.easeOut,
                  switchOutCurve: Motion.easeIn,
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.18),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        );
                      },
                  child: message == null
                      ? const SizedBox.shrink(
                          key: ValueKey<String>('toast-empty'),
                        )
                      : _GlassToast(
                          key: ValueKey<ToastMessage>(message),
                          message: message,
                        ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  double _bottom(BuildContext context) {
    final double keyboard = MediaQuery.viewInsetsOf(context).bottom;
    if (keyboard > 0) return keyboard + AppSpacing.lg;
    return AppLayout.tabBarClearance +
        MediaQuery.paddingOf(context).bottom +
        AppSpacing.sm;
  }
}

class _GlassToast extends StatelessWidget {
  const _GlassToast({super.key, required this.message});

  final ToastMessage message;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    final Color iconColor = switch (message.kind) {
      ToastKind.success || ToastKind.action => colors.taken,
      ToastKind.info => colors.textSecondary,
      ToastKind.error => Theme.of(context).colorScheme.error,
    };
    final IconData icon = switch (message.kind) {
      ToastKind.success || ToastKind.action => CupertinoIcons.checkmark_circle,
      ToastKind.info => CupertinoIcons.info_circle,
      ToastKind.error => CupertinoIcons.exclamationmark_triangle,
    };
    return Semantics(
      liveRegion: true,
      container: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onVerticalDragEnd: (DragEndDetails details) {
          if ((details.primaryVelocity ?? 0) > Motion.toastSwipeVelocity) {
            ToastService.instance.dismiss();
          }
        },
        child: GlassContainer(
          borderRadius: AppRadii.pillRadius,
          padding: const EdgeInsetsDirectional.only(
            start: AppSpacing.lg,
            end: AppSpacing.sm,
            top: AppSpacing.sm,
            bottom: AppSpacing.sm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(icon, size: 17, color: iconColor),
              const SizedBox(width: AppSpacing.sm),
              Flexible(
                child: Text(
                  message.message,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.texts.bodyMedium?.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
              ),
              if (message.hasAction) ...<Widget>[
                const SizedBox(width: AppSpacing.md),
                PressScale(
                  onTap: () {
                    final VoidCallback? action = message.onAction;
                    ToastService.instance.dismiss();
                    action?.call();
                  },
                  child: Padding(
                    padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    child: Text(
                      message.actionLabel!,
                      maxLines: 1,
                      style: context.texts.labelLarge?.copyWith(
                        color: colors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
              if (message.showClose) ...<Widget>[
                const SizedBox(width: AppSpacing.xs),
                PressScale(
                  onTap: ToastService.instance.dismiss,
                  child: Semantics(
                    button: true,
                    label: context.l10n.close,
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      child: Icon(
                        CupertinoIcons.xmark,
                        size: 14,
                        color: colors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
