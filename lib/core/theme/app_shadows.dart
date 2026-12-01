import 'package:material_ui/material_ui.dart';

/// Restrained elevation shared by floating glass surfaces.
abstract final class AppShadows {
  /// Black at ~25%, blur 24, y 8. Used by the sheet and the floating tab bar.
  static const List<BoxShadow> card = <BoxShadow>[
    BoxShadow(color: Color(0x40000000), blurRadius: 24, offset: Offset(0, 8)),
  ];

  static const List<BoxShadow> floatingLight = card;
  static const List<BoxShadow> floatingDark = card;

  static List<BoxShadow> forBrightness(Brightness brightness) {
    return brightness == Brightness.dark ? floatingDark : floatingLight;
  }
}
