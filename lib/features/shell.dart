import 'package:material_ui/material_ui.dart';

import '../core/ads/banner_ad_bar.dart';
import '../core/ads/fullscreen_ads.dart';
import '../core/store.dart';
import '../core/strings.dart';
import 'deductions_tab.dart';
import 'log_page.dart';
import 'settings_tab.dart';
import 'tools_page.dart';

class Shell extends StatefulWidget {
  const Shell({super.key, required this.store});

  final Store store;

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> with WidgetsBindingObserver {
  int _index = 0;
  bool _wasBackgrounded = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      _wasBackgrounded = true;
    } else if (state == AppLifecycleState.resumed && _wasBackgrounded) {
      // App-open only on return from background, never on cold launch.
      _wasBackgrounded = false;
      FullscreenAds.maybeShowAppOpen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: appLocale,
      builder: (context, _, _) {
        final pages = [
          DeductionsTab(store: widget.store),
          ToolsPage(store: widget.store),
          LogPage(store: widget.store),
          SettingsTab(store: widget.store),
        ];
        return Scaffold(
          body: IndexedStack(index: _index, children: pages),
          // The banner sits fully above a slim bottom bar and collapses
          // to nothing while loading, on no-fill, or for Pro users.
          bottomNavigationBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const BannerAdBar(),
              NavigationBar(
                height: 60,
                labelBehavior:
                    NavigationDestinationLabelBehavior.alwaysShow,
                selectedIndex: _index,
                onDestinationSelected: (i) => setState(() => _index = i),
                destinations: [
                  NavigationDestination(
                    icon: const Icon(Icons.receipt_long_outlined, size: 22),
                    selectedIcon: const Icon(Icons.receipt_long, size: 22),
                    label: s['homeTemplates'],
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.calculate_outlined, size: 22),
                    selectedIcon: const Icon(Icons.calculate, size: 22),
                    label: s['homeClauses'],
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.list_alt_outlined, size: 22),
                    selectedIcon: const Icon(Icons.list_alt, size: 22),
                    label: s['homeLetters'],
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.tune, size: 22),
                    selectedIcon: const Icon(Icons.tune, size: 22),
                    label: s['settings'],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
