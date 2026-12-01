import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/glass_page_scaffold.dart';
import '../../../domain/entities/medication.dart';
import '../providers/medication_actions.dart';
import '../widgets/taper_plan_editor.dart';
import 'medication_form_body.dart';
import '../../../core/services/toast_service.dart';

/// Editable medication form state.
class MedicationFormScreen extends ConsumerStatefulWidget {
  const MedicationFormScreen({super.key, this.medication, this.initialVisitId});

  final Medication? medication;
  final int? initialVisitId;

  @override
  ConsumerState<MedicationFormScreen> createState() =>
      _MedicationFormScreenState();
}

class _MedicationFormScreenState extends ConsumerState<MedicationFormScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _notes;
  late final TextEditingController _pills;
  late final TextEditingController _interval;
  late final List<PhaseDraft> _phases;
  late MedicationScheduleType _scheduleType;
  late DateTime _startDate;
  DateTime? _endDate;
  late bool _ongoing;
  late List<int> _times;
  late Set<int> _weekdays;
  late int _accentIndex;
  late int? _visitId;
  bool _saving = false;

  Medication? get _existing => widget.medication;

  @override
  void initState() {
    super.initState();
    final Medication? med = _existing;
    _name = TextEditingController(text: med?.name ?? '');
    _notes = TextEditingController(text: med?.notes ?? '');
    _pills = TextEditingController(text: med?.pillsRemaining?.toString() ?? '');
    _interval = TextEditingController(
      text: (med?.intervalHours ?? 8).toString(),
    );
    _scheduleType = med?.scheduleType ?? MedicationScheduleType.fixed;
    _startDate = med?.startDate ?? DateTime.now();
    _endDate = med?.endDate;
    _ongoing = med == null || med.endDate == null;
    _times = List<int>.from(med?.times ?? <int>[8 * 60])..sort();
    _weekdays = Set<int>.from(med?.weekdays ?? <int>{DateTime.now().weekday});
    _accentIndex = med?.accentIndex ?? 0;
    _visitId = med?.visitId ?? widget.initialVisitId;
    _phases = med == null
        ? <PhaseDraft>[PhaseDraft()]
        : med.phases
              .map((MedicationPhase phase) => PhaseDraft(phase: phase))
              .toList();
    if (_phases.isEmpty) _phases.add(PhaseDraft());
  }

  @override
  void dispose() {
    _name.dispose();
    _notes.dispose();
    _pills.dispose();
    _interval.dispose();
    for (final PhaseDraft phase in _phases) {
      phase.dispose();
    }
    super.dispose();
  }

  void _addTime(int minutes) {
    if (_times.contains(minutes)) return;
    setState(() => _times = <int>[..._times, minutes]..sort());
  }

  void _removePhase(PhaseDraft phase) {
    setState(() {
      _phases.remove(phase);
      phase.dispose();
    });
  }

  Future<void> _save() async {
    final AppLocalizations l10n = context.l10n;
    if (!_formKey.currentState!.validate()) {
      toast.error(l10n.checkRequiredFields);
      return;
    }
    if (!_ongoing && _endDate == null) {
      toast.error(l10n.endDateInvalid);
      return;
    }
    if (!_ongoing && _endDate!.isBefore(_startDate)) {
      toast.error(l10n.endDateInvalid);
      return;
    }
    if (_times.isEmpty) {
      toast.error(l10n.timesRequired);
      return;
    }
    if (_scheduleType == MedicationScheduleType.weekly && _weekdays.isEmpty) {
      toast.error(l10n.weekdaysRequired);
      return;
    }
    final List<MedicationPhase> phases = _phases
        .map((PhaseDraft phase) => phase.read())
        .whereType<MedicationPhase>()
        .toList();
    if (phases.length != _phases.length || phases.isEmpty) {
      toast.error(l10n.atLeastOnePhase);
      return;
    }
    setState(() => _saving = true);
    final DateTime now = DateTime.now();
    final Medication medication = Medication(
      id: _existing?.id,
      name: _name.text.trim(),
      startDate: _startDate,
      endDate: _ongoing ? null : _endDate,
      status: _existing?.status ?? MedicationStatus.active,
      statusChangedAt: _existing?.statusChangedAt,
      scheduleType: _scheduleType,
      times: _scheduleType == MedicationScheduleType.interval
          ? <int>[_times.first]
          : _times,
      intervalHours: int.tryParse(_interval.text.trim()) ?? 8,
      weekdays: _weekdays,
      pillsRemaining: _pills.text.trim().isEmpty
          ? null
          : int.tryParse(_pills.text.trim()),
      accentIndex: _accentIndex,
      notes: _notes.text.trim(),
      visitId: _visitId,
      refillAlerted: false,
      phases: phases,
      createdAt: _existing?.createdAt ?? now,
      updatedAt: now,
    );
    try {
      final int id = await ref.read(medicationActionsProvider).save(medication);
      if (!mounted) return;
      final String saved = l10n.medicationSaved;
      Navigator.of(context).pop(id);
      toast.success(saved);
    } on Exception {
      if (!mounted) return;
      setState(() => _saving = false);
      toast.error(l10n.errorGeneric);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return GlassPageScaffold(
      title: _existing == null
          ? l10n.addMedicationTitle
          : l10n.editMedicationTitle,
      showBack: true,
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.screen,
          ),
          sliver: MedicationFormBody(
            formKey: _formKey,
            name: _name,
            notes: _notes,
            pills: _pills,
            interval: _interval,
            phases: _phases,
            scheduleType: _scheduleType,
            startDate: _startDate,
            endDate: _endDate,
            ongoing: _ongoing,
            visitId: _visitId,
            times: _times,
            weekdays: _weekdays,
            accentIndex: _accentIndex,
            saving: _saving,
            onAccentChanged: (int index) =>
                setState(() => _accentIndex = index),
            onScheduleTypeChanged: (MedicationScheduleType type) {
              setState(() {
                _scheduleType = type;
                if (type == MedicationScheduleType.interval &&
                    _times.length > 1) {
                  _times = <int>[_times.first];
                }
              });
            },
            onAddTime: _addTime,
            onRemoveTime: (int minutes) {
              setState(() => _times.remove(minutes));
            },
            onSetFirstTime: (int minutes) {
              setState(() => _times = <int>[minutes]);
            },
            onEditTime: (int oldMinutes, int newMinutes) {
              setState(() {
                _times.remove(oldMinutes);
                if (!_times.contains(newMinutes)) _times.add(newMinutes);
                _times.sort();
              });
            },
            onToggleWeekday: (int day) {
              setState(() {
                if (!_weekdays.add(day)) _weekdays.remove(day);
              });
            },
            onAddPhase: () => setState(() => _phases.add(PhaseDraft())),
            onRemovePhase: _removePhase,
            onStartChanged: (DateTime date) {
              setState(() {
                _startDate = date;
                if (_endDate != null && _endDate!.isBefore(date)) {
                  _endDate = date;
                }
              });
            },
            onEndChanged: (DateTime date) => setState(() => _endDate = date),
            onOngoingChanged: (bool value) {
              setState(() {
                _ongoing = value;
                _endDate = value ? null : (_endDate ?? _startDate);
              });
            },
            onVisitChanged: (int? id) => setState(() => _visitId = id),
            onSave: _save,
          ),
        ),
      ],
    );
  }
}
