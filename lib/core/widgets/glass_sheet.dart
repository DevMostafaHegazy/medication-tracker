import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../theme/motion.dart';
import '../theme/app_typography.dart';
import 'app_buttons.dart';
import 'glass_container.dart';
import '../theme/app_shapes.dart';

/// Presents a spring-driven Liquid Glass bottom sheet with a drag handle.
Future<T?> showGlassSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool isDismissible = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    isDismissible: isDismissible,
    enableDrag: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha: 0.28),
    sheetAnimationStyle: MediaQuery.disableAnimationsOf(context)
        ? AnimationStyle.noAnimation
        : AnimationStyle(
            duration: Motion.sheetIn,
            reverseDuration: Motion.sheetOut,
            curve: Motion.sheetCurve,
            reverseCurve: Motion.easeIn,
          ),
    builder: (BuildContext sheetContext) {
      final double keyboard = MediaQuery.viewInsetsOf(sheetContext).bottom;
      return AnimatedPadding(
        duration: Motion.respect(context, Motion.medium),
        curve: Motion.easeOut,
        padding: EdgeInsets.only(bottom: keyboard),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.9,
            maxWidth: 640,
          ),
          child: GlassContainer(
            borderRadius: AppRadii.sheetRadius,
            blurSigma: GlassTokens.blurSigma,
            padding: const EdgeInsetsDirectional.only(
              top: AppSpacing.sm,
              start: AppSpacing.screen,
              end: AppSpacing.screen,
              bottom: AppSpacing.lg,
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const _DragHandle(),
                  const SizedBox(height: AppSpacing.md),
                  Flexible(child: builder(sheetContext)),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

Future<T?> _showGlassDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
}) {
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.black.withValues(alpha: 0.28),
    transitionDuration: Motion.fast,
    pageBuilder: (BuildContext dialogContext, _, _) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: builder(dialogContext),
        ),
      );
    },
    transitionBuilder:
        (BuildContext context, Animation<double> animation, _, Widget child) {
          final CurvedAnimation curved = CurvedAnimation(
            parent: animation,
            curve: Motion.dialogCurve,
            reverseCurve: Motion.easeIn,
          );
          return FadeTransition(
            opacity: curved,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.96, end: 1).animate(curved),
              child: child,
            ),
          );
        },
  );
}

/// A consistent destructive or affirmative confirmation dialog on glass.
Future<bool> showGlassConfirmDialog({
  required BuildContext context,
  required String title,
  required String message,
  required String cancelLabel,
  required String confirmLabel,
  bool destructive = false,
}) async {
  final bool? result = await _showGlassDialog<bool>(
    context: context,
    builder: (BuildContext dialogContext) {
      return ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(dialogContext).height * 0.82,
        ),
        child: GlassContainer(
          borderRadius: const BorderRadius.all(Radius.circular(AppRadii.large)),
          padding: const EdgeInsets.all(AppSpacing.xl),
          blurSigma: GlassTokens.blurSigma,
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
                      Text(title, style: context.texts.headlineSmall),
                      const SizedBox(height: AppSpacing.sm),
                      Text(message, style: context.texts.bodyMedium),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Row(
                children: <Widget>[
                  Expanded(
                    child: SecondaryButton(
                      label: cancelLabel,
                      expand: true,
                      onPressed: () => Navigator.of(dialogContext).pop(false),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: PrimaryButton(
                      label: confirmLabel,
                      expand: true,
                      danger: destructive,
                      onPressed: () => Navigator.of(dialogContext).pop(true),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
  return result ?? false;
}

/// A simple information dialog using the same glass navigation layer.
Future<void> showGlassMessage({
  required BuildContext context,
  required String title,
  required String message,
  required String closeLabel,
  Widget? extra,
}) {
  return _showGlassDialog<void>(
    context: context,
    builder: (BuildContext dialogContext) {
      return ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(dialogContext).height * 0.82,
        ),
        child: GlassContainer(
          borderRadius: const BorderRadius.all(Radius.circular(AppRadii.large)),
          padding: const EdgeInsets.all(AppSpacing.xl),
          blurSigma: GlassTokens.blurSigma,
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
                      Text(title, style: context.texts.headlineSmall),
                      const SizedBox(height: AppSpacing.sm),
                      Text(message, style: context.texts.bodyMedium),
                      if (extra != null) ...<Widget>[
                        const SizedBox(height: AppSpacing.md),
                        extra,
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              PrimaryButton(
                label: closeLabel,
                onPressed: () => Navigator.of(dialogContext).pop(),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _DragHandle extends StatelessWidget {
  const _DragHandle();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 38,
        height: 5,
        decoration: ShapeDecoration(
          color: context.appColors.textSecondary.withValues(alpha: 0.45),
          shape: AppShapes.pill,
        ),
      ),
    );
  }
}
