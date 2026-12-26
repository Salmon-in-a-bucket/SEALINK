import 'package:material_ui/material_ui.dart';

/// SALMONIFY's Windows palette. Other platforms keep Hiddify's upstream
/// system-accent and dynamic-color behavior.
abstract final class SalmonifyColorSchemes {
  static const _seed = Color(0xFF4F9B73);

  static final ColorScheme light = ColorScheme.fromSeed(
    seedColor: _seed,
    brightness: Brightness.light,
  ).copyWith(
    primary: const Color(0xFF286B4B),
    onPrimary: Colors.white,
    primaryContainer: const Color(0xFFC9EBD7),
    onPrimaryContainer: const Color(0xFF0B3522),
    secondary: const Color(0xFF526D5D),
    onSecondary: Colors.white,
    secondaryContainer: const Color(0xFFD8E8DD),
    onSecondaryContainer: const Color(0xFF172F22),
    surface: const Color(0xFFF3F7F4),
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: const Color(0xFFEDF3EE),
    surfaceContainer: const Color(0xFFE7EEE9),
    surfaceContainerHigh: const Color(0xFFDDE7E0),
    surfaceContainerHighest: const Color(0xFFD3DFD7),
    onSurface: const Color(0xFF17221B),
    onSurfaceVariant: const Color(0xFF445248),
    outline: const Color(0xFF718078),
    outlineVariant: const Color(0xFFC1CEC5),
  );

  static final ColorScheme dark = ColorScheme.fromSeed(
    seedColor: _seed,
    brightness: Brightness.dark,
  ).copyWith(
    primary: const Color(0xFFA8E6C2),
    onPrimary: const Color(0xFF073923),
    primaryContainer: const Color(0xFF18563A),
    onPrimaryContainer: const Color(0xFFC6F2D8),
    secondary: const Color(0xFFB8D0C0),
    onSecondary: const Color(0xFF20372A),
    secondaryContainer: const Color(0xFF354D3E),
    onSecondaryContainer: const Color(0xFFD4EADB),
    surface: const Color(0xFF0C1410),
    surfaceContainerLowest: const Color(0xFF080E0B),
    surfaceContainerLow: const Color(0xFF111B15),
    surfaceContainer: const Color(0xFF17231C),
    surfaceContainerHigh: const Color(0xFF1E2B23),
    surfaceContainerHighest: const Color(0xFF27362D),
    onSurface: const Color(0xFFE3EEE7),
    onSurfaceVariant: const Color(0xFFB7C7BB),
    outline: const Color(0xFF81968A),
    outlineVariant: const Color(0xFF3B4D41),
  );
}
