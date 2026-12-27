import 'package:flutter/widgets.dart';
import 'package:hiddify/utils/platform_utils.dart';

/// Keeps Windows settings content readable on wide displays without changing
/// the layout constraints on mobile and other desktop platforms.
class WindowsSettingsContent extends StatelessWidget {
  const WindowsSettingsContent({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWindows = PlatformUtils.isWindows;
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: isWindows ? 1080 : double.infinity),
            child: ListView(
              padding: EdgeInsets.symmetric(
                horizontal: isWindows ? 16 : 0,
                vertical: isWindows ? 12 : 0,
              ),
              children: children,
            ),
          ),
        );
      },
    );
  }
}
