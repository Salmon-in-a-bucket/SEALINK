import 'dart:ui' show ImageFilter;

import 'package:dartx/dartx.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hiddify/core/app_info/app_info_provider.dart';
import 'package:hiddify/core/localization/translations.dart';
import 'package:hiddify/core/model/failures.dart';
import 'package:hiddify/core/router/bottom_sheets/bottom_sheets_notifier.dart';
import 'package:hiddify/core/router/go_router/helper/active_breakpoint_notifier.dart';
import 'package:hiddify/features/connection/notifier/connection_notifier.dart';
import 'package:hiddify/features/home/widget/connection_button.dart';
import 'package:hiddify/features/home/widget/forwarding_card.dart';
import 'package:hiddify/features/home/widget/local_proxy_hint.dart';
import 'package:hiddify/features/home/widget/switch_profile_hint.dart';
import 'package:hiddify/features/profile/notifier/active_profile_notifier.dart';
import 'package:hiddify/features/profile/widget/profile_tile.dart';
import 'package:hiddify/features/proxy/active/active_proxy_card.dart';
import 'package:hiddify/features/proxy/active/active_proxy_delay_indicator.dart';
import 'package:hiddify/gen/assets.gen.dart';
import 'package:hiddify/utils/platform_utils.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sliver_tools/sliver_tools.dart';

