// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'today_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Currently selected day in the Today week strip.

@ProviderFor(SelectedDay)
final selectedDayProvider = SelectedDayProvider._();

/// Currently selected day in the Today week strip.
final class SelectedDayProvider
    extends $NotifierProvider<SelectedDay, DateTime> {
  /// Currently selected day in the Today week strip.
  SelectedDayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedDayProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedDayHash();

  @$internal
  @override
  SelectedDay create() => SelectedDay();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$selectedDayHash() => r'4c2606408a5eb894b2ca55a5f062040f69e11aea';

/// Currently selected day in the Today week strip.

abstract class _$SelectedDay extends $Notifier<DateTime> {
  DateTime build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DateTime, DateTime>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DateTime, DateTime>,
              DateTime,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Joins medication schedules and the selected day's logs.

@ProviderFor(todayData)
final todayDataProvider = TodayDataProvider._();

/// Joins medication schedules and the selected day's logs.

final class TodayDataProvider
    extends
        $FunctionalProvider<
          AsyncValue<TodayData>,
          TodayData,
          FutureOr<TodayData>
        >
    with $FutureModifier<TodayData>, $FutureProvider<TodayData> {
  /// Joins medication schedules and the selected day's logs.
  TodayDataProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todayDataProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todayDataHash();

  @$internal
  @override
  $FutureProviderElement<TodayData> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<TodayData> create(Ref ref) {
    return todayData(ref);
  }
}

String _$todayDataHash() => r'fe27743630136880035087ec7662a74a68728064';

/// A row-level Taken/Skip asks the hero to hold its previous snapshot while
/// the bottom sheet animates. It never rebuilds the page.

@ProviderFor(TodayFreeze)
final todayFreezeProvider = TodayFreezeProvider._();

/// A row-level Taken/Skip asks the hero to hold its previous snapshot while
/// the bottom sheet animates. It never rebuilds the page.
final class TodayFreezeProvider extends $NotifierProvider<TodayFreeze, int> {
  /// A row-level Taken/Skip asks the hero to hold its previous snapshot while
  /// the bottom sheet animates. It never rebuilds the page.
  TodayFreezeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'todayFreezeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$todayFreezeHash();

  @$internal
  @override
  TodayFreeze create() => TodayFreeze();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$todayFreezeHash() => r'06674c7c5db82379363df0a705db4d8e1ad98349';

/// A row-level Taken/Skip asks the hero to hold its previous snapshot while
/// the bottom sheet animates. It never rebuilds the page.

abstract class _$TodayFreeze extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Kept only in the main isolate; background notification actions never touch
/// this provider.

@ProviderFor(LastDoseAction)
final lastDoseActionProvider = LastDoseActionProvider._();

/// Kept only in the main isolate; background notification actions never touch
/// this provider.
final class LastDoseActionProvider
    extends $NotifierProvider<LastDoseAction, LastDoseActionState?> {
  /// Kept only in the main isolate; background notification actions never touch
  /// this provider.
  LastDoseActionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'lastDoseActionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$lastDoseActionHash();

  @$internal
  @override
  LastDoseAction create() => LastDoseAction();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LastDoseActionState? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LastDoseActionState?>(value),
    );
  }
}

String _$lastDoseActionHash() => r'c858fcb184e6519400251e1db218954b2ada653f';

/// Kept only in the main isolate; background notification actions never touch
/// this provider.

abstract class _$LastDoseAction extends $Notifier<LastDoseActionState?> {
  LastDoseActionState? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LastDoseActionState?, LastDoseActionState?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LastDoseActionState?, LastDoseActionState?>,
              LastDoseActionState?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(DoseRowFlashState)
final doseRowFlashStateProvider = DoseRowFlashStateProvider._();

final class DoseRowFlashStateProvider
    extends $NotifierProvider<DoseRowFlashState, DoseRowFlash?> {
  DoseRowFlashStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'doseRowFlashStateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$doseRowFlashStateHash();

  @$internal
  @override
  DoseRowFlashState create() => DoseRowFlashState();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DoseRowFlash? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DoseRowFlash?>(value),
    );
  }
}

String _$doseRowFlashStateHash() => r'25a7fb8ba207d15c8d3df16fc504f31a2954e355';

abstract class _$DoseRowFlashState extends $Notifier<DoseRowFlash?> {
  DoseRowFlash? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DoseRowFlash?, DoseRowFlash?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DoseRowFlash?, DoseRowFlash?>,
              DoseRowFlash?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Business actions for a dose; UI only handles presentation feedback.

@ProviderFor(doseActions)
final doseActionsProvider = DoseActionsProvider._();

/// Business actions for a dose; UI only handles presentation feedback.

final class DoseActionsProvider
    extends $FunctionalProvider<DoseActions, DoseActions, DoseActions>
    with $Provider<DoseActions> {
  /// Business actions for a dose; UI only handles presentation feedback.
  DoseActionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'doseActionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$doseActionsHash();

  @$internal
  @override
  $ProviderElement<DoseActions> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DoseActions create(Ref ref) {
    return doseActions(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DoseActions value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DoseActions>(value),
    );
  }
}

String _$doseActionsHash() => r'e87cd0d8d800d6dda05d6bde205a6e1af44e47ca';
