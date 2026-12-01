import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/providers/sync_service.dart';
import '../../../core/services/backup_service.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/glass_page_scaffold.dart';
import '../../../core/widgets/glass_sheet.dart';
import '../providers/settings_controller.dart';
import 'settings_body.dart';
import '../../../core/services/toast_service.dart';

/// All app preferences, permissions, backup, reporting, and legal links.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _lockBusy = false;
  String? _busyAction;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return GlassPageScaffold(
      title: l10n.settingsTitle,
      hasTabBar: true,
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.screen,
          ),
          sliver: SettingsBody(
            lockBusy: _lockBusy,
            busyAction: _busyAction,
            onAppLockChanged: _setAppLock,
            onBackup: () => _backup(l10n),
            onRestore: () => _restore(l10n),
          ),
        ),
      ],
    );
  }

  Future<void> _setAppLock(bool enabled) async {
    final AppLocalizations l10n = context.l10n;
    if (!enabled) {
      await ref.read(settingsControllerProvider.notifier).setAppLock(false);
      if (mounted) toast.success(l10n.appLockDisabled);
      return;
    }
    setState(() => _lockBusy = true);
    final auth = ref.read(authServiceProvider);
    final bool available = await auth.isAvailable();
    if (!available) {
      if (mounted) {
        setState(() => _lockBusy = false);
        toast.error(l10n.appLockUnavailable);
      }
      return;
    }
    final bool success = await auth.authenticate(l10n.appLockPrompt);
    if (!mounted) return;
    setState(() => _lockBusy = false);
    if (!success) {
      toast.error(l10n.authFailed);
      return;
    }
    await ref.read(settingsControllerProvider.notifier).setAppLock(true);
    if (mounted) toast.success(l10n.appLockEnabled);
  }

  Future<void> _backup(AppLocalizations l10n) async {
    setState(() => _busyAction = 'backup');
    try {
      await BackupService().createBackup(ref.read(databaseProvider), l10n);
      if (mounted) toast.success(l10n.backupCreated);
    } on Exception {
      if (mounted) toast.error(l10n.backupFailed);
    } finally {
      if (mounted) setState(() => _busyAction = null);
    }
  }

  Future<void> _restore(AppLocalizations l10n) async {
    final bool confirmed = await showGlassConfirmDialog(
      context: context,
      title: l10n.restoreConfirmTitle,
      message: l10n.restoreConfirmBody,
      cancelLabel: l10n.cancel,
      confirmLabel: l10n.restoreAction,
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    setState(() => _busyAction = 'restore');
    try {
      final bool restored = await BackupService().restoreBackup(
        db: ref.read(databaseProvider),
      );
      if (!restored || !mounted) return;
      await ref.read(syncServiceProvider).sync(checkRefills: false);
      if (mounted) toast.success(l10n.restoreSuccess);
    } on BackupValidationException {
      if (mounted) toast.error(l10n.invalidBackup);
    } on Exception {
      if (mounted) toast.error(l10n.restoreFailed);
    } finally {
      if (mounted) setState(() => _busyAction = null);
    }
  }
}
