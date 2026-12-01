import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../theme/app_typography.dart';
import '../utils/app_date_format.dart';
import '../utils/haptics.dart';
import 'app_buttons.dart';
import 'glass_container.dart';
import 'glass_sheet.dart';

/// Date picker in a Liquid Glass sheet using native-feeling wheels.
Future<DateTime?> showAppDatePicker({
  required BuildContext context,
  required DateTime initialDate,
  DateTime? firstDate,
  DateTime? lastDate,
}) {
  final AppLocalizations l10n = context.l10n;
  final DateTime first = firstDate ?? DateTime(1900);
  final DateTime last = lastDate ?? DateTime(2100);
  final DateTime start = _clamp(initialDate, first, last);
  return showGlassSheet<DateTime>(
    context: context,
    builder: (BuildContext sheetContext) {
      return _DateWheelPicker(
        initialDate: start,
        firstDate: first,
        lastDate: last,
        title: l10n.selectDate,
        cancelLabel: l10n.cancel,
        doneLabel: l10n.done,
        onDone: (DateTime value) => Navigator.of(sheetContext).pop(value),
        onCancel: () => Navigator.of(sheetContext).pop(),
      );
    },
  );
}

/// Time picker in a Liquid Glass sheet using the same wheel language.
Future<TimeOfDay?> showAppTimePicker({
  required BuildContext context,
  required TimeOfDay initialTime,
}) {
  final AppLocalizations l10n = context.l10n;
  return showGlassSheet<TimeOfDay>(
    context: context,
    builder: (BuildContext sheetContext) {
      return _TimeWheelPicker(
        initialTime: initialTime,
        title: l10n.times,
        cancelLabel: l10n.cancel,
        doneLabel: l10n.done,
        onDone: (TimeOfDay value) => Navigator.of(sheetContext).pop(value),
        onCancel: () => Navigator.of(sheetContext).pop(),
      );
    },
  );
}

class _DateWheelPicker extends StatefulWidget {
  const _DateWheelPicker({
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
    required this.title,
    required this.cancelLabel,
    required this.doneLabel,
    required this.onDone,
    required this.onCancel,
  });

  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;
  final String title;
  final String cancelLabel;
  final String doneLabel;
  final ValueChanged<DateTime> onDone;
  final VoidCallback onCancel;

  @override
  State<_DateWheelPicker> createState() => _DateWheelPickerState();
}

class _DateWheelPickerState extends State<_DateWheelPicker> {
  late final List<int> _years = <int>[
    for (int year = widget.firstDate.year; year <= widget.lastDate.year; year++)
      year,
  ];
  late int _yearIndex = _years.indexOf(widget.initialDate.year);
  late int _monthIndex = widget.initialDate.month - 1;
  late int _dayIndex = widget.initialDate.day - 1;

  int get _daysInMonth => DateTime(_years[_yearIndex], _monthIndex + 1, 0).day;

  @override
  void initState() {
    super.initState();
    if (_yearIndex < 0) _yearIndex = 0;
    if (_dayIndex >= _daysInMonth) _dayIndex = _daysInMonth - 1;
  }

  DateTime get _value =>
      DateTime(_years[_yearIndex], _monthIndex + 1, _dayIndex + 1);

