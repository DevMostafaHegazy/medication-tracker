import 'package:audioplayers/audioplayers.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/alert_sounds.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers/sync_service.dart';
import '../../../core/services/notification_service.dart';
import '../../../core/services/notification_show_actions.dart';
import '../../../core/services/toast_service.dart';
import '../../../core/settings/app_settings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/light_glass.dart';
import '../../../core/widgets/press_scale.dart';
import '../../medications/widgets/form_components.dart';
import '../providers/settings_controller.dart';
import 'notification_settings.dart';
import 'settings_rows.dart';

/// Selectable alert tone, persistence, vibration, and a real test alert.
class AlertSoundSettingsSection extends ConsumerStatefulWidget {
  const AlertSoundSettingsSection({super.key});

  @override
  ConsumerState<AlertSoundSettingsSection> createState() =>
      _AlertSoundSettingsSectionState();
}

class _AlertSoundSettingsSectionState
    extends ConsumerState<AlertSoundSettingsSection> {
  final AudioPlayer _preview = AudioPlayer();
  String? _playingId;
  bool _testing = false;

  @override
  void dispose() {
    _preview.stop();
    _preview.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppSettings settings = ref.watch(settingsControllerProvider);
    final List<AlertSound> sounds = AlertSounds.forPlatform(
      defaultTargetPlatform,
    );
    return FormSection(
      title: l10n.alertSound,
      subtitle: l10n.alertSoundDescription,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          for (final AlertSound sound in sounds) ...<Widget>[
            _SoundRow(
              sound: sound,
              selected: settings.alertSoundId == sound.id,
              playing: _playingId == sound.id,
              onTap: () => _selectSound(sound),
            ),
            if (sound != sounds.last) const SizedBox(height: AppSpacing.xs),
          ],
          const SizedBox(height: AppSpacing.lg),
          SettingsSwitchRow(
            title: l10n.alertKeepRinging,
            subtitle: l10n.alertKeepRingingDescription,
            value: settings.alertKeepRinging,
            onChanged: (bool value) async {
              await ref
                  .read(settingsControllerProvider.notifier)
                  .setAlertKeepRinging(value);
              await ref.read(syncServiceProvider).applyAlertSettings();
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          SettingsSwitchRow(
            title: l10n.alertVibrate,
            subtitle: l10n.alertVibrateDescription,
            value: settings.alertVibrate,
            onChanged: (bool value) async {
              await ref
                  .read(settingsControllerProvider.notifier)
                  .setAlertVibrate(value);
              await ref.read(syncServiceProvider).applyAlertSettings();
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(
            label: l10n.sendTestAlert,
            icon: CupertinoIcons.bell,
            busy: _testing,
            onPressed: _testing ? null : () => _sendTest(l10n),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            l10n.alertSoundHint,
            style: context.texts.bodySmall?.copyWith(
              color: context.appColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          SettingsActionRow(
            icon: CupertinoIcons.battery_75_percent,
            title: l10n.batteryGuidance,
            subtitle: l10n.batteryGuidanceDescription,
            onTap: () => showBatteryGuidance(context, l10n),
          ),
        ],
      ),
    );
  }

  Future<void> _selectSound(AlertSound sound) async {
    await _preview.stop();
    _playingId = null;
    final String? assetPath = sound.assetPath;
    if (assetPath != null && mounted) {
      _playingId = sound.id;
      if (mounted) setState(() {});
      try {
        await _preview.play(AssetSource(assetPath.replaceFirst('assets/', '')));
      } on Exception {
        // A preview failure must not block the selected setting.
      }
    } else if (mounted) {
      setState(() {});
    }
    await ref.read(settingsControllerProvider.notifier).setAlertSound(sound.id);
    await ref.read(syncServiceProvider).applyAlertSettings();
  }

  Future<void> _sendTest(AppLocalizations l10n) async {
    final AppSettings settings = ref.read(settingsControllerProvider);
    setState(() => _testing = true);
    try {
      await NotificationService.instance.showTestDose(
        l10n: l10n,
        sound: settings.alertSound,
        persistent: settings.alertKeepRinging,
        vibrate: settings.alertVibrate,
      );
      if (mounted) toast.success(l10n.alertTestSent);
    } on Exception {
      if (mounted) toast.error(l10n.alertTestFailed);
    } finally {
      if (mounted) setState(() => _testing = false);
    }
  }
}

class _SoundRow extends StatelessWidget {
  const _SoundRow({
    required this.sound,
    required this.selected,
    required this.playing,
    required this.onTap,
  });

  final AlertSound sound;
  final bool selected;
  final bool playing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final String label = alertSoundLabel(l10n, sound);
    return Semantics(
      button: true,
      selected: selected,
      child: PressScale(
        onTap: onTap,
        child: LightGlass(
          width: double.infinity,
          selected: selected,
          borderRadius: const BorderRadius.all(Radius.circular(14)),
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            children: <Widget>[
              Expanded(child: Text(label, style: context.texts.titleSmall)),
              if (sound.canPreview)
                Icon(
                  playing
                      ? CupertinoIcons.speaker_3_fill
                      : CupertinoIcons.play_circle,
                  size: 18,
                  color: context.appColors.textSecondary,
                ),
              const SizedBox(width: AppSpacing.sm),
              Icon(
                selected
                    ? CupertinoIcons.check_mark_circled_solid
                    : CupertinoIcons.circle,
                size: 20,
                color: selected
                    ? context.appColors.textPrimary
                    : context.appColors.outline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Uses the registry's stable key so adding a sound only changes the registry
/// and the two ARB files.
String alertSoundLabel(AppLocalizations l10n, AlertSound sound) {
  return switch (sound.labelKey) {
    'alertSoundPolite' => l10n.alertSoundPolite,
    'alertSoundSystem' => l10n.alertSoundSystem,
    'alertSoundVibration' => l10n.alertSoundVibration,
    _ => sound.id,
  };
}
