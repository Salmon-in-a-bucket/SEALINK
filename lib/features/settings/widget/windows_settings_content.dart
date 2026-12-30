import 'package:flutter/widgets.dart';
import 'package:hiddify/utils/platform_utils.dart';

/// Centers Windows settings content and keeps it readable on wide displays.
class WindowsSettingsFrame extends StatelessWidget {
  const WindowsSettingsFrame({super.key, required this.child, this.horizontalInset = false});

  final Widget child;
  final bool horizontalInset;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWindows = PlatformUtils.isWindows;
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: isWindows ? 1080 : double.infinity),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: isWindows && horizontalInset ? 16 : 0),
              child: child,
            ),
          ),
        );
      },
    );
  }
}

/// Shared scrollable layout for the simple settings subpages.
class WindowsSettingsContent extends StatelessWidget {
  const WindowsSettingsContent({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final isWindows = PlatformUtils.isWindows;
    return WindowsSettingsFrame(
      horizontalInset: true,
      child: ListView(
        padding: EdgeInsets.symmetric(vertical: isWindows ? 12 : 0),
        children: children,
      ),
    );
  }
}
