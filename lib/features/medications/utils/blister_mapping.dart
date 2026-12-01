import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/blister_slot.dart';
import '../../../domain/entities/medication.dart';

/// Maps the user's medications onto the seven-slot strip.
///
/// The repository returns newest first; the strip fills oldest first from the
/// start edge. Finished medications never occupy a slot.
BlisterStripData blisterStripFor(List<Medication> medications) {
  final List<Medication> visible =
      medications
          .where(
            (Medication medication) =>
                medication.bucket != MedicationBucket.finished,
          )
          .toList()
        ..sort((Medication a, Medication b) {
          final int byDate = a.createdAt.compareTo(b.createdAt);
          if (byDate != 0) return byDate;
          return (a.id ?? 0).compareTo(b.id ?? 0);
        });
  final List<Medication> shown = visible.take(7).toList();
  final List<BlisterSlot> slots = <BlisterSlot>[
    for (int index = 0; index < 7; index++)
      if (index < shown.length)
        BlisterSlot.filled(
          id:
              shown[index].id?.toString() ??
              shown[index].createdAt.millisecondsSinceEpoch.toString(),
          name: shown[index].name,
          accent: AccentPalette.at(shown[index].accentIndex).fill,
          state: shown[index].isPaused
              ? BlisterSlotState.paused
              : BlisterSlotState.filled,
        )
      else
        const BlisterSlot.empty(),
  ];
  return BlisterStripData(
    slots: slots,
    overflow: visible.length > 7 ? visible.length - 7 : 0,
  );
}
