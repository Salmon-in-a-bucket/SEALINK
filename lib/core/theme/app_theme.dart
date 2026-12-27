import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:hiddify/core/theme/app_theme_mode.dart';
import 'package:hiddify/core/theme/salmonify_color_schemes.dart';
import 'package:hiddify/core/theme/theme_extensions.dart';
import 'package:hiddify/gen/fonts.gen.dart';
import 'package:hiddify/utils/platform_utils.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  AppTheme(this.mode, this.fontFamily);
  final AppThemeMode mode;
  final String? fontFamily;

  /// Fonts tried, before the system's, for what a style's own font has no glyph for: the app's font,
  /// so Persian in a text with another font (monospace) is still Shabnam, then the flag font, so a
  /// flag emoji is the same on every platform and Iran's is the lion and sun. Its line box fits in
  /// the app font's: a flag does not make a line taller.
  static const fontFamilyFallback = [FontFamily.hiddify, FontFamily.emoji];

  ThemeData lightTheme(ColorScheme? lightColorScheme) {
    final ColorScheme scheme = PlatformUtils.isWindows
        ? SalmonifyColorSchemes.light
        : lightColorScheme ?? ColorScheme.fromSeed(seedColor: const Color(0xFF293CA0));
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: PlatformUtils.isWindows ? Colors.transparent : null,
      fontFamily: fontFamily,
      fontFamilyFallback: fontFamilyFallback,
      appBarTheme: PlatformUtils.isWindows
          ? AppBarThemeData(
              backgroundColor: Colors.transparent,
              foregroundColor: scheme.onSurface,
              elevation: 0,
              scrolledUnderElevation: 0,
              surfaceTintColor: Colors.transparent,
              titleSpacing: 20,
              toolbarHeight: 52,
            )
          : null,
      extensions: <ThemeExtension<dynamic>>{
        if (PlatformUtils.isWindows)
          ConnectionButtonTheme.salmonify
        else
          ConnectionButtonTheme.light,
      },
      cardTheme: PlatformUtils.isWindows
          ? CardThemeData(
              color: scheme.surfaceContainerLow.withValues(alpha: .72),
              surfaceTintColor: Colors.transparent,
              shadowColor: scheme.shadow.withValues(alpha: .12),
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: BorderSide(color: scheme.outlineVariant.withValues(alpha: .48)),
              ),
            )
          : null,
      dialogTheme: PlatformUtils.isWindows
          ? DialogThemeData(
              backgroundColor: scheme.surfaceContainerLow,
              surfaceTintColor: Colors.transparent,
              elevation: 12,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
                side: BorderSide(color: scheme.outlineVariant.withValues(alpha: .55)),
              ),
            )
          : null,
      listTileTheme: PlatformUtils.isWindows
          ? ListTileThemeData(
              iconColor: scheme.onSurfaceVariant,
              tileColor: scheme.surfaceContainerLow.withValues(alpha: .58),
              contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: scheme.outlineVariant.withValues(alpha: .22)),
              ),
            )
          : null,
    );
  }

  ThemeData darkTheme(ColorScheme? darkColorScheme) {
    final ColorScheme scheme = PlatformUtils.isWindows
        ? SalmonifyColorSchemes.dark
        : darkColorScheme ?? ColorScheme.fromSeed(seedColor: const Color(0xFF293CA0), brightness: Brightness.dark);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: PlatformUtils.isWindows ? Colors.transparent : (mode.trueBlack ? Colors.black : scheme.surface),
      fontFamily: fontFamily,
      fontFamilyFallback: fontFamilyFallback,
      appBarTheme: PlatformUtils.isWindows
          ? AppBarThemeData(
              backgroundColor: Colors.transparent,
              foregroundColor: scheme.onSurface,
              elevation: 0,
              scrolledUnderElevation: 0,
              surfaceTintColor: Colors.transparent,
              titleSpacing: 20,
              toolbarHeight: 52,
            )
          : null,
      extensions: <ThemeExtension<dynamic>>{
        if (PlatformUtils.isWindows)
          ConnectionButtonTheme.salmonify
        else
          ConnectionButtonTheme.light,
      },
      cardTheme: PlatformUtils.isWindows
          ? CardThemeData(
              color: scheme.surfaceContainerLow.withValues(alpha: .72),
              surfaceTintColor: Colors.transparent,
              shadowColor: scheme.shadow.withValues(alpha: .12),
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: BorderSide(color: scheme.outlineVariant.withValues(alpha: .48)),
              ),
            )
          : null,
      dialogTheme: PlatformUtils.isWindows
          ? DialogThemeData(
              backgroundColor: scheme.surfaceContainerLow,
              surfaceTintColor: Colors.transparent,
              elevation: 12,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
                side: BorderSide(color: scheme.outlineVariant.withValues(alpha: .55)),
              ),
            )
          : null,
      listTileTheme: PlatformUtils.isWindows
          ? ListTileThemeData(
              iconColor: scheme.onSurfaceVariant,
              tileColor: scheme.surfaceContainerLow.withValues(alpha: .58),
              contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: scheme.outlineVariant.withValues(alpha: .22)),
              ),
            )
          : null,
    );
  }

  CupertinoThemeData cupertinoThemeData(bool sysDark, ColorScheme? lightColorScheme, ColorScheme? darkColorScheme) {
    final bool isDark = switch (mode) {
      AppThemeMode.system => sysDark,
      AppThemeMode.light => false,
      AppThemeMode.dark => true,
      AppThemeMode.black => true,
    };
    final def = CupertinoThemeData(brightness: isDark ? Brightness.dark : Brightness.light);
    // final def = CupertinoThemeData(brightness: Brightness.dark);

    // return def;
    TextStyle withFonts(TextStyle style) =>
        style.copyWith(fontFamily: fontFamily, fontFamilyFallback: fontFamilyFallback);
    final defaultMaterialTheme = isDark ? darkTheme(darkColorScheme) : lightTheme(lightColorScheme);
    return MaterialBasedCupertinoThemeData(
      materialTheme: defaultMaterialTheme.copyWith(
        cupertinoOverrideTheme: def.copyWith(
          textTheme: CupertinoTextThemeData(
            textStyle: withFonts(def.textTheme.textStyle),
            actionTextStyle: withFonts(def.textTheme.actionTextStyle),
            navActionTextStyle: withFonts(def.textTheme.navActionTextStyle),
            navTitleTextStyle: withFonts(def.textTheme.navTitleTextStyle),
            navLargeTitleTextStyle: withFonts(def.textTheme.navLargeTitleTextStyle),
            pickerTextStyle: withFonts(def.textTheme.pickerTextStyle),
            dateTimePickerTextStyle: withFonts(def.textTheme.dateTimePickerTextStyle),
            tabLabelTextStyle: withFonts(def.textTheme.tabLabelTextStyle),
          ).copyWith(),
          barBackgroundColor: def.barBackgroundColor,
          scaffoldBackgroundColor: def.scaffoldBackgroundColor,
        ),
      ),
    );
  }
}
