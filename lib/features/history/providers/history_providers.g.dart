// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Selected month in the history calendar.

@ProviderFor(SelectedMonth)
final selectedMonthProvider = SelectedMonthProvider._();

/// Selected month in the history calendar.
final class SelectedMonthProvider
    extends $NotifierProvider<SelectedMonth, DateTime> {
  /// Selected month in the history calendar.
  SelectedMonthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedMonthProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedMonthHash();

  @$internal
  @override
  SelectedMonth create() => SelectedMonth();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$selectedMonthHash() => r'4028e15ef857319c7e9074e8ceb6762b4c3e0d63';

/// Selected month in the history calendar.

abstract class _$SelectedMonth extends $Notifier<DateTime> {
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

/// Calendar and adherence data for the selected month.

@ProviderFor(historyMonth)
final historyMonthProvider = HistoryMonthProvider._();

/// Calendar and adherence data for the selected month.

final class HistoryMonthProvider
    extends
        $FunctionalProvider<
          AsyncValue<MonthHistory>,
          MonthHistory,
          FutureOr<MonthHistory>
        >
    with $FutureModifier<MonthHistory>, $FutureProvider<MonthHistory> {
  /// Calendar and adherence data for the selected month.
  HistoryMonthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'historyMonthProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$historyMonthHash();

  @$internal
  @override
  $FutureProviderElement<MonthHistory> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<MonthHistory> create(Ref ref) {
    return historyMonth(ref);
  }
}

String _$historyMonthHash() => r'ea08b8fc5fb165c19bc868c683e04fd2129ee722';

/// One day's dose records for history details.

@ProviderFor(historyDay)
final historyDayProvider = HistoryDayFamily._();

/// One day's dose records for history details.

final class HistoryDayProvider
    extends
        $FunctionalProvider<
          AsyncValue<DayHistory>,
          DayHistory,
          FutureOr<DayHistory>
        >
    with $FutureModifier<DayHistory>, $FutureProvider<DayHistory> {
  /// One day's dose records for history details.
  HistoryDayProvider._({
    required HistoryDayFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'historyDayProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$historyDayHash();

  @override
  String toString() {
    return r'historyDayProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<DayHistory> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<DayHistory> create(Ref ref) {
    final argument = this.argument as DateTime;
    return historyDay(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is HistoryDayProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$historyDayHash() => r'6f0dc7adea5665fee44fdf9100ffc81d9bc0587e';

/// One day's dose records for history details.

final class HistoryDayFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<DayHistory>, DateTime> {
  HistoryDayFamily._()
    : super(
        retry: null,
        name: r'historyDayProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// One day's dose records for history details.

  HistoryDayProvider call(DateTime date) =>
      HistoryDayProvider._(argument: date, from: this);

  @override
  String toString() => r'historyDayProvider';
}
