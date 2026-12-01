import 'package:material_ui/material_ui.dart';

import 'day_arc_painter.dart';
import 'day_arc_parts.dart';

/// The stack around the cached arc layer. Kept separate so the stateful
/// controller stays focused on time, marks, and the chip timer.
class DayArcView extends StatelessWidget {
  const DayArcView({
    super.key,
    required this.staticLayer,
    required this.geometry,
    required this.orb,
    required this.rtl,
    required this.showOrb,
    required this.onTap,
    this.center,
    this.chip,
  });

  final Widget staticLayer;
  final DayArcGeometry geometry;
  final Animation<double> orb;
  final bool rtl;
  final bool showOrb;
  final ValueChanged<Offset> onTap;
  final Widget? center;
  final Widget? chip;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapUp: (TapUpDetails details) => onTap(details.localPosition),
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Positioned.fill(child: staticLayer),
          if (center != null)
            Positioned.fill(
              child: Align(alignment: const Alignment(0, 0.06), child: center),
            ),
          if (showOrb)
            Positioned(
              left: 0,
              top: 0,
              child: AnimatedBuilder(
                animation: orb,
                child: const DayArcOrb(key: ValueKey<String>('day-arc-orb')),
                builder: (BuildContext context, Widget? child) {
                  final Offset point = geometry.pointAt(orb.value, rtl);
                  return Transform.translate(
                    offset: point - const Offset(7, 7),
                    child: child,
                  );
                },
              ),
            ),
          if (chip != null) chip!,
        ],
      ),
    );
  }
}
