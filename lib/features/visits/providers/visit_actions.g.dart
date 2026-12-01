// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visit_actions.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Visit mutations with reminder refreshes.

@ProviderFor(visitActions)
final visitActionsProvider = VisitActionsProvider._();

/// Visit mutations with reminder refreshes.

final class VisitActionsProvider
    extends $FunctionalProvider<VisitActions, VisitActions, VisitActions>
    with $Provider<VisitActions> {
  /// Visit mutations with reminder refreshes.
  VisitActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'visitActionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$visitActionsHash();

  @$internal
  @override
  $ProviderElement<VisitActions> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  VisitActions create(Ref ref) {
    return visitActions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VisitActions value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VisitActions>(value),
    );
  }
}

String _$visitActionsHash() => r'666b08e6d5f9b56f31a64e191ccaa265f9cf094c';
