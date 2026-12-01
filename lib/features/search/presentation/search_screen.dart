import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_search_field.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glass_page_scaffold.dart';
import '../../../core/widgets/skeleton.dart';
import '../providers/search_providers.dart';
import 'search_results.dart';

/// Global search across medications, doctors, and visits.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  late final TextEditingController _controller = TextEditingController(
    text: ref.read(searchQueryProvider),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final String query = ref.watch(searchQueryProvider);
    final AsyncValue<SearchResults> async = ref.watch(searchResultsProvider);

    return GlassPageScaffold(
      title: l10n.searchTitle,
      showBack: true,
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.screen,
            AppSpacing.sm,
            AppSpacing.screen,
            AppSpacing.lg,
          ),
          sliver: SliverToBoxAdapter(
            child: AppSearchField(
              controller: _controller,
              hint: l10n.searchHint,
              autofocus: true,
              clearTooltip: l10n.clear,
              onChanged: (String value) {
                ref.read(searchQueryProvider.notifier).update(value);
              },
            ),
          ),
        ),
        if (query.trim().isEmpty)
          SliverToBoxAdapter(
            child: EmptyState(
              title: l10n.searchEmptyTitle,
              body: l10n.searchEmptyBody,
            ),
          )
        else if (!async.hasValue)
          SliverPadding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.screen,
            ),
            sliver: const SliverToBoxAdapter(
              child: SkeletonList(itemCount: 2, cardHeight: 84),
            ),
          )
        else if (async.hasError && !async.hasValue)
          SliverToBoxAdapter(
            child: EmptyState(
              title: l10n.errorGeneric,
              body: l10n.errorGeneric,
              actionLabel: l10n.retry,
              onAction: () => ref.invalidate(searchResultsProvider),
            ),
          )
        else
          SearchResultsSliver(results: async.requireValue),
      ],
    );
  }
}
