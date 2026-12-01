// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(medications)
final medicationsProvider = MedicationsProvider._();

final class MedicationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Medication>>,
          List<Medication>,
          Stream<List<Medication>>
        >
    with $FutureModifier<List<Medication>>, $StreamProvider<List<Medication>> {
  MedicationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'medicationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$medicationsHash();

  @$internal
  @override
  $StreamProviderElement<List<Medication>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Medication>> create(Ref ref) {
    return medications(ref);
  }
}

String _$medicationsHash() => r'c41a60c36ca661323eea6b1a5e342f3a9da4c948';

@ProviderFor(medication)
final medicationProvider = MedicationFamily._();

final class MedicationProvider
    extends
        $FunctionalProvider<
          AsyncValue<Medication?>,
          Medication?,
          Stream<Medication?>
        >
    with $FutureModifier<Medication?>, $StreamProvider<Medication?> {
  MedicationProvider._({
    required MedicationFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'medicationProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$medicationHash();

  @override
  String toString() {
    return r'medicationProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Medication?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Medication?> create(Ref ref) {
    final argument = this.argument as int;
    return medication(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MedicationProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$medicationHash() => r'383c21cc8119c571c87386adb30d793d0e68a0d1';

final class MedicationFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Medication?>, int> {
  MedicationFamily._()
    : super(
        retry: null,
        name: r'medicationProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MedicationProvider call(int id) =>
      MedicationProvider._(argument: id, from: this);

  @override
  String toString() => r'medicationProvider';
}

@ProviderFor(doctors)
final doctorsProvider = DoctorsProvider._();

final class DoctorsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Doctor>>,
          List<Doctor>,
          Stream<List<Doctor>>
        >
    with $FutureModifier<List<Doctor>>, $StreamProvider<List<Doctor>> {
  DoctorsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'doctorsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$doctorsHash();

  @$internal
  @override
  $StreamProviderElement<List<Doctor>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Doctor>> create(Ref ref) {
    return doctors(ref);
  }
}

String _$doctorsHash() => r'd1d749ce1425246a88cb8cdaf2f85c553c4c99c3';

@ProviderFor(doctor)
final doctorProvider = DoctorFamily._();

final class DoctorProvider
    extends $FunctionalProvider<AsyncValue<Doctor?>, Doctor?, Stream<Doctor?>>
    with $FutureModifier<Doctor?>, $StreamProvider<Doctor?> {
  DoctorProvider._({
    required DoctorFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'doctorProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$doctorHash();

  @override
  String toString() {
    return r'doctorProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Doctor?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Doctor?> create(Ref ref) {
    final argument = this.argument as int;
    return doctor(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is DoctorProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$doctorHash() => r'2b52cce7482ee8ce55b2cdcac1da289188a66c3d';

final class DoctorFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Doctor?>, int> {
  DoctorFamily._()
    : super(
        retry: null,
        name: r'doctorProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  DoctorProvider call(int id) => DoctorProvider._(argument: id, from: this);

  @override
  String toString() => r'doctorProvider';
}

@ProviderFor(visits)
final visitsProvider = VisitsProvider._();

final class VisitsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Visit>>,
          List<Visit>,
          Stream<List<Visit>>
        >
    with $FutureModifier<List<Visit>>, $StreamProvider<List<Visit>> {
  VisitsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'visitsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$visitsHash();

  @$internal
  @override
  $StreamProviderElement<List<Visit>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Visit>> create(Ref ref) {
    return visits(ref);
  }
}

String _$visitsHash() => r'7d6cc10cc419d0b4cb66baeddcf657afdbd5e6c6';

@ProviderFor(visit)
final visitProvider = VisitFamily._();

final class VisitProvider
    extends $FunctionalProvider<AsyncValue<Visit?>, Visit?, Stream<Visit?>>
    with $FutureModifier<Visit?>, $StreamProvider<Visit?> {
  VisitProvider._({
    required VisitFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'visitProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$visitHash();

  @override
  String toString() {
    return r'visitProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Visit?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Visit?> create(Ref ref) {
    final argument = this.argument as int;
    return visit(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is VisitProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$visitHash() => r'2fb319c430c2767894ceb7d83a8c6b9b62b50df5';

final class VisitFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Visit?>, int> {
  VisitFamily._()
    : super(
        retry: null,
        name: r'visitProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  VisitProvider call(int id) => VisitProvider._(argument: id, from: this);

  @override
  String toString() => r'visitProvider';
}

@ProviderFor(doseLogsBetween)
final doseLogsBetweenProvider = DoseLogsBetweenFamily._();

final class DoseLogsBetweenProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DoseLog>>,
          List<DoseLog>,
          Stream<List<DoseLog>>
        >
    with $FutureModifier<List<DoseLog>>, $StreamProvider<List<DoseLog>> {
  DoseLogsBetweenProvider._({
    required DoseLogsBetweenFamily super.from,
    required (DateTime, DateTime) super.argument,
  }) : super(
         retry: null,
         name: r'doseLogsBetweenProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$doseLogsBetweenHash();

  @override
  String toString() {
    return r'doseLogsBetweenProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<List<DoseLog>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<DoseLog>> create(Ref ref) {
    final argument = this.argument as (DateTime, DateTime);
    return doseLogsBetween(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is DoseLogsBetweenProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$doseLogsBetweenHash() => r'ef92d0c89be50e695c9e5147ea09f2fb79681b3f';

final class DoseLogsBetweenFamily extends $Family
    with
        $FunctionalFamilyOverride<Stream<List<DoseLog>>, (DateTime, DateTime)> {
  DoseLogsBetweenFamily._()
    : super(
        retry: null,
        name: r'doseLogsBetweenProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  DoseLogsBetweenProvider call(DateTime start, DateTime end) =>
      DoseLogsBetweenProvider._(argument: (start, end), from: this);

  @override
  String toString() => r'doseLogsBetweenProvider';
}
