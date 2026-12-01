import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Single source of "now" for user-visible scheduling and day boundaries.
///
/// Production keeps the system clock. Tests and the screenshot harness
/// override it with a fixed function so countdowns and day calculations are
/// deterministic. Nothing else in the app should call `DateTime.now()`
/// directly for these decisions.
final Provider<DateTime Function()> clockProvider =
    Provider<DateTime Function()>((Ref ref) => DateTime.now);
