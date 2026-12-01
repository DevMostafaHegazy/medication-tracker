import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/providers/sync_service.dart';
import '../../../domain/entities/visit.dart';

part 'visit_actions.g.dart';

/// Visit mutations with reminder refreshes.
@Riverpod(keepAlive: true)
VisitActions visitActions(Ref ref) => VisitActions(ref);

/// Visit mutations with reminder synchronization.
class VisitActions {
  VisitActions(this._ref);

  final Ref _ref;

  Future<int> save(Visit visit) async {
    final int id = await _ref.read(visitRepositoryProvider).save(visit);
    unawaited(_ref.read(syncServiceProvider).sync(checkRefills: false));
    return id;
  }

  Future<void> delete(int id) async {
    await _ref.read(visitRepositoryProvider).delete(id);
    unawaited(_ref.read(syncServiceProvider).sync(checkRefills: false));
  }
}
