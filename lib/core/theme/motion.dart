import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter/physics.dart';

/// The app's single motion system.
///
/// Every animation in the product must source its spring, duration, curve,
/// stagger, or gesture constant from this file. Springs are described the way
/// iOS describes them (response + damping fraction) and converted with:
///
///   stiffness = (2π / response)²
///   damping   = 4π · dampingFraction / response
///   mass      = 1
abstract final class Motion {
  // ---------------------------------------------------------------------------
  // Springs
  // ---------------------------------------------------------------------------

  /// No bounce. Page content, fades, layout changes, counters.
  static const SpringDescription smooth = SpringDescription(
    mass: 1,
    stiffness: 195,
    damping: 27.9,
  );

  /// Taps, toggles, selection pills, cards settling.
  static const SpringDescription snappy = SpringDescription(
    mass: 1,
    stiffness: 322.5,
    damping: 30.9,
  );

  /// Taken completion, sheet snap, playful accents. Used sparingly.
  static const SpringDescription bouncy = SpringDescription(
    mass: 1,
    stiffness: 157.9,
    damping: 18.1,
  );

  /// Press-down and release scale.
  static const SpringDescription press = SpringDescription(
    mass: 1,
    stiffness: 815.6,
    damping: 45.7,
  );

  /// Draggable sheet snap. Slightly heavier than the content springs.
  static const SpringDescription sheet = SpringDescription(
    mass: 1,
    stiffness: 157.9,
    damping: 21.62,
  );

  /// Response and damping values are kept here so the presets stay tunable
  /// from one place. The descriptions above are derived from these numbers.
  static const double smoothResponse = 0.45;
  static const double smoothDamping = 1.00;
  static const double snappyResponse = 0.35;
  static const double snappyDamping = 0.86;
  static const double bouncyResponse = 0.50;
  static const double bouncyDamping = 0.72;
  static const double pressResponse = 0.22;
  static const double pressDamping = 0.80;
  static const double sheetResponse = 0.50;
  static const double sheetDamping = 0.86;

  // ---------------------------------------------------------------------------
  // Durations
  // ---------------------------------------------------------------------------

  /// Immediate response such as press feedback.
  static const Duration immediate = Duration.zero;
  static const Duration fast = Duration(milliseconds: 140);
  static const Duration medium = Duration(milliseconds: 220);
  static const Duration slow = Duration(milliseconds: 320);
  static const Duration theme = Duration(milliseconds: 300);
  static const Duration entrance = Duration(milliseconds: 360);
  static const Duration sheetIn = Duration(milliseconds: 340);
  static const Duration sheetOut = Duration(milliseconds: 200);
  static const Duration toastIn = Duration(milliseconds: 260);
  static const Duration toastOut = Duration(milliseconds: 180);
  static const Duration toastHold = Duration(milliseconds: 2600);
  static const Duration toastSuccess = Duration(milliseconds: 2500);
  static const Duration toastAction = Duration(seconds: 5);
  static const Duration toastError = Duration(seconds: 5);
  static const double toastSwipeVelocity = 280;
  static const Duration undoConfirmDelay = Duration(milliseconds: 1200);
  static const Duration navBarFade = Duration(milliseconds: 180);

  /// Today's hero choreography.
  static const Duration heroExit = Duration(milliseconds: 190);
  static const Duration heroEnter = Duration(milliseconds: 520);
  static const Duration heroSwapDelay = Duration(milliseconds: 380);
  static const Duration checkDraw = Duration(milliseconds: 260);
  static const Duration takenBusy = Duration(milliseconds: 380);
  static const Duration segmentFill = Duration(milliseconds: 260);
  static const Duration clockTick = Duration(seconds: 20);
  static const Duration clockMinute = Duration(minutes: 1);

  /// Blister strip: initial stagger and one-shot fill drop.
  static const Duration blisterStagger = Duration(milliseconds: 20);
  static const Duration blisterReveal = Duration(milliseconds: 160);
  static const Duration blisterEntrance = Duration(milliseconds: 280);
  static const double blisterDropDistance = 44;
  static const double blisterDropRotation = 24;
  static const double blisterDropScale = 0.6;
  static const double blisterLandSquash = 0.08;

  /// First medication celebration: fill lands, then the hero cross-fades.
  static const Duration firstMedicationCelebration = Duration(
    milliseconds: 900,
  );

  /// Day arc: mark entrance, chip lifetime, and orb settling.
  static const Duration dayArcMarkStagger = Duration(milliseconds: 25);
  static const Duration dayArcMarkReveal = Duration(milliseconds: 170);
  static const Duration dayArcChipHold = Duration(milliseconds: 2500);

  /// Stagger between hero lines when content changes.
  static const double heroExitStagger = 0.025;
  static const double heroEnterStagger = 0.050;

  // ---------------------------------------------------------------------------
  // Curves (only for fades/layout where a spring cannot be expressed)
  // ---------------------------------------------------------------------------

  /// Custom ease-out. Never linear, never the default ease-in-out.
  static const Curve easeOut = Cubic(0.2, 0.8, 0.2, 1);
  static const Curve easeIn = Cubic(0.4, 0.0, 0.6, 1.0);
  static const Curve fadeThrough = Cubic(0.2, 0.0, 0.0, 1.0);

  /// Spring-shaped curves for route APIs that only accept a [Curve].
  /// Explicit controllers use real simulations instead.
  static final Curve sheetCurve = SpringCurve(smooth, seconds: 0.8);
  static final Curve dialogCurve = SpringCurve(snappy, seconds: 0.6);

  // ---------------------------------------------------------------------------
  // Choreography
  // ---------------------------------------------------------------------------

