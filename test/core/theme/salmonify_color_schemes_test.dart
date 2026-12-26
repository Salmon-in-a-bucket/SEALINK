import 'package:flutter_test/flutter_test.dart';
import 'package:hiddify/core/theme/salmonify_color_schemes.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('SALMONIFY Windows color schemes', () {
    test('provides distinct light and dark schemes', () {
      expect(SalmonifyColorSchemes.light.brightness, Brightness.light);
      expect(SalmonifyColorSchemes.dark.brightness, Brightness.dark);
      expect(SalmonifyColorSchemes.light.surface, isNot(SalmonifyColorSchemes.dark.surface));
    });

    test('uses the forest-green and graphite palette in dark mode', () {
      expect(SalmonifyColorSchemes.dark.primary, const Color(0xFFA8E6C2));
      expect(SalmonifyColorSchemes.dark.surface, const Color(0xFF0C1410));
      expect(SalmonifyColorSchemes.dark.surfaceContainer, const Color(0xFF17231C));
    });

    test('keeps light surfaces readable', () {
      expect(SalmonifyColorSchemes.light.surface, const Color(0xFFF3F7F4));
      expect(SalmonifyColorSchemes.light.onSurface, const Color(0xFF17221B));
    });
  });
}
