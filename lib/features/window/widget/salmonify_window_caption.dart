import 'package:hiddify/gen/assets.gen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:window_manager/window_manager.dart';

/// SALMONIFY's Windows 11 title bar.
///
/// WindowCaption supplies the native window controls and draggable title area. The window's
/// close policy remains owned by WindowWrapper. The mark is the original Hiddify artwork used
/// throughout the application, not a separately invented SALMONIFY monogram.
class SalmonifyWindowCaption extends StatelessWidget {
  const SalmonifyWindowCaption({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: kWindowCaptionHeight,
          child: WindowCaption(
            brightness: theme.brightness,
            backgroundColor: theme.colorScheme.surfaceContainerLow,
            title: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Assets.images.logo.svg(width: 22, height: 22),
                const SizedBox(width: 9),
                Text(
                  'SALMONIFY',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.15,
                  ),
                ),
              ],
            ),
          ),
        ),
        ColoredBox(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.55),
          child: const SizedBox(height: 1, width: double.infinity),
        ),
      ],
    );
  }
}
