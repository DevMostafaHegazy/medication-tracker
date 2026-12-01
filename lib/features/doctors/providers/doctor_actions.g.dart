// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doctor_actions.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Doctor mutations that also refresh visit reminder content.

@ProviderFor(doctorActions)
final doctorActionsProvider = DoctorActionsProvider._();

/// Doctor mutations that also refresh visit reminder content.

final class DoctorActionsProvider
    extends $FunctionalProvider<DoctorActions, DoctorActions, DoctorActions>
    with $Provider<DoctorActions> {
  /// Doctor mutations that also refresh visit reminder content.
  DoctorActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'doctorActionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$doctorActionsHash();

  @$internal
  @override
  $ProviderElement<DoctorActions> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DoctorActions create(Ref ref) {
    return doctorActions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DoctorActions value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DoctorActions>(value),
    );
  }
}

String _$doctorActionsHash() => r'd93efa968935b2d38df954d55ae5268d52c74072';
