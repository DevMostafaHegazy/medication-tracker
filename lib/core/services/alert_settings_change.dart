/// Applies an alert-setting change in the required order: rebuild the Android
/// channels first, then reschedule every pending alert onto the new channel.
class AlertSettingsChange {
  const AlertSettingsChange({
    required this.rebuildChannels,
    required this.reschedule,
  });

  final Future<void> Function() rebuildChannels;
  final Future<void> Function() reschedule;

  Future<void> apply() async {
    await rebuildChannels();
    await reschedule();
  }
}
