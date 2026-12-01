import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/providers/content_providers.dart';
import '../../../domain/entities/doctor.dart';
import '../../../domain/entities/medication.dart';
import '../../../domain/entities/visit.dart';

part 'search_providers.g.dart';

/// Query entered in the global search screen.
@Riverpod(keepAlive: true)
class SearchQuery extends _$SearchQuery {
  @override
  String build() => '';

  void update(String value) => state = value;
}

/// Grouped local search results across all record types.
class SearchResults {
  const SearchResults({
    required this.medications,
    required this.doctors,
    required this.visits,
    required this.visitDoctors,
  });

  final List<Medication> medications;
  final List<Doctor> doctors;
  final List<Visit> visits;
  final Map<int, Doctor> visitDoctors;

  bool get isEmpty => medications.isEmpty && doctors.isEmpty && visits.isEmpty;
}

/// Case-insensitive local search with no network dependency.
@riverpod
Future<SearchResults> searchResults(Ref ref) async {
  final String query = ref.watch(searchQueryProvider).trim().toLowerCase();
  if (query.isEmpty) {
    return const SearchResults(
      medications: <Medication>[],
      doctors: <Doctor>[],
      visits: <Visit>[],
      visitDoctors: <int, Doctor>{},
    );
  }
  final List<Medication> medications = await ref.watch(
    medicationsProvider.future,
  );
  final List<Doctor> doctors = await ref.watch(doctorsProvider.future);
  final List<Visit> visits = await ref.watch(visitsProvider.future);
  final Map<int, Doctor> doctorById = <int, Doctor>{
    for (final Doctor doctor in doctors) doctor.id!: doctor,
  };
  bool matches(Iterable<String?> values) {
    return values.any(
      (String? value) => value != null && value.toLowerCase().contains(query),
    );
  }

  return SearchResults(
    medications: medications
        .where(
          (Medication medication) =>
              matches(<String?>[medication.name, medication.notes]),
        )
        .toList(),
    doctors: doctors
        .where(
          (Doctor doctor) => matches(<String?>[
            doctor.name,
            doctor.specialty,
            doctor.clinic,
            doctor.address,
            doctor.notes,
          ]),
        )
        .toList(),
    visits: visits.where((Visit visit) {
      final Doctor? doctor = doctorById[visit.doctorId];
      return matches(<String?>[
        visit.reason,
        visit.notes,
        doctor?.name,
        doctor?.specialty,
      ]);
    }).toList(),
    visitDoctors: doctorById,
  );
}
