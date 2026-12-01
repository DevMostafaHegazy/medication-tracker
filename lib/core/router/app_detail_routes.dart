import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:go_router/go_router.dart';

import '../../features/doctors/presentation/doctor_detail_screen.dart';
import '../../features/doctors/presentation/doctor_edit_screen.dart';
import '../../features/history/presentation/history_day_screen.dart';
import '../../features/medications/presentation/medication_detail_screen.dart';
import '../../features/medications/presentation/medication_edit_screen.dart';
import '../../features/onboarding/presentation/notice_screen.dart';
import '../../features/search/presentation/search_screen.dart';
import '../../features/settings/presentation/about_screen.dart';
import '../../features/settings/presentation/report_screen.dart';
import '../../features/visits/presentation/visit_detail_screen.dart';
import '../../features/visits/presentation/visit_edit_screen.dart';
import 'route_error_screen.dart';

/// Detail, form, search, report, and legal routes above the tab shell.
List<RouteBase> buildDetailRoutes() {
  return <RouteBase>[
    GoRoute(
      path: '/medications/new',
      pageBuilder: (BuildContext context, GoRouterState state) => _page(
        state,
        MedicationEditScreen(
          initialVisitId: int.tryParse(
            state.uri.queryParameters['visitId'] ?? '',
          ),
        ),
      ),
    ),
    GoRoute(
      path: '/medications/:id/edit',
      pageBuilder: (BuildContext context, GoRouterState state) => _idPage(
        context,
        state,
        (int id) => MedicationEditScreen(medicationId: id),
      ),
    ),
    GoRoute(
      path: '/medications/:id',
      pageBuilder: (BuildContext context, GoRouterState state) => _idPage(
        context,
        state,
        (int id) => MedicationDetailScreen(
          medicationId: id,
          heroTag: state.extra is String ? state.extra as String : null,
        ),
      ),
    ),
    GoRoute(
      path: '/doctors/new',
      pageBuilder: (BuildContext context, GoRouterState state) =>
          _page(state, const DoctorEditScreen()),
    ),
    GoRoute(
      path: '/doctors/:id/edit',
      pageBuilder: (BuildContext context, GoRouterState state) => _idPage(
        context,
        state,
        (int id) => DoctorEditByIdScreen(doctorId: id),
      ),
    ),
    GoRoute(
      path: '/doctors/:id',
      pageBuilder: (BuildContext context, GoRouterState state) => _idPage(
        context,
        state,
        (int id) => DoctorDetailScreen(
          doctorId: id,
          heroTag: state.extra is String ? state.extra as String : null,
        ),
      ),
    ),
    GoRoute(
      path: '/visits/new',
      pageBuilder: (BuildContext context, GoRouterState state) => _page(
        state,
        VisitEditScreen(
          initialDoctorId: int.tryParse(
            state.uri.queryParameters['doctorId'] ?? '',
          ),
        ),
      ),
    ),
    GoRoute(
      path: '/visits/:id/edit',
      pageBuilder: (BuildContext context, GoRouterState state) =>
          _idPage(context, state, (int id) => VisitEditScreen(visitId: id)),
    ),
    GoRoute(
      path: '/visits/:id',
      pageBuilder: (BuildContext context, GoRouterState state) =>
          _idPage(context, state, (int id) => VisitDetailScreen(visitId: id)),
    ),
    GoRoute(
      path: '/history/:date',
      pageBuilder: (BuildContext context, GoRouterState state) {
        final DateTime? date = DateTime.tryParse(
          state.pathParameters['date'] ?? '',
        );
        return date == null
            ? _page(state, const RouteErrorScreen())
            : _page(state, HistoryDayScreen(date: date));
      },
    ),
    GoRoute(
      path: '/search',
      pageBuilder: (BuildContext context, GoRouterState state) =>
          _page(state, const SearchScreen()),
    ),
    GoRoute(
      path: '/reports',
      pageBuilder: (BuildContext context, GoRouterState state) =>
          _page(state, const ReportScreen()),
    ),
    GoRoute(
      path: '/about/license',
      pageBuilder: (BuildContext context, GoRouterState state) =>
          _page(state, const LicenseScreen()),
    ),
    GoRoute(
      path: '/notice',
      pageBuilder: (BuildContext context, GoRouterState state) =>
          _page(state, const NoticeScreen()),
    ),
    GoRoute(
      path: '/about',
      pageBuilder: (BuildContext context, GoRouterState state) =>
          _page(state, const AboutScreen()),
    ),
  ];
}

CupertinoPage<void> _page(GoRouterState state, Widget child) {
  return CupertinoPage<void>(key: state.pageKey, child: child);
}

CupertinoPage<void> _idPage(
  BuildContext context,
  GoRouterState state,
  Widget Function(int id) builder,
) {
  final int? id = int.tryParse(state.pathParameters['id'] ?? '');
  return _page(state, id == null ? const RouteErrorScreen() : builder(id));
}
