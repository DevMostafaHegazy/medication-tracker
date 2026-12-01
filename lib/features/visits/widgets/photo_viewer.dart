import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/press_scale.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/motion.dart';

/// Full-screen pinch-to-zoom viewer for a local prescription image.
Future<void> showPhotoViewer(BuildContext context, String path) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.black,
    transitionDuration: Motion.medium,
    pageBuilder: (BuildContext context, _, _) {
      final BuildContext dialogContext = context;
      return Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Stack(
            children: <Widget>[
              Positioned.fill(
                child: InteractiveViewer(
                  minScale: 0.8,
                  maxScale: 5,
                  child: Center(
                    child: Image.file(
                      File(path),
                      fit: BoxFit.contain,
                      cacheWidth:
                          (MediaQuery.sizeOf(context).width *
                                  MediaQuery.devicePixelRatioOf(context))
                              .round(),
                      errorBuilder: (_, _, _) => const Icon(
                        CupertinoIcons.photo,
                        color: Colors.white54,
                        size: 48,
                      ),
                    ),
                  ),
                ),
              ),
              PositionedDirectional(
                top: AppSpacing.sm,
                end: AppSpacing.sm,
                child: AppIconButton(
                  icon: CupertinoIcons.xmark,
                  tooltip: dialogContext.l10n.close,
                  color: Colors.white,
                  onPressed: () => Navigator.of(dialogContext).pop(),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: AppSpacing.xl,
                child: IgnorePointer(
                  child: Text(
                    dialogContext.l10n.photoViewerHint,
                    textAlign: TextAlign.center,
                    style: context.texts.bodySmall?.copyWith(
                      color: Colors.white70,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
    transitionBuilder:
        (BuildContext context, Animation<double> animation, _, Widget child) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Motion.easeOut),
            child: child,
          );
        },
  );
}

/// Grid of prescription thumbnails with optional removal.
class PrescriptionPhotoGrid extends StatelessWidget {
  const PrescriptionPhotoGrid({super.key, required this.paths, this.onRemove});

  final List<String> paths;
  final ValueChanged<String>? onRemove;

  @override
  Widget build(BuildContext context) {
    if (paths.isEmpty) return const SizedBox.shrink();
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double size = (constraints.maxWidth - AppSpacing.sm * 2) / 3;
        return Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: <Widget>[
            for (final String path in paths)
              SizedBox(
                width: size,
                height: size,
                child: Stack(
                  children: <Widget>[
                    Positioned.fill(
                      child: PressScale(
                        onTap: () => showPhotoViewer(context, path),
                        child: ClipRSuperellipse(
                          borderRadius: AppRadii.smallRadius,
                          child: Image.file(
                            File(path),
                            fit: BoxFit.cover,
                            cacheWidth:
                                (size * MediaQuery.devicePixelRatioOf(context))
                                    .round(),
                            errorBuilder: (_, _, _) => ColoredBox(
                              color: context.appColors.glassFill,
                              child: Icon(
                                CupertinoIcons.photo,
                                color: context.appColors.textSecondary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (onRemove != null)
                      PositionedDirectional(
                        top: AppSpacing.xs,
                        end: AppSpacing.xs,
                        child: PressScale(
                          scale: 0.9,
                          onTap: () => onRemove!(path),
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: const BoxDecoration(
                              color: Color(0xCC000000),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              CupertinoIcons.xmark,
                              size: 14,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
