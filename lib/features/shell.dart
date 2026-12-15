import 'package:material_ui/material_ui.dart';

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

class _ShellState extends State<Shell> {
  int _index = 0;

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
          bottomNavigationBar: NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (i) => setState(() => _index = i),
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.receipt_long_outlined),
                selectedIcon: const Icon(Icons.receipt_long),
                label: s['homeTemplates'],
              ),
              NavigationDestination(
                icon: const Icon(Icons.calculate_outlined),
                selectedIcon: const Icon(Icons.calculate),
                label: s['homeClauses'],
              ),
              NavigationDestination(
                icon: const Icon(Icons.list_alt_outlined),
                selectedIcon: const Icon(Icons.list_alt),
                label: s['homeLetters'],
              ),
              NavigationDestination(
                icon: const Icon(Icons.tune),
                selectedIcon: const Icon(Icons.tune),
                label: s['settings'],
              ),
            ],
          ),
        );
      },
    );
  }
}