  /// Delay between sibling entrances, in seconds.
  static const double stagger = 0.035;

  /// Entrances are capped so the total never exceeds 400 ms.
  static const int maxStaggerSteps = 8;
  static const Duration maxEntranceDelay = Duration(milliseconds: 160);

  /// Incoming/outgoing parallax ratio for pushes.
  static const double parallaxFactor = 0.30;

  /// iOS rubber-band resistance constant.
  static const double rubberBandConstant = 0.55;

  /// Sheet physics constants.
  static const double sheetProjectionTime = 0.18;
  static const double sheetRubberBandMax = 120;
  static const double sheetTabBarTravel = 76;
  static const double heroParallaxY = 38;
  static const double heroScaleReduction = 0.10;
  static const double heroFadeRate = 1.15;
  static const double pillParallaxX = 44;
  static const double pillParallaxY = 74;
  static const double pillRotationGain = 32;
  static const double pillScaleReduction = 0.28;
  static const double pillTiltMax = 16;
  static const double rowSpread = 5;
  static const double swipeSkipVelocity = 320;
  static const double sheetExtraFadeStart = 0.5;

  static const double heroLargeSize = 92;
  static const double heroDoubleSize = 66;
  static const double heroDoneSize = 92;

  /// ---------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------

  /// Detent snapping for the draggable sheet.
  ///
  /// The release position is projected by [velocity] · 0.18 s, then the
  /// nearest detent is returned. Both workspace positions and velocities are
  /// expressed in normalized sheet progress (0 = collapsed, 1 = expanded), so
  /// the same math is testable without a device.
  static double snapSheetDetent({
    required double position,
    required double velocity,
    double projectionTime = sheetProjectionTime,
    double collapsed = 0,
    double expanded = 1,
  }) {
    final double projected = position + velocity * projectionTime;
    final double midpoint = (collapsed + expanded) / 2;
    return projected >= midpoint ? expanded : collapsed;
  }

  /// Converts a release velocity while dragging toward expanded into the
  /// normalized progress velocity used by the sheet simulation.
  static double sheetVelocity(double verticalPixelsPerSecond, double travel) {
    if (travel <= 0) return 0;
    return -verticalPixelsPerSecond / travel;
  }

  /// ---------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------

  /// Retargets [controller] from its current value *and velocity* toward
  /// [target]. Repeated calls never restart or stack: the simulation is
  /// replaced in place and continues from the live state.
  static void springTo(
    AnimationController controller,
    double target, {
    SpringDescription spring = snappy,
    bool reduceMotion = false,
    VoidCallback? onDone,
  }) {
    if (reduceMotion) {
      controller.value = target;
      onDone?.call();
      return;
    }
    final double from = controller.value;
    if ((from - target).abs() < 0.0005 && controller.velocity.abs() < 1) {
      controller.value = target;
      onDone?.call();
      return;
    }
    controller
      ..stop()
      ..animateWith(
        SpringSimulation(spring, from, target, controller.velocity),
      );
  }

  /// A plain one-shot spring simulation for a value in [from]..[to].
  static SpringSimulation simulation(
    double from,
    double to,
    double velocity, {
    SpringDescription spring = snappy,
  }) {
    return SpringSimulation(spring, from, to, velocity);
  }

  /// Interactive rubber-band displacement. Returns a distance that approaches
  /// [dimension] with diminishing returns instead of hitting a hard stop.
  static double rubberBand(double offset, double dimension) {
    if (dimension <= 0) return 0;
    final double sign = offset.sign;
    final double distance = offset.abs();
    final double resisted =
        (1 - 1 / ((distance * rubberBandConstant) / dimension + 1)) * dimension;
    return resisted * sign;
  }

  /// iOS-style velocity projection. The result is in logical pixels.
  static double project(double velocity, {double deceleration = 0.998}) {
    return velocity / 1000 * deceleration / (1 - deceleration);
  }

  /// Projects a fractional page position from the release velocity and snaps
  /// to the nearest item. Used by the week strip and tab pill.
  static double projectedIndex({
    required double position,
    required double velocity,
    required double itemExtent,
    required int count,
  }) {
    if (count <= 1 || itemExtent <= 0) return 0;
    final double projected = position + project(velocity) / itemExtent;
    return projected.roundToDouble().clamp(0.0, (count - 1).toDouble());
  }

  /// Clamps a spring's overshoot for visuals that must not pass a boundary by
  /// more than [maxOvershoot]. The underlying simulation is unchanged.
  static double clampOvershoot(double value, double maxOvershoot) {
    return value.clamp(0.0 - maxOvershoot, 1.0 + maxOvershoot);
  }

  /// A subtle stretch driven by velocity, capped at [maxStretch].
  static double stretchForVelocity(
    double velocity, {
    double maxStretch = 0.06,
  }) {
    return 1 + math.min(velocity.abs() / 1800, maxStretch);
  }

  /// Collapses an implicit animation duration when the platform asks for
  /// reduced motion. Haptics and layout state are preserved.
  static Duration respect(BuildContext context, Duration duration) {
    return MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;
  }
}

/// Adapter that exposes a spring as a normalized [Curve] for modal routes.
///
/// The simulation is created once and reused; sampling is allocation-free.
class SpringCurve extends Curve {
  SpringCurve(this.spring, {this.seconds = 0.8})
    : _simulation = SpringSimulation(spring, 0, 1, 0);

  final SpringDescription spring;
  final double seconds;
  final SpringSimulation _simulation;

  @override
  double transformInternal(double t) {
    return _simulation.x(t * seconds);
  }
}
