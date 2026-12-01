// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Overridden in `main` with the opened database connection.

@ProviderFor(database)
final databaseProvider = DatabaseProvider._();

/// Overridden in `main` with the opened database connection.

final class DatabaseProvider
    extends $FunctionalProvider<AppDatabase, AppDatabase, AppDatabase>
    with $Provider<AppDatabase> {
  /// Overridden in `main` with the opened database connection.
  DatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'databaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$databaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase create(Ref ref) {
    return database(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase>(value),
    );
  }
}

String _$databaseHash() => r'b06f9fc7e476eba28445488b37b1bbd2cced742c';

/// Overridden in `main` with loaded preferences.

@ProviderFor(settingsStore)
final settingsStoreProvider = SettingsStoreProvider._();

/// Overridden in `main` with loaded preferences.

final class SettingsStoreProvider
    extends $FunctionalProvider<SettingsStore, SettingsStore, SettingsStore>
    with $Provider<SettingsStore> {
  /// Overridden in `main` with loaded preferences.
  SettingsStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'settingsStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$settingsStoreHash();

  @$internal
  @override
  $ProviderElement<SettingsStore> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SettingsStore create(Ref ref) {
    return settingsStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SettingsStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SettingsStore>(value),
    );
  }
}

String _$settingsStoreHash() => r'f366acbc165bd10d6ad93a8bde6c4f615936aef6';

@ProviderFor(medicationRepository)
final medicationRepositoryProvider = MedicationRepositoryProvider._();

final class MedicationRepositoryProvider
    extends
        $FunctionalProvider<
          MedicationRepository,
          MedicationRepository,
          MedicationRepository
        >
    with $Provider<MedicationRepository> {
  MedicationRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'medicationRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$medicationRepositoryHash();

  @$internal
  @override
  $ProviderElement<MedicationRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MedicationRepository create(Ref ref) {
    return medicationRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MedicationRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MedicationRepository>(value),
    );
  }
}

String _$medicationRepositoryHash() =>
    r'0e3b0eeeb248446d009f1f9053cbb4fd248d51b2';

@ProviderFor(doseRepository)
final doseRepositoryProvider = DoseRepositoryProvider._();

final class DoseRepositoryProvider
    extends $FunctionalProvider<DoseRepository, DoseRepository, DoseRepository>
    with $Provider<DoseRepository> {
  DoseRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'doseRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$doseRepositoryHash();

  @$internal
  @override
  $ProviderElement<DoseRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DoseRepository create(Ref ref) {
    return doseRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DoseRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DoseRepository>(value),
    );
  }
}

String _$doseRepositoryHash() => r'0e726261951c2813a7ec26887d15374d0b8329ea';

@ProviderFor(doctorRepository)
final doctorRepositoryProvider = DoctorRepositoryProvider._();

final class DoctorRepositoryProvider
    extends
        $FunctionalProvider<
          DoctorRepository,
          DoctorRepository,
          DoctorRepository
        >
    with $Provider<DoctorRepository> {
  DoctorRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'doctorRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$doctorRepositoryHash();

  @$internal
  @override
  $ProviderElement<DoctorRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DoctorRepository create(Ref ref) {
    return doctorRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DoctorRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DoctorRepository>(value),
    );
  }
}

String _$doctorRepositoryHash() => r'd77f90f90077f3cf7258d48e026a6b558b86e135';

@ProviderFor(visitRepository)
final visitRepositoryProvider = VisitRepositoryProvider._();

final class VisitRepositoryProvider
    extends
        $FunctionalProvider<VisitRepository, VisitRepository, VisitRepository>
    with $Provider<VisitRepository> {
  VisitRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'visitRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$visitRepositoryHash();

  @$internal
  @override
  $ProviderElement<VisitRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  VisitRepository create(Ref ref) {
    return visitRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VisitRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VisitRepository>(value),
    );
  }
}

String _$visitRepositoryHash() => r'7c05d36baabafde77b5e6d552db4f1c925caea44';

@ProviderFor(authService)
final authServiceProvider = AuthServiceProvider._();

final class AuthServiceProvider
    extends $FunctionalProvider<AuthService, AuthService, AuthService>
    with $Provider<AuthService> {
  AuthServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authServiceHash();

  @$internal
  @override
  $ProviderElement<AuthService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthService create(Ref ref) {
    return authService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthService>(value),
    );
  }
}

String _$authServiceHash() => r'21d842d4dceafa3d239c0196a0f2b890d37c0b71';

@ProviderFor(imageStorageService)
final imageStorageServiceProvider = ImageStorageServiceProvider._();

final class ImageStorageServiceProvider
    extends
        $FunctionalProvider<
          ImageStorageService,
          ImageStorageService,
          ImageStorageService
        >
    with $Provider<ImageStorageService> {
  ImageStorageServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'imageStorageServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$imageStorageServiceHash();

  @$internal
  @override
  $ProviderElement<ImageStorageService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ImageStorageService create(Ref ref) {
    return imageStorageService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImageStorageService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ImageStorageService>(value),
    );
  }
}

String _$imageStorageServiceHash() =>
    r'd0f2e75d7bc734b97b25ddca18a3b75018103220';

@ProviderFor(phoneService)
final phoneServiceProvider = PhoneServiceProvider._();

final class PhoneServiceProvider
    extends $FunctionalProvider<PhoneService, PhoneService, PhoneService>
    with $Provider<PhoneService> {
  PhoneServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'phoneServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$phoneServiceHash();

  @$internal
  @override
  $ProviderElement<PhoneService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PhoneService create(Ref ref) {
    return phoneService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PhoneService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PhoneService>(value),
    );
  }
}

String _$phoneServiceHash() => r'b08590ebeee1ee4ddf9e534529e7c1e56e53d8d8';
