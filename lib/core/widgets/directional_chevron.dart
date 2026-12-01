import 'package:cupertino_ui/cupertino_ui.dart';

/// Horizontally mirrored navigation chevron for right-to-left layouts.
class DirectionalChevron extends StatelessWidget {
  const DirectionalChevron({
    super.key,
    this.size = 16,
    this.color,
    this.forward = true,
    this.semanticLabel,
  });

  final double size;
  final Color? color;
  final bool forward;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    final IconData icon = forward
        ? (rtl ? CupertinoIcons.chevron_back : CupertinoIcons.chevron_forward)
        : (rtl ? CupertinoIcons.chevron_forward : CupertinoIcons.chevron_back);
    return Icon(icon, size: size, color: color, semanticLabel: semanticLabel);
  }
}
