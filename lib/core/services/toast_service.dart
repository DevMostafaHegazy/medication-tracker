import 'dart:async';

import 'package:flutter/widgets.dart';

import '../theme/motion.dart';

/// The semantic kind of a glass toast.
enum ToastKind { success, info, error, action }

/// One immutable toast request. The service owns its lifetime.
@immutable
class ToastMessage {
  const ToastMessage({
    required this.message,
    required this.kind,
    this.actionLabel,
    this.onAction,
  });

  final String message;
  final ToastKind kind;
  final String? actionLabel;
  final VoidCallback? onAction;

  bool get hasAction => actionLabel != null && onAction != null;
  bool get showClose => kind == ToastKind.error;

  Duration get duration => switch (kind) {
    ToastKind.success || ToastKind.info => Motion.toastSuccess,
    ToastKind.error => Motion.toastError,
    ToastKind.action => Motion.toastAction,
  };
}

/// One app-wide toast queue of length one. A real [Timer] guarantees removal
/// even when animations are disabled or the frame monitor pauses idle motion.
class ToastService with WidgetsBindingObserver {
  ToastService._();

  static final ToastService instance = ToastService._();

  final ValueNotifier<ToastMessage?> current = ValueNotifier<ToastMessage?>(
    null,
  );

  Timer? _timer;
  bool _observing = false;

  /// Called by the persistent host once the binding and overlay are ready.
  void attach() {
    if (_observing) return;
    WidgetsBinding.instance.addObserver(this);
    _observing = true;
  }

  void success(String message) {
    _show(ToastMessage(message: message, kind: ToastKind.success));
  }

  void info(String message) {
    _show(ToastMessage(message: message, kind: ToastKind.info));
  }

  void error(String message) {
    _show(ToastMessage(message: message, kind: ToastKind.error));
  }

  void action(String message, String actionLabel, VoidCallback onAction) {
    _show(
      ToastMessage(
        message: message,
        kind: ToastKind.action,
        actionLabel: actionLabel,
        onAction: onAction,
      ),
    );
  }

  void dismiss() {
    _timer?.cancel();
    _timer = null;
    if (current.value != null) current.value = null;
  }

  void _show(ToastMessage message) {
    _timer?.cancel();
    current.value = message;
    _timer = Timer(message.duration, dismiss);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) dismiss();
  }
}

/// The only toast entry point used by the presentation and provider layers.
final ToastService toast = ToastService.instance;

/// Dismisses the current toast on every navigation change.
class ToastNavigatorObserver extends NavigatorObserver {
  ToastNavigatorObserver();

  void _dismiss() => toast.dismiss();

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _dismiss();
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _dismiss();
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _dismiss();
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    _dismiss();
  }
}
