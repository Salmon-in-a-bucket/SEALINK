import 'package:material_ui/material_ui.dart';

/// SALMONIFY's Windows palette.
///
/// The dark scheme uses graphite-green surfaces and a soft mint accent. The light scheme stays
/// neutral and uses forest green for actions. Other platforms keep Hiddify's existing system
/// dynamic-color behavior.
abstract final class SalmonifyColorSchemes {
  static final ColorScheme light = ColorScheme.fromSeed(
    seedColor: const Color(0xFF245B46),
    brightness: Brightness.light,
  ).copyWith(
    primary: const Color(0xFF245B46),
    onPrimary: const Color(0xFFFFFFFF),
    primaryContainer: const Color(0xFFCDE9D8),
    onPrimaryContainer: const Color(0xFF123D2C),
    secondary: const Color(0xFF526D60),
    onSecondary: const Color(0xFFFFFFFF),
    secondaryContainer: const Color(0xFFDCEAE0),
    onSecondaryContainer: const Color(0xFF1B3327),
    tertiary: const Color(0xFF536F6A),
    onTertiary: const Color(0xFFFFFFFF),
    surface: const Color(0xFFF3F7F4),
    onSurface: const Color(0xFF18241D),
    surfaceDim: const Color(0xFFE0E9E2),
    surfaceBright: const Color(0xFFF9FCF9),
    surfaceContainerLowest: const Color(0xFFFFFFFF),
    surfaceContainerLow: const Color(0xFFF7FAF7),
    surfaceContainer: const Color(0xFFEDF3EE),
    surfaceContainerHigh: const Color(0xFFE6EEE7),
    surfaceContainerHighest: const Color(0xFFDDE7DF),
    outline: const Color(0xFF708278),
    outlineVariant: const Color(0xFFC4D1C8),
    surfaceTint: const Color(0xFF245B46),
  );

  static final ColorScheme dark = ColorScheme.fromSeed(
    seedColor: const Color(0xFFA6E3C2),
    brightness: Brightness.dark,
  ).copyWith(
    primary: const Color(0xFFA6E3C2),
    onPrimary: const Color(0xFF143B2C),
    primaryContainer: const Color(0xFF285541),
    onPrimaryContainer: const Color(0xFFC8F0D8),
    secondary: const Color(0xFFB6CDBE),
    onSecondary: const Color(0xFF20352A),
    secondaryContainer: const Color(0xFF344B3D),
    onSecondaryContainer: const Color(0xFFD6E8DC),
    tertiary: const Color(0xFFB9D2CB),
    onTertiary: const Color(0xFF213832),
    surface: const Color(0xFF111916),
    onSurface: const Color(0xFFE6F0E9),
    surfaceDim: const Color(0xFF0D1410),
    surfaceBright: const Color(0xFF303D35),
    surfaceContainerLowest: const Color(0xFF0B100D),
    surfaceContainerLow: const Color(0xFF151E19),
    surfaceContainer: const Color(0xFF1A241E),
    surfaceContainerHigh: const Color(0xFF222D26),
    surfaceContainerHighest: const Color(0xFF2B3830),
    outline: const Color(0xFF899B8F),
    outlineVariant: const Color(0xFF3F5146),
    surfaceTint: const Color(0xFFA6E3C2),
  );
}
