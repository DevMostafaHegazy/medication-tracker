import 'package:go_router/go_router.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/onboarding/presentation/disclaimer_screen.dart';
import '../services/toast_service.dart';
import '../../features/settings/providers/settings_controller.dart';
import 'app_detail_routes.dart';
import 'app_shell_routes.dart';
import 'route_error_screen.dart';
import 'route_observer.dart';

part 'app_router.g.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

/// Builds the app's navigation tree and enforces the one-time disclaimer.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final bool accepted = ref.watch(
    settingsControllerProvider.select((settings) => settings.noticeAccepted),
  );
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: accepted ? '/today' : '/disclaimer',
    debugLogDiagnostics: false,
    observers: <NavigatorObserver>[ToastNavigatorObserver(), appRouteObserver],
    redirect: (BuildContext context, GoRouterState state) {
      final bool onDisclaimer = state.matchedLocation == '/disclaimer';
      if (!accepted && !onDisclaimer) return '/disclaimer';
      if (accepted && onDisclaimer) return '/today';
      if (state.matchedLocation == '/') {
        return accepted ? '/today' : '/disclaimer';
      }
      return null;
    },
    errorBuilder: (BuildContext context, GoRouterState state) {
      return const RouteErrorScreen();
    },
    routes: <RouteBase>[
      GoRoute(
        path: '/disclaimer',
        pageBuilder: (BuildContext context, GoRouterState state) =>
            const NoTransitionPage<void>(child: DisclaimerScreen()),
      ),
      buildAppShellRoute(),
      ...buildDetailRoutes(),
    ],
  );
}
