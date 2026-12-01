import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/history/presentation/history_screen.dart';
import '../../features/medications/presentation/medications_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/shell/presentation/app_shell.dart';
import '../../features/today/presentation/today_screen.dart';
import '../../features/visits/presentation/records_screen.dart';

final GlobalKey<NavigatorState> _todayNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'today',
);
final GlobalKey<NavigatorState> _medicationsNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'medications');
final GlobalKey<NavigatorState> _recordsNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'records');
final GlobalKey<NavigatorState> _historyNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'history');
final GlobalKey<NavigatorState> _settingsNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'settings');

/// The persistent five-tab shell route.
StatefulShellRoute buildAppShellRoute() {
  return StatefulShellRoute(
    builder: (
      BuildContext context,
      GoRouterState state,
      StatefulNavigationShell navigationShell,
    ) => AppShell(navigationShell: navigationShell),
    navigatorContainerBuilder:
        (
          BuildContext context,
          StatefulNavigationShell navigationShell,
          List<Widget> children,
        ) => AnimatedBranchContainer(
          currentIndex: navigationShell.currentIndex,
          children: children,
        ),
    branches: <StatefulShellBranch>[
      StatefulShellBranch(
        navigatorKey: _todayNavigatorKey,
        routes: <RouteBase>[
          GoRoute(
            path: '/today',
            pageBuilder: (BuildContext context, GoRouterState state) =>
                const NoTransitionPage<void>(child: TodayScreen()),
          ),
        ],
      ),
      StatefulShellBranch(
        navigatorKey: _medicationsNavigatorKey,
        routes: <RouteBase>[
          GoRoute(
            path: '/medications',
            pageBuilder: (BuildContext context, GoRouterState state) =>
                const NoTransitionPage<void>(child: MedicationsScreen()),
          ),
        ],
      ),
      StatefulShellBranch(
        navigatorKey: _recordsNavigatorKey,
        routes: <RouteBase>[
          GoRoute(
            path: '/records',
            pageBuilder: (BuildContext context, GoRouterState state) =>
                const NoTransitionPage<void>(child: RecordsScreen()),
          ),
        ],
      ),
      StatefulShellBranch(
        navigatorKey: _historyNavigatorKey,
        routes: <RouteBase>[
          GoRoute(
            path: '/history',
            pageBuilder: (BuildContext context, GoRouterState state) =>
                const NoTransitionPage<void>(child: HistoryScreen()),
          ),
        ],
      ),
      StatefulShellBranch(
        navigatorKey: _settingsNavigatorKey,
        routes: <RouteBase>[
          GoRoute(
            path: '/settings',
            pageBuilder: (BuildContext context, GoRouterState state) =>
                const NoTransitionPage<void>(child: SettingsScreen()),
          ),
        ],
      ),
    ],
  );
}