class HomePage extends HookConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final t = ref.watch(translationsProvider).requireValue;
    // final hasAnyProfile = ref.watch(hasAnyProfileProvider);
    final activeProfile = ref.watch(activeProfileProvider);

    return Scaffold(
      appBar: AppBar(
        // leading: (RootScaffold.stateKey.currentState?.hasDrawer ?? false) && showDrawerButton(context)
        //     ? DrawerButton(
        //         onPressed: () {
        //           RootScaffold.stateKey.currentState?.openDrawer();
        //         },
        //       )
        //     : null,
        title: const HomeTitle(),
        actions: [
          // IconButton(
          //     onPressed: () => const QuickSettingsRoute().push(context),
          //     icon: const Icon(Icons.tune_rounded),
          //     material: (context, platform) => MaterialIconButtonData(
          //           tooltip: t.config.quickSettings,
          //         )),
          // IconButton(
          //     onPressed: () => const AddProfileRoute().push(context),
          //     icon: const Icon(Icons.add_circle_rounded),
          //     material: (context, platform) => MaterialIconButtonData(
          //           tooltip: t.profile.add.buttonText,
          //         )),
          // wider than a phone, the side menu has it
          if (ref.watch(serviceRunningProvider) && (ref.watch(isMobileBreakpointProvider) ?? true))
            IconButton(
              tooltip: t.pages.connections.title,
              icon: const Icon(Icons.swap_vert_rounded),
              onPressed: () => context.goNamed('connections'),
            ),
          IconButton(
            tooltip: t.pages.leakTest.title,
            icon: const Icon(Icons.water_drop_outlined),
            onPressed: () => context.goNamed('leakTest'),
          ),
          Semantics(
            key: const ValueKey("profile_add_button"),
            label: t.pages.profiles.add,
            child: IconButton(
              icon: Icon(Icons.add_rounded, color: theme.colorScheme.primary),
              onPressed: () => ref.read(bottomSheetsNotifierProvider.notifier).showAddProfile(),
            ),
          ),
          const Gap(8),
        ],
      ),
      // The sky and the map are drawn once into their own layer: a ripple or a label changing on
      // the page no longer redraws the whole map image under it.
      body: Stack(
        fit: StackFit.expand,
        children: [
          RepaintBoundary(
            child: DecoratedBox(
              decoration: BoxDecoration(
                // A sky behind the connect button, as at an eclipse: in dark mode a touch lighter round
                // the button, fading to the theme's own dark; in light mode brightest there, a touch
                // darker towards the edges. Both barely there, centred on where the button sits.
                gradient: theme.brightness == Brightness.dark
                    ? RadialGradient(
                        center: const Alignment(0, -.15),
                        radius: .85,
                        colors: [
                          Colors.white.withValues(alpha: .045),
                          Colors.white.withValues(alpha: .015),
                          Colors.white.withValues(alpha: 0),
                        ],
                        stops: const [0, .45, 1],
                      )
                    // one smooth fall from the centre: the dark band that followed the light one drew a
                    // visible ring round the button, sharpest where the renderer does not dither
                    : RadialGradient(
                        center: const Alignment(0, -.15),
                        radius: 1.1,
                        colors: [
                          Colors.white.withValues(alpha: .4),
                          Colors.white.withValues(alpha: .12),
                          Colors.white.withValues(alpha: 0),
                        ],
                        stops: const [0, .45, 1],
                      ),
                image: DecorationImage(
                  image: const AssetImage('assets/images/world_map.png'), // Replace with your image path
                  fit: BoxFit.cover,
                  opacity: PlatformUtils.isWindows ? 0 : 0.09,
                  colorFilter: theme.brightness == Brightness.dark
                      ? ColorFilter.mode(Colors.white.withValues(alpha: .15), BlendMode.srcIn) //
                      : ColorFilter.mode(
                          Colors.grey.withValues(alpha: 1),
                          BlendMode.srcATop,
                        ), // Apply white tint in dark mode
                ),
              ),
            ),
          ),
          // Wide layouts have no bottom navigation bar, so the body reaches the system bar. The
          // content and the tabs keep clear of the gesture/navigation bar (a tablet, a desktop
          // window) while the sky and the map behind them still reach the edge. On phones the
          // shell's navigation bar already removes the bottom padding, so this adds nothing there.
          SafeArea(
            top: false,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: PlatformUtils.isWindows ? 1180 : 600,
                    ),
                    // The page does not move under the finger: no bounce (iOS) or stretch (Android) when it
                    // fits the screen. It still scrolls, without them, when it does not (a small screen or a
                    // large font).
                    child: ScrollConfiguration(
                      behavior: ScrollConfiguration.of(context).copyWith(overscroll: false),
                      child: CustomScrollView(
                        physics: const ClampingScrollPhysics(),
                        slivers: [
                          SliverLayoutBuilder(
                            builder: (context, constraints) {
                              final desktop = PlatformUtils.isWindows && constraints.crossAxisExtent >= 900;
                              if (desktop) {
                                final profileCard = switch (activeProfile) {
                                  AsyncData(value: final profile?) => ProfileTile(
                                      profile: profile,
                                      isMain: true,
                                    ),
                                  AsyncData(value: null) => null,
                                  AsyncError(:final error) => Text(t.presentShortError(error)),
                                  _ => const Center(child: CircularProgressIndicator()),
                                };
                                return SliverToBoxAdapter(
                                  child: _WindowsHomeDashboard(
                                    profileCard: profileCard,
                                    profileHeading: t.pages.profiles.title,
                                    connectionHeading: t.pages.connections.title,
                                    addProfileLabel: t.pages.profiles.add,
                                    emptyProfileMessage: t.dialogs.noActiveProfile.msg,
                                    onAddProfile: () =>
                                        ref.read(bottomSheetsNotifierProvider.notifier).showAddProfile(),
                                  ),
                                );
                              }

                              return MultiSliver(
                                children: [
                                  switch (activeProfile) {
                                    AsyncData(value: final profile?) => ProfileTile(
                                      profile: profile,
                                      isMain: true,
                                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                    ),
                                    _ => const Text(""),
                                  },
                                  const SliverToBoxAdapter(child: SwitchProfileHint()),
                                  const SliverToBoxAdapter(child: ForwardingCard()),
                                  const SliverFillRemaining(
                                    hasScrollBody: false,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [ConnectionButton(), ActiveProxyDelayIndicator()],
                                          ),
                                        ),
                                        ActiveProxyFooter(),
                                        Gap(32),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (ref.watch(hasAnyProfileProvider).value ?? false)
                  Positioned(
                    right: 0,
                    left: 0,
                    bottom: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      // tabs of either height stand on the bottom edge
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // in proxy mode, a smaller tab beside this one on how to point apps at the proxy
                        const Flexible(child: LocalProxyHint()),
                        Material(
                          color: theme.colorScheme.primaryContainer,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(16),
                            topRight: Radius.circular(16),
                          ),
                          child: InkWell(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(16),
                              topRight: Radius.circular(16),
                            ),
                            onTap: () => ref.read(bottomSheetsNotifierProvider.notifier).showQuickSettings(),
                            child: Container(
                              height: 32,
                              padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(t.pages.home.quickSettings),
                                  const Gap(4),
                                  const Icon(Icons.arrow_drop_up_rounded, size: 16),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The logo, the app's name and its version, at the top of the home page.
class HomeTitle extends ConsumerWidget {
  const HomeTitle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsProvider).requireValue;
    if (PlatformUtils.isWindows) return const AppVersionLabel();

    return Row(
      children: [
        // Bootstrap precaches the SVG (#2800), but when that fails or times out it is decoded
        // after the first frame. Keep its explicit dimensions so the title never shifts.
        Assets.images.logo.svg(width: 24, height: 24),
        const Gap(8),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: t.common.appTitle),
              const TextSpan(text: " "),
              const WidgetSpan(child: AppVersionLabel(), alignment: PlaceholderAlignment.middle),
            ],
          ),
        ),
      ],
    );
  }
}

class AppVersionLabel extends HookConsumerWidget {
  const AppVersionLabel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(translationsProvider).requireValue;
    final theme = Theme.of(context);

    final version = ref.watch(appInfoProvider).requireValue.presentVersion;
    if (version.isBlank) return const SizedBox();

    return Semantics(
      label: t.common.version,
      button: false,
      child: Container(
        decoration: BoxDecoration(color: theme.colorScheme.secondaryContainer, borderRadius: BorderRadius.circular(4)),
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
        child: Text(
          version,
          textDirection: TextDirection.ltr,
          style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSecondaryContainer),
        ),
      ),
    );
  }
}



/// A wider Windows dashboard. It reuses the same profile and connection widgets as the
/// compact layout, so connection state, profile actions and proxy health keep their existing logic.
class _WindowsHomeDashboard extends StatelessWidget {
  const _WindowsHomeDashboard({
    required this.profileCard,
    required this.profileHeading,
    required this.connectionHeading,
    required this.addProfileLabel,
    required this.emptyProfileMessage,
    required this.onAddProfile,
  });

  final Widget? profileCard;
  final String profileHeading;
  final String connectionHeading;
  final String addProfileLabel;
  final String emptyProfileMessage;
  final VoidCallback onAddProfile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final profilePanel = _SalmonifyGlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(profileHeading, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const Gap(18),
          if (profileCard case final card?)
            card
          else
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: colors.surfaceContainerHigh.withValues(alpha: .72),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: colors.outlineVariant.withValues(alpha: .55)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(emptyProfileMessage, style: theme.textTheme.bodyMedium),
                  const Gap(12),
                  FilledButton.icon(
                    onPressed: onAddProfile,
                    icon: const Icon(Icons.add_rounded),
                    label: Text(addProfileLabel),
                  ),
                ],
              ),
            ),
          const Gap(10),
          const SwitchProfileHint(),
          const Gap(12),
          const ForwardingCard(margin: EdgeInsets.zero),
        ],
      ),
    );

    final connectionPanel = _SalmonifyGlassPanel(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.hub_rounded, size: 18, color: colors.primary),
              const Gap(8),
              Flexible(
                child: Text(
                  connectionHeading,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          const Gap(22),
          const ConnectionButton(),
          const Gap(4),
          const ActiveProxyDelayIndicator(),
          const ActiveProxyFooter(),
        ],
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        // Keep both panels side by side only while each has enough room for its
        // existing profile and connection controls. The outer scroll view handles
        // the extra height when a compact desktop window stacks them.
        final stacked = constraints.maxWidth < 1040;
        final horizontalPadding = constraints.maxWidth < 560 ? 16.0 : (stacked ? 20.0 : 28.0);
        final gap = stacked ? 16.0 : 22.0;

        return Padding(
          padding: EdgeInsets.fromLTRB(horizontalPadding, stacked ? 18 : 28, horizontalPadding, 88),
          child: stacked
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [profilePanel, Gap(gap), connectionPanel],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 5, child: profilePanel),
                    Gap(gap),
                    Expanded(flex: 6, child: connectionPanel),
                  ],
                ),
        );
      },
    );
  }
}

/// Translucent acrylic-like panel. The tint remains legible even when the map sits behind it.
class _SalmonifyGlassPanel extends StatelessWidget {
  const _SalmonifyGlassPanel({required this.child, this.padding = const EdgeInsets.all(22)});

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(26);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: colors.shadow.withValues(alpha: .12),
            blurRadius: 28,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.surfaceContainerLow.withValues(alpha: .70),
              borderRadius: radius,
              border: Border.all(color: colors.outlineVariant.withValues(alpha: .62)),
            ),
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}
