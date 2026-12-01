import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/content_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glass_page_scaffold.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../domain/entities/doctor.dart';
import '../providers/doctor_actions.dart';
import '../../medications/widgets/form_components.dart';
import '../../../core/services/toast_service.dart';

/// Create or edit a doctor's contact and clinical details.
class DoctorEditScreen extends ConsumerStatefulWidget {
  const DoctorEditScreen({super.key, this.doctor});

  final Doctor? doctor;

  @override
  ConsumerState<DoctorEditScreen> createState() => _DoctorEditScreenState();
}

class _DoctorEditScreenState extends ConsumerState<DoctorEditScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _specialty;
  late final TextEditingController _clinic;
  late final TextEditingController _phone;
  late final TextEditingController _address;
  late final TextEditingController _notes;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final Doctor? doctor = widget.doctor;
    _name = TextEditingController(text: doctor?.name ?? '');
    _specialty = TextEditingController(text: doctor?.specialty ?? '');
    _clinic = TextEditingController(text: doctor?.clinic ?? '');
    _phone = TextEditingController(text: doctor?.phone ?? '');
    _address = TextEditingController(text: doctor?.address ?? '');
    _notes = TextEditingController(text: doctor?.notes ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    _specialty.dispose();
    _clinic.dispose();
    _phone.dispose();
    _address.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      toast.error(context.l10n.checkRequiredFields);
      return;
    }
    setState(() => _saving = true);
    final Doctor doctor = Doctor(
      id: widget.doctor?.id,
      name: _name.text.trim(),
      specialty: _specialty.text.trim(),
      clinic: _clinic.text.trim(),
      phone: _phone.text.trim(),
      address: _address.text.trim(),
      notes: _notes.text.trim(),
      createdAt: widget.doctor?.createdAt ?? DateTime.now(),
    );
    try {
      final int id = await ref.read(doctorActionsProvider).save(doctor);
      if (!mounted) return;
      final String saved = context.l10n.doctorSaved;
      Navigator.of(context).pop(id);
      toast.success(saved);
    } on Exception {
      if (!mounted) return;
      setState(() => _saving = false);
      toast.error(context.l10n.errorGeneric);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return GlassPageScaffold(
      title: widget.doctor == null ? l10n.newDoctorTitle : l10n.editDoctorTitle,
      showBack: true,
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.screen,
          ),
          sliver: SliverList.list(
            children: <Widget>[
              Form(
                key: _formKey,
                child: FormSection(
                  title: l10n.doctorDetailsTitle,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      AppFormField(
                        label: l10n.doctorName,
                        controller: _name,
                        hint: l10n.doctorNameHint,
                        textInputAction: TextInputAction.next,
                        validator: (String? value) {
                          if (value == null || value.trim().isEmpty) {
                            return l10n.nameRequiredShort;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppFormField(
                        label: l10n.specialty,
                        controller: _specialty,
                        hint: l10n.specialtyHint,
                        textInputAction: TextInputAction.next,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppFormField(
                        label: l10n.clinic,
                        controller: _clinic,
                        textInputAction: TextInputAction.next,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppFormField(
                        label: l10n.phone,
                        controller: _phone,
                        keyboardType: TextInputType.phone,
                        textInputAction: TextInputAction.next,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppFormField(
                        label: l10n.address,
                        controller: _address,
                        textInputAction: TextInputAction.next,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppFormField(
                        label: l10n.doctorNotes,
                        controller: _notes,
                        maxLines: 4,
                        textInputAction: TextInputAction.newline,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              PrimaryButton(
                label: l10n.save,
                icon: CupertinoIcons.checkmark,
                onPressed: _saving ? null : _save,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Loads a doctor by id before displaying the edit form.
class DoctorEditByIdScreen extends ConsumerWidget {
  const DoctorEditByIdScreen({super.key, required this.doctorId});

  final int doctorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    final AsyncValue<Doctor?> async = ref.watch(doctorProvider(doctorId));
    if (!async.hasValue) {
      return GlassPageScaffold(
        title: l10n.editDoctorTitle,
        showBack: true,
        slivers: <Widget>[
          if (async.hasError)
            SliverToBoxAdapter(
              child: EmptyState(
                title: l10n.errorGeneric,
                body: l10n.errorGeneric,
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.all(AppSpacing.screen),
              sliver: const SliverToBoxAdapter(child: SkeletonList()),
            ),
        ],
      );
    }
    final Doctor? doctor = async.requireValue;
    if (doctor == null) {
      return GlassPageScaffold(
        title: l10n.editDoctorTitle,
        showBack: true,
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: EmptyState(
              title: l10n.errorNotFound,
              body: l10n.errorGeneric,
            ),
          ),
        ],
      );
    }
    return DoctorEditScreen(doctor: doctor);
  }
}
