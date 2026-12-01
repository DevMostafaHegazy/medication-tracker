import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/haptics.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/glass_container.dart';
import '../providers/settings_controller.dart';
import '../../../core/theme/app_shapes.dart';

/// Opaque lock overlay that requires biometrics or the device PIN.
class AppLockGate extends ConsumerWidget {
  const AppLockGate({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool enabled = ref.watch(
      settingsControllerProvider.select((settings) => settings.appLock),
    );
    return _LockSurface(enabled: enabled, child: child);
  }
}

class _LockSurface extends ConsumerStatefulWidget {
  const _LockSurface({required this.enabled, required this.child});

  final bool enabled;
  final Widget child;

  @override
  ConsumerState<_LockSurface> createState() => _LockSurfaceState();
}

class _LockSurfaceState extends ConsumerState<_LockSurface>
    with WidgetsBindingObserver {
  bool _locked = false;
  bool _authenticating = false;
  bool _authFailed = false;
  bool _wasBackgrounded = false;
  late bool _enabled = widget.enabled;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _locked = widget.enabled;
    if (_locked) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _authenticate());
    }
  }

  @override
  void didUpdateWidget(covariant _LockSurface oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.enabled && widget.enabled) {
      _locked = false;
    } else if (oldWidget.enabled && !widget.enabled) {
      _locked = false;
    }
    _enabled = widget.enabled;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_enabled || _authenticating) return;
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      _wasBackgrounded = true;
      if (!_locked) {
        setState(() => _locked = true);
      }
    } else if (state == AppLifecycleState.resumed && _wasBackgrounded) {
      _wasBackgrounded = false;
      setState(() => _locked = true);
      unawaited(_authenticate());
    }
  }

  Future<void> _authenticate() async {
    if (_authenticating) return;
    final AppLocalizations l10n = context.l10n;
    final auth = ref.read(authServiceProvider);
    if (!await auth.isAvailable()) {
      if (mounted) setState(() => _locked = false);
      return;
    }
    if (!mounted) return;
    setState(() {
      _authenticating = true;
      _authFailed = false;
    });
    final bool success = await auth.authenticate(l10n.unlockReason);
    if (!mounted) return;
    setState(() {
      _authenticating = false;
      _authFailed = !success;
      _locked = !success;
    });
    if (success) Haptics.success();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        TickerMode(
          enabled: !_locked,
          child: ExcludeSemantics(
            excluding: _locked,
            child: IgnorePointer(ignoring: _locked, child: widget.child),
          ),
        ),
        if (_locked)
          Positioned.fill(
            child: _LockScreen(
              authenticating: _authenticating,
              authFailed: _authFailed,
              onUnlock: _authenticate,
            ),
          ),
      ],
    );
  }
}

class _LockScreen extends StatelessWidget {
  const _LockScreen({
    required this.authenticating,
    required this.authFailed,
    required this.onUnlock,
  });

  final bool authenticating;
  final bool authFailed;
  final VoidCallback onUnlock;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return ColoredBox(
      color: context.appColors.background,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                LightGlass(
                  width: 82,
                  height: 82,
                  borderRadius: AppShapes.cardRadius,
                  selected: true,
                  tint: context.appColors.hero,
                  tintStrength: 0.34,
                  child: Center(
                    child: Icon(
                      CupertinoIcons.lock_fill,
                      size: 34,
                      color: context.appColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  l10n.unlockTitle,
                  textAlign: TextAlign.center,
                  style: context.texts.headlineSmall,
                ),
                const SizedBox(height: AppSpacing.sm),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 320),
                  child: Text(
                    l10n.unlockReason,
                    textAlign: TextAlign.center,
                    style: context.texts.bodyMedium,
                  ),
                ),
                if (authFailed) ...<Widget>[
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    l10n.authFailed,
                    textAlign: TextAlign.center,
                    style: context.texts.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.xl),
                PrimaryButton(
                  label: l10n.unlockButton,
                  icon: CupertinoIcons.lock_open,
                  busy: authenticating,
                  onPressed: authenticating ? null : onUnlock,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
