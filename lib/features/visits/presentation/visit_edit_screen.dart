import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/content_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glass_page_scaffold.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../domain/entities/visit.dart';
import 'visit_form_screen.dart';

/// Add or edit a visit with prescription images and a next-visit reminder.
class VisitEditScreen extends ConsumerWidget {
  const VisitEditScreen({super.key, this.visitId, this.initialDoctorId});

  final int? visitId;
  final int? initialDoctorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    if (visitId == null) {
      return VisitFormScreen(initialDoctorId: initialDoctorId);
    }
    final AsyncValue<Visit?> async = ref.watch(visitProvider(visitId!));
    if (async.hasError && !async.hasValue) {
      return _VisitMessagePage(
        title: l10n.editVisitTitle,
        message: l10n.errorGeneric,
      );
    }
    if (!async.hasValue) {
      return GlassPageScaffold(
        title: l10n.editVisitTitle,
        showBack: true,
        slivers: <Widget>[
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.screen),
            sliver: const SliverToBoxAdapter(child: SkeletonList()),
          ),
        ],
      );
    }
    final Visit? visit = async.requireValue;
    if (visit == null) {
      return _VisitMessagePage(
        title: l10n.editVisitTitle,
        message: l10n.errorNotFound,
      );
    }
    return VisitFormScreen(visit: visit);
  }
}

class _VisitMessagePage extends StatelessWidget {
  const _VisitMessagePage({required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return GlassPageScaffold(
      title: title,
      showBack: true,
      slivers: <Widget>[
        SliverToBoxAdapter(
          child: EmptyState(title: message, body: message),
        ),
      ],
    );
  }
}