  @override
  Widget build(BuildContext context) {
    final String language = Localizations.localeOf(context).languageCode;
    final List<String> months = AppDate.date(
      'MMMM',
      language,
    ).dateSymbols.MONTHS;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(widget.title, style: context.texts.titleLarge),
        const SizedBox(height: AppSpacing.md),
        _WheelStage(
          child: Row(
            children: <Widget>[
              Expanded(
                flex: 2,
                child: _Wheel(
                  key: ValueKey<String>(
                    'day-${_years[_yearIndex]}-$_monthIndex',
                  ),
                  count: _daysInMonth,
                  selected: _dayIndex,
                  label: (int index) => (index + 1).toString().padLeft(2, '0'),
                  onChanged: (int index) => setState(() => _dayIndex = index),
                ),
              ),
              Expanded(
                flex: 3,
                child: _Wheel(
                  count: 12,
                  selected: _monthIndex,
                  label: (int index) => months[index],
                  onChanged: (int index) => setState(() {
                    _monthIndex = index;
                    if (_dayIndex >= _daysInMonth) {
                      _dayIndex = _daysInMonth - 1;
                    }
                  }),
                ),
              ),
              Expanded(
                flex: 2,
                child: _Wheel(
                  count: _years.length,
                  selected: _yearIndex,
                  label: (int index) => _years[index].toString(),
                  onChanged: (int index) => setState(() {
                    _yearIndex = index;
                    if (_dayIndex >= _daysInMonth) {
                      _dayIndex = _daysInMonth - 1;
                    }
                  }),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        _SheetActions(
          cancelLabel: widget.cancelLabel,
          doneLabel: widget.doneLabel,
          onCancel: widget.onCancel,
          onDone: () {
            Haptics.select();
            widget.onDone(_clamp(_value, widget.firstDate, widget.lastDate));
          },
        ),
      ],
    );
  }
}

class _TimeWheelPicker extends StatefulWidget {
  const _TimeWheelPicker({
    required this.initialTime,
    required this.title,
    required this.cancelLabel,
    required this.doneLabel,
    required this.onDone,
    required this.onCancel,
  });

  final TimeOfDay initialTime;
  final String title;
  final String cancelLabel;
  final String doneLabel;
  final ValueChanged<TimeOfDay> onDone;
  final VoidCallback onCancel;

  @override
  State<_TimeWheelPicker> createState() => _TimeWheelPickerState();
}

class _TimeWheelPickerState extends State<_TimeWheelPicker> {
  late int _hour = widget.initialTime.hour;
  late int _minute = widget.initialTime.minute;

  @override
  Widget build(BuildContext context) {
    final String language = Localizations.localeOf(context).languageCode;
    final bool use24 = MediaQuery.alwaysUse24HourFormatOf(context);
    final List<String> ampms = AppDate.date('a', language).dateSymbols.AMPMS;
    final int hour12 = _hour % 12 == 0 ? 12 : _hour % 12;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(widget.title, style: context.texts.titleLarge),
        const SizedBox(height: AppSpacing.md),
        _WheelStage(
          child: Row(
            children: <Widget>[
              Expanded(
                flex: 2,
                child: _Wheel(
                  count: use24 ? 24 : 12,
                  selected: use24 ? _hour : hour12 - 1,
                  label: (int index) => use24
                      ? index.toString().padLeft(2, '0')
                      : (index + 1).toString().padLeft(2, '0'),
                  onChanged: (int index) => setState(() {
                    if (use24) {
                      _hour = index;
                    } else {
                      final int afternoon = _hour >= 12 ? 12 : 0;
                      _hour = index + 1 + afternoon;
                      if (_hour == 12 && afternoon == 0) _hour = 0;
                      if (_hour == 24) _hour = 12;
                    }
                  }),
                ),
              ),
              Expanded(
                flex: 2,
                child: _Wheel(
                  count: 60,
                  selected: _minute,
                  label: (int index) => index.toString().padLeft(2, '0'),
                  onChanged: (int index) => setState(() => _minute = index),
                ),
              ),
              if (!use24)
                Expanded(
                  flex: 2,
                  child: _Wheel(
                    count: 2,
                    selected: _hour >= 12 ? 1 : 0,
                    label: (int index) => ampms[index],
                    onChanged: (int index) => setState(() {
                      final int base = hour12 == 12 ? 0 : hour12;
                      _hour = base + (index == 1 ? 12 : 0);
                    }),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        _SheetActions(
          cancelLabel: widget.cancelLabel,
          doneLabel: widget.doneLabel,
          onCancel: widget.onCancel,
          onDone: () {
            Haptics.select();
            widget.onDone(TimeOfDay(hour: _hour, minute: _minute));
          },
        ),
      ],
    );
  }
}

/// One continuous iOS selection band shared by all wheels.
class _WheelStage extends StatelessWidget {
  const _WheelStage({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 214,
      child: Stack(
        children: <Widget>[
          Positioned(
            left: AppSpacing.xs,
            right: AppSpacing.xs,
            top: (214 - 36) / 2,
            height: 36,
            child: LightGlass(
              borderRadius: const BorderRadius.all(
                Radius.circular(AppRadii.sm),
              ),
              tint: context.appColors.primary,
              tintStrength: 0.14,
              child: const SizedBox.expand(),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _Wheel extends StatefulWidget {
  const _Wheel({
    super.key,
    required this.count,
    required this.selected,
    required this.label,
    required this.onChanged,
  });

  final int count;
  final int selected;
  final String Function(int index) label;
  final ValueChanged<int> onChanged;

  @override
  State<_Wheel> createState() => _WheelState();
}

class _WheelState extends State<_Wheel> {
  late final FixedExtentScrollController _controller =
      FixedExtentScrollController(
        initialItem: widget.selected.clamp(0, widget.count - 1),
      );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPicker(
      scrollController: _controller,
      itemExtent: 36,
      diameterRatio: 1.55,
      squeeze: 0.96,
      onSelectedItemChanged: (int index) {
        Haptics.select();
        widget.onChanged(index);
      },
      selectionOverlay: const SizedBox.shrink(),
      children: <Widget>[
        for (int index = 0; index < widget.count; index++)
          Center(
            child: Text(
              widget.label(index),
              maxLines: 1,
              style: context.texts.titleMedium?.copyWith(
                color: context.appColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}

class _SheetActions extends StatelessWidget {
  const _SheetActions({
    required this.cancelLabel,
    required this.doneLabel,
    required this.onCancel,
    required this.onDone,
  });

  final String cancelLabel;
  final String doneLabel;
  final VoidCallback onCancel;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: SecondaryButton(
            label: cancelLabel,
            expand: true,
            onPressed: onCancel,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: PrimaryButton(
            label: doneLabel,
            expand: true,
            onPressed: onDone,
          ),
        ),
      ],
    );
  }
}

DateTime _clamp(DateTime value, DateTime first, DateTime last) {
  if (value.isBefore(first)) return first;
  if (value.isAfter(last)) return last;
  return value;
}
