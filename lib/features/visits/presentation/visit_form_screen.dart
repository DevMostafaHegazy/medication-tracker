import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/providers/content_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/choice_sheet.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glass_page_scaffold.dart';
import '../../../domain/entities/visit.dart';
import '../providers/visit_actions.dart';
import 'visit_form_body.dart';
import '../../../core/services/toast_service.dart';

/// Stateful add/edit visit screen.
class VisitFormScreen extends ConsumerStatefulWidget {
  const VisitFormScreen({super.key, this.visit, this.initialDoctorId});

  final Visit? visit;
  final int? initialDoctorId;

  @override
  ConsumerState<VisitFormScreen> createState() => _VisitFormScreenState();
}

class _VisitFormScreenState extends ConsumerState<VisitFormScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _reason;
  late final TextEditingController _notes;
  late DateTime _date;
  DateTime? _nextVisit;
  int? _doctorId;
  late List<VisitPhoto> _photos;
  final Set<String> _newPaths = <String>{};
  bool _saving = false;
  bool _saved = false;

  Visit? get _visit => widget.visit;

  @override
  void initState() {
    super.initState();
    final Visit? visit = _visit;
    _reason = TextEditingController(text: visit?.reason ?? '');
    _notes = TextEditingController(text: visit?.notes ?? '');
    _date = visit?.date ?? DateTime.now();
    _nextVisit = visit?.nextVisitDate;
    _doctorId = visit?.doctorId ?? widget.initialDoctorId;
    _photos = List<VisitPhoto>.from(visit?.photos ?? const <VisitPhoto>[]);
  }

  @override
  void dispose() {
    if (!_saved) {
      for (final String path in _newPaths) {
        unawaited(ref.read(imageStorageServiceProvider).delete(path));
      }
    }
    _reason.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _addPhotos() async {
    final AppLocalizations l10n = context.l10n;
    final SheetChoice<String>? source = await showChoiceSheet<String>(
      context: context,
      title: l10n.addPhoto,
      choices: <SheetChoice<String>>[
        SheetChoice<String>(
          value: 'camera',
          title: l10n.takePhoto,
          icon: CupertinoIcons.camera,
        ),
        SheetChoice<String>(
          value: 'gallery',
          title: l10n.chooseFromLibrary,
          icon: CupertinoIcons.photo,
        ),
      ],
    );
    if (source == null || !mounted) return;
    try {
      final List<String> paths;
      if (source.value == 'camera') {
        final String? path = await ref
            .read(imageStorageServiceProvider)
            .pickFromCamera();
        paths = path == null ? <String>[] : <String>[path];
      } else {
        paths = await ref.read(imageStorageServiceProvider).pickFromGallery();
      }
      if (!mounted || paths.isEmpty) return;
      setState(() {
        for (final String path in paths) {
          _newPaths.add(path);
          _photos.add(
            VisitPhoto(
              visitId: _visit?.id ?? 0,
              path: path,
              position: _photos.length,
            ),
          );
        }
      });
    } on PlatformException catch (error) {
      if (!mounted) return;
      toast.error(
        error.code.contains('access_denied')
            ? l10n.photoPermissionDenied
            : l10n.photoPickerFailed,
      );
    } on Exception {
      if (!mounted) return;
      toast.error(l10n.photoPickerFailed);
    }
  }

  void _removePhoto(String path) {
    final bool isNew = _newPaths.remove(path);
    if (isNew) {
      unawaited(ref.read(imageStorageServiceProvider).delete(path));
    }
    setState(() {
      _photos.removeWhere((VisitPhoto photo) => photo.path == path);
      _photos = <VisitPhoto>[
        for (int index = 0; index < _photos.length; index++)
          _photos[index].copyWith(position: index),
      ];
    });
    toast.info(context.l10n.photoRemoved);
  }

  Future<void> _save() async {
    final AppLocalizations l10n = context.l10n;
    if (!_formKey.currentState!.validate()) return;
    if (_doctorId == null) {
      toast.error(l10n.doctorRequired);
      return;
    }
    setState(() => _saving = true);
    final Visit visit = Visit(
      id: _visit?.id,
      doctorId: _doctorId!,
      date: _date,
      reason: _reason.text.trim(),
      notes: _notes.text.trim(),
      nextVisitDate: _nextVisit,
      photos: _photos,
      createdAt: _visit?.createdAt ?? DateTime.now(),
    );
    try {
      final int id = await ref.read(visitActionsProvider).save(visit);
      _saved = true;
      if (!mounted) return;
      final String saved = l10n.visitSaved;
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
    final bool noDoctors =
        ref.watch(doctorsProvider).hasValue &&
        (ref.watch(doctorsProvider).value?.isEmpty ?? false);
    if (noDoctors) {
      return GlassPageScaffold(
        title: _visit == null ? l10n.newVisitTitle : l10n.editVisitTitle,
        showBack: true,
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: EmptyState(
              title: l10n.addDoctorFirst,
              body: l10n.addDoctorFirstBody,
              actionLabel: l10n.addDoctor,
              onAction: () => context.push('/doctors/new'),
            ),
          ),
        ],
      );
    }
    return GlassPageScaffold(
      title: _visit == null ? l10n.newVisitTitle : l10n.editVisitTitle,
      showBack: true,
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.screen,
          ),
          sliver: VisitFormBody(
            formKey: _formKey,
            reason: _reason,
            notes: _notes,
            date: _date,
            nextVisit: _nextVisit,
            doctorId: _doctorId,
            photos: _photos,
            saving: _saving,
            onDoctorChanged: (int id) => setState(() => _doctorId = id),
            onDateChanged: (DateTime date) {
              setState(() {
                _date = date;
                if (_nextVisit != null && _nextVisit!.isBefore(date)) {
                  _nextVisit = null;
                }
              });
            },
            onNextVisitChanged: (DateTime? date) {
              setState(() => _nextVisit = date);
            },
            onAddPhotos: _addPhotos,
            onRemovePhoto: _removePhoto,
            onSave: _save,
          ),
        ),
      ],
    );
  }
}
