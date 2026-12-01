import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_shapes.dart';
import '../theme/app_tokens.dart';

/// Soft static loading placeholder. Deliberately no shimmer or pulse: looping
/// decoration is not part of the motion language.
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({
    super.key,
    required this.height,
    this.width = double.infinity,
    this.radius = AppRadii.md,
  });

  final double height;
  final double width;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: AppShapes.surface(
        color: context.appColors.skeleton,
        radius: radius,
      ),
    );
  }
}

/// A skeleton matching the rhythm of a list of content cards.
class SkeletonList extends StatelessWidget {
  const SkeletonList({super.key, this.itemCount = 3, this.cardHeight = 132});

  final int itemCount;
  final double cardHeight;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        for (int index = 0; index < itemCount; index++)
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.md),
            child: SkeletonBox(height: cardHeight, radius: AppRadii.card),
          ),
      ],
    );
  }
}
