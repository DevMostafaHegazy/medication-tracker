import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../widgets/empty_state.dart';

/// Error shown when a route or an id parameter cannot be resolved.
class RouteErrorScreen extends StatelessWidget {
  const RouteErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: EmptyState(title: l10n.errorNotFound, body: l10n.errorGeneric),
        ),
      ),
    );
  }
}
