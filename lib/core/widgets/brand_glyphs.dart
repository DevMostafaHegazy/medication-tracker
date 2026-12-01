import 'package:material_ui/material_ui.dart';
import 'package:simple_icons/simple_icons.dart';

import '../theme/app_colors.dart';

/// The only brand glyphs in the product: the two developer links.
enum BrandGlyph { github, facebook }

class BrandGlyphIcon extends StatelessWidget {
  const BrandGlyphIcon({
    super.key,
    required this.glyph,
    this.size = 18,
    this.color,
  });

  final BrandGlyph glyph;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Icon(
      switch (glyph) {
        BrandGlyph.github => SimpleIcons.github,
        BrandGlyph.facebook => SimpleIcons.facebook,
      },
      size: size,
      color: color ?? context.appColors.textPrimary,
    );
  }
}
