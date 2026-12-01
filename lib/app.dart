import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/l10n/l10n.dart';
import 'core/providers/sync_service.dart';
import 'core/services/display_refresh_service.dart';
import 'core/router/app_router.dart';
import 'core/settings/app_settings.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/motion.dart';
import 'core/widgets/glass_container.dart';
import 'core/widgets/glass_toast.dart';
import 'features/settings/presentation/app_lock_gate.dart';
import 'features/settings/providers/notification_permissions.dart';
import 'features/settings/providers/settings_controller.dart';

/// Root widget that binds themes, localization, routing, and app lock.
class MedicationTrackerApp extends ConsumerWidget {
  const MedicationTrackerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsControllerProvider);
    final Locale locale = settings.locale;
    final bool reduceSystemMotion = WidgetsBinding
        .instance
        .platformDispatcher
        .accessibilityFeatures
        .disableAnimations;
    GlassConfig.configure(
      quality: settings.glassQuality,
      reduceTransparency: settings.reduceTransparency,
    );
    unawaited(
      DisplayRefreshService.apply(
        quality: settings.glassQuality,
        mode: settings.refreshRate,
      ),
    );
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: ref.watch(appRouterProvider),
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: <LocalizationsDelegate<dynamic>>[
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      onGenerateTitle: (BuildContext context) => context.l10n.appTitle,
      theme: AppTheme.light(locale),
      darkTheme: AppTheme.dark(locale),
      themeMode: settings.themeMode,
      themeAnimationDuration: reduceSystemMotion ? Duration.zero : Motion.theme,
      themeAnimationCurve: Motion.easeOut,
      scrollBehavior: const _AppScrollBehavior(),
      builder: (BuildContext context, Widget? child) {
        final MediaQueryData media = MediaQuery.of(context);
        final double systemScale = media.textScaler.scale(16) / 16;
        final double factor = (systemScale * (settings.largeText ? 1.16 : 1))
            .clamp(0.8, 1.7);
        final bool reduceMotion =
            media.disableAnimations ||
            settings.animations == AnimationMode.reduced;
        final ThemeData theme = Theme.of(context);
        final bool dark = theme.brightness == Brightness.dark;
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: dark ? Brightness.light : Brightness.dark,
            statusBarBrightness: dark ? Brightness.dark : Brightness.light,
            systemNavigationBarColor: context.appColors.background,
            systemNavigationBarDividerColor: Colors.transparent,
            systemNavigationBarIconBrightness: dark
                ? Brightness.light
                : Brightness.dark,
            systemNavigationBarContrastEnforced: false,
          ),
          child: MediaQuery(
            data: media.copyWith(
              textScaler: TextScaler.linear(factor),
              disableAnimations: reduceMotion,
            ),
            child: AppLockGate(
              child: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  _AppLifecycleSync(child: child ?? const SizedBox.shrink()),
                  const GlassToastHost(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Keeps reminder windows fresh when the app comes back to the foreground.
class _AppLifecycleSync extends ConsumerStatefulWidget {
  const _AppLifecycleSync({required this.child});

  final Widget child;

  @override
  ConsumerState<_AppLifecycleSync> createState() => _AppLifecycleSyncState();
}

class _AppLifecycleSyncState extends ConsumerState<_AppLifecycleSync>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _sync());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      final settings = ref.read(settingsControllerProvider);
      unawaited(
        DisplayRefreshService.reapply(
          quality: settings.glassQuality,
          mode: settings.refreshRate,
        ),
      );
      ref.invalidate(notificationPermissionsProvider);
      _sync();
    }
  }

  void _sync() {
    if (!mounted) return;
    final bool accepted = ref.read(
      settingsControllerProvider.select((settings) => settings.noticeAccepted),
    );
    if (!accepted) return;
    unawaited(ref.read(syncServiceProvider).sync());
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// App-wide bouncing physics and predictable desktop drag devices.
class _AppScrollBehavior extends ScrollBehavior {
  const _AppScrollBehavior();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics());
  }

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}
