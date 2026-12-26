import 'package:flutter_test/flutter_test.dart';
import 'package:hiddify/core/theme/salmonify_color_schemes.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('SALMONIFY schemes use their intended brightness and surfaces', () {
    expect(SalmonifyColorSchemes.light.brightness, Brightness.light);
    expect(SalmonifyColorSchemes.dark.brightness, Brightness.dark);
    expect(SalmonifyColorSchemes.light.primary, const Color(0xFF245B46));
    expect(SalmonifyColorSchemes.dark.primary, const Color(0xFFA6E3C2));
    expect(SalmonifyColorSchemes.dark.surface, const Color(0xFF111916));
  });

  test('foreground colors remain readable on primary and surface colors', () {
    for (final scheme in [SalmonifyColorSchemes.light, SalmonifyColorSchemes.dark]) {
      expect(_contrast(scheme.onPrimary, scheme.primary), greaterThanOrEqualTo(4.5));
      expect(_contrast(scheme.onSurface, scheme.surface), greaterThanOrEqualTo(7));
    }
  });
}

double _contrast(Color foreground, Color background) {
  final a = foreground.computeLuminance();
  final b = background.computeLuminance();
  final lighter = a > b ? a : b;
  final darker = a > b ? b : a;
  return (lighter + 0.05) / (darker + 0.05);
}
