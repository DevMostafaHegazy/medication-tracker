import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/providers/sync_service.dart';
import '../../../domain/entities/doctor.dart';

part 'doctor_actions.g.dart';

/// Doctor mutations that also refresh visit reminder content.
@Riverpod(keepAlive: true)
DoctorActions doctorActions(Ref ref) => DoctorActions(ref);

/// Doctor mutations with reminder synchronization.
class DoctorActions {
  DoctorActions(this._ref);

  final Ref _ref;

  Future<int> save(Doctor doctor) async {
    final int id = await _ref.read(doctorRepositoryProvider).save(doctor);
    unawaited(_ref.read(syncServiceProvider).sync(checkRefills: false));
    return id;
  }

  Future<void> delete(int id) async {
    await _ref.read(doctorRepositoryProvider).delete(id);
    unawaited(_ref.read(syncServiceProvider).sync(checkRefills: false));
  }
}
