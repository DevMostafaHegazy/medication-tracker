// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medication_actions.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Mutations for medications plus reminder and widget synchronization.

@ProviderFor(medicationActions)
final medicationActionsProvider = MedicationActionsProvider._();

/// Mutations for medications plus reminder and widget synchronization.

final class MedicationActionsProvider
    extends
        $FunctionalProvider<
          MedicationActions,
          MedicationActions,
          MedicationActions
        >
    with $Provider<MedicationActions> {
  /// Mutations for medications plus reminder and widget synchronization.
  MedicationActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'medicationActionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$medicationActionsHash();

  @$internal
  @override
  $ProviderElement<MedicationActions> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MedicationActions create(Ref ref) {
    return medicationActions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MedicationActions value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MedicationActions>(value),
    );
  }
}

String _$medicationActionsHash() => r'94dac41b0948f693f564f045ef9e208112989cfe';
