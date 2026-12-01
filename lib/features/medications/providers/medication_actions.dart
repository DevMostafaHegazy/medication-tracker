import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/providers/sync_service.dart';
import '../../../domain/entities/medication.dart';
import '../../../domain/repositories/medication_repository.dart';

part 'medication_actions.g.dart';

/// Mutations for medications plus reminder and widget synchronization.
@Riverpod(keepAlive: true)
MedicationActions medicationActions(Ref ref) => MedicationActions(ref);

/// Medication mutations with reminder synchronization.
class MedicationActions {
  MedicationActions(this._ref);

  final Ref _ref;

  MedicationRepository get _repository =>
      _ref.read(medicationRepositoryProvider);

  Future<int> save(Medication medication) async {
    final int id = await _repository.save(medication);
    unawaited(_ref.read(syncServiceProvider).sync(checkRefills: true));
    return id;
  }

  Future<void> setStatus(int id, MedicationStatus status) async {
    await _repository.setStatus(id, status);
    unawaited(_ref.read(syncServiceProvider).sync(checkRefills: false));
  }

  Future<void> delete(int id) async {
    await _repository.delete(id);
    unawaited(_ref.read(syncServiceProvider).sync(checkRefills: false));
  }
}
