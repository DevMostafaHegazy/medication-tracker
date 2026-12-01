import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/glass_sheet_scaffold.dart';
import '../../../core/widgets/hero_backdrop.dart';
import 'today_hero_host.dart';
import 'today_sheet_hosts.dart';

/// Home screen: a red hero countdown under a draggable glass schedule sheet.
///
/// The screen itself never watches dose data. The hero, header, and rows each
/// watch their own slice, so one Taken tap rebuilds only those hosts.
class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassSheetScaffold(
      backdrop: const HeroBackdrop(heightFraction: 0.70),
      handleSemantics: context.l10n.sheetHandleSemantics,
      showEntranceHint: true,
      hero: const TodayHeroHost(),
      sheetHeader: const TodayHeaderHost(),
      sheetBody: const TodayBodyHost(),
    );
  }
}
