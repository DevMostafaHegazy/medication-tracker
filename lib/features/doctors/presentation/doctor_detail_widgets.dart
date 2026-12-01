import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../core/widgets/press_scale.dart';
import '../../../domain/entities/doctor.dart';
import '../../../core/theme/app_shapes.dart';
import '../../../core/services/toast_service.dart';

/// Doctor identity and specialty header.
class DoctorHeader extends StatelessWidget {
  const DoctorHeader({super.key, required this.doctor});

  final Doctor doctor;

  @override
  Widget build(BuildContext context) {
    return LightGlass(
      borderRadius: AppShapes.cardRadius,
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Row(
        children: <Widget>[
          InitialsAvatar(initials: doctor.initials, size: 72),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(doctor.name, style: context.texts.headlineSmall),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  doctor.specialty.trim().isEmpty
                      ? context.l10n.noSpecialty
                      : doctor.specialty,
                  style: context.texts.bodyMedium,
                ),
                if (doctor.clinic.trim().isNotEmpty) ...<Widget>[
                  const SizedBox(height: AppSpacing.xs),
                  Text(doctor.clinic, style: context.texts.bodySmall),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Contact and note information card.
class DoctorInformation extends ConsumerWidget {
  const DoctorInformation({super.key, required this.doctor});

  final Doctor doctor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = context.l10n;
    final List<Widget> rows = <Widget>[
      _InfoRow(
        icon: CupertinoIcons.phone,
        label: l10n.phone,
        value: doctor.phone.trim().isEmpty ? l10n.phoneNotAdded : doctor.phone,
        onTap: doctor.phone.trim().isEmpty
            ? null
            : () async {
                final bool launched = await ref
                    .read(phoneServiceProvider)
                    .call(doctor.phone);
                if (!launched && context.mounted) {
                  toast.error(l10n.callError);
                }
              },
      ),
      _InfoRow(
        icon: CupertinoIcons.location,
        label: l10n.address,
        value: doctor.address.trim().isEmpty
            ? l10n.addressNotAdded
            : doctor.address,
      ),
      if (doctor.notes.trim().isNotEmpty)
        _InfoRow(
          icon: CupertinoIcons.text_alignleft,
          label: l10n.doctorNotes,
          value: doctor.notes,
        ),
    ];
    return LightGlass(
      borderRadius: AppShapes.cardRadius,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(children: rows),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Widget content = Padding(
      padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, size: 18, color: context.appColors.textSecondary),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(label, style: context.texts.labelSmall),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: context.texts.bodyMedium?.copyWith(
                    color: onTap == null
                        ? context.appColors.textSecondary
                        : context.appColors.primary,
                  ),
                ),
              ],
            ),
          ),
          if (onTap != null)
            Icon(
              CupertinoIcons.phone_fill,
              size: 17,
              color: context.appColors.primary,
            ),
        ],
      ),
    );
    if (onTap == null) return content;
    return PressScale(onTap: onTap, child: content);
  }
}

/// Section heading with an optional count.
class DoctorSectionHeader extends StatelessWidget {
  const DoctorSectionHeader({super.key, required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.md),
      child: Row(
        children: <Widget>[
          Expanded(child: Text(title, style: context.texts.titleMedium)),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

/// Inline empty message for a doctor detail section.
class DoctorEmptyLine extends StatelessWidget {
  const DoctorEmptyLine({super.key, required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return LightGlass(
      width: double.infinity,
      borderRadius: AppShapes.cardRadius,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, style: context.texts.titleSmall),
          const SizedBox(height: AppSpacing.xxs),
          Text(body, style: context.texts.bodySmall),
        ],
      ),
    );
  }
}
