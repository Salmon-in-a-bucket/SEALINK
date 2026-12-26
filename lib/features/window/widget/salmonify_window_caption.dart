import 'package:material_ui/material_ui.dart';
import 'package:window_manager/window_manager.dart';

/// SALMONIFY's Windows 11 title bar.
///
/// WindowCaption supplies the native window controls and draggable title area. The window's
/// close policy remains owned by WindowWrapper.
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
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: SizedBox(
                    width: 21,
                    height: 21,
                    child: Center(
                      child: Text(
                        'S',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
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
