import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/doctor.dart';
import '../../domain/entities/dose.dart';
import '../../domain/entities/medication.dart';
import '../../domain/entities/visit.dart';
import 'app_providers.dart';

part 'content_providers.g.dart';

@riverpod
Stream<List<Medication>> medications(Ref ref) {
  return ref.watch(medicationRepositoryProvider).watchAll();
}

@riverpod
Stream<Medication?> medication(Ref ref, int id) {
  return ref
      .watch(medicationRepositoryProvider)
      .watchAll()
      .map(
        (List<Medication> items) => _firstOrNull(
          items.where((Medication medication) => medication.id == id),
        ),
      );
}

@riverpod
Stream<List<Doctor>> doctors(Ref ref) {
  return ref.watch(doctorRepositoryProvider).watchAll();
}

@riverpod
Stream<Doctor?> doctor(Ref ref, int id) {
  return ref
      .watch(doctorRepositoryProvider)
      .watchAll()
      .map(
        (List<Doctor> items) =>
            _firstOrNull(items.where((Doctor doctor) => doctor.id == id)),
      );
}

@riverpod
Stream<List<Visit>> visits(Ref ref) {
  return ref.watch(visitRepositoryProvider).watchAll();
}

@riverpod
Stream<Visit?> visit(Ref ref, int id) {
  return ref
      .watch(visitRepositoryProvider)
      .watchAll()
      .map(
        (List<Visit> items) =>
            _firstOrNull(items.where((Visit visit) => visit.id == id)),
      );
}

T? _firstOrNull<T>(Iterable<T> items) {
  for (final T item in items) {
    return item;
  }
  return null;
}

@riverpod
Stream<List<DoseLog>> doseLogsBetween(Ref ref, DateTime start, DateTime end) {
  return ref.watch(doseRepositoryProvider).watchBetween(start, end);
}
