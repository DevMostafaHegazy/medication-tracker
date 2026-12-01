import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medication_tracker/core/theme/app_colors.dart';
import 'package:medication_tracker/core/theme/app_tokens.dart';

double _channel(double value) {
  return value <= 0.03928
      ? value / 12.92
      : math.pow((value + 0.055) / 1.055, 2.4).toDouble();
}

double _luminance(Color color) {
  return 0.2126 * _channel(color.r) +
      0.7152 * _channel(color.g) +
      0.0722 * _channel(color.b);
}

double _contrast(Color a, Color b) {
  final double high = math.max(_luminance(a), _luminance(b));
  final double low = math.min(_luminance(a), _luminance(b));
  return (high + 0.05) / (low + 0.05);
}

void main() {
  test('hero red keeps white text at WCAG AA', () {
    expect(AppPalette.heroRed, const Color(0xFFB5121B));
    expect(_contrast(AppPalette.white, AppPalette.heroRed), greaterThan(4.5));
  });

  test('tinted glass buttons over the hero keep white text readable', () {
    final Color button = Color.alphaBlend(
      GlassTokens.heroButtonFill,
      AppPalette.heroRed,
    );
    expect(_contrast(AppPalette.white, button), greaterThan(7));
  });
}
