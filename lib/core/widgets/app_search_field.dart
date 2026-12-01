import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import '../theme/app_typography.dart';
import 'glass_container.dart';
import 'press_scale.dart';

/// A glass search field with a clear affordance and local haptics.
class AppSearchField extends StatefulWidget {
  const AppSearchField({
    super.key,
    required this.controller,
    required this.hint,
    required this.onChanged,
    this.autofocus = false,
    this.clearTooltip = '',
  });

  final TextEditingController controller;
  final String hint;
  final ValueChanged<String> onChanged;
  final bool autofocus;
  final String clearTooltip;

  @override
  State<AppSearchField> createState() => _AppSearchFieldState();
}

class _AppSearchFieldState extends State<AppSearchField> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_refresh);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_refresh);
    super.dispose();
  }

  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.appColors;
    return GlassContainer(
      borderRadius: AppRadii.pillRadius,
      height: 52,
      padding: const EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.lg),
      child: Row(
        children: <Widget>[
          Icon(CupertinoIcons.search, size: 19, color: colors.textSecondary),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: TextField(
              controller: widget.controller,
              autofocus: widget.autofocus,
              onChanged: widget.onChanged,
              textInputAction: TextInputAction.search,
              style: context.texts.bodyLarge,
              cursorColor: colors.primary,
              decoration: InputDecoration(
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                isCollapsed: true,
                hintText: widget.hint,
                hintStyle: context.texts.bodyMedium,
              ),
            ),
          ),
          if (widget.controller.text.isNotEmpty)
            PressScale(
              onTap: () {
                widget.controller.clear();
                widget.onChanged('');
              },
              child: Tooltip(
                message: widget.clearTooltip,
                child: Icon(
                  CupertinoIcons.xmark_circle_fill,
                  size: 19,
                  color: colors.textSecondary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
