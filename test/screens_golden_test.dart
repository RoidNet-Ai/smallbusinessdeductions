import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smallbusinessdeductions/content/deductions.dart';
import 'package:smallbusinessdeductions/content/guides.dart';
import 'package:smallbusinessdeductions/core/store.dart';
import 'package:smallbusinessdeductions/core/strings.dart';
import 'package:smallbusinessdeductions/core/theme.dart';
import 'package:smallbusinessdeductions/features/deductions_tab.dart';
import 'package:smallbusinessdeductions/features/deduction_flow.dart';
import 'package:smallbusinessdeductions/features/guide_page.dart';
import 'package:smallbusinessdeductions/features/log_page.dart';
import 'package:smallbusinessdeductions/features/onboarding_page.dart';
import 'package:smallbusinessdeductions/features/tools_page.dart';

Future<void> _loadFont(String family, List<String> paths) async {
  final loader = FontLoader(family);
  for (final p in paths) {
    final bytes = await File(p).readAsBytes();
    loader.addFont(Future.value(ByteData.view(bytes.buffer)));
  }
  await loader.load();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // The shots are produced on demand, like the store frames: `SHOTS=1`.
  final run = Platform.environment['SHOTS'] == '1';

  setUpAll(() async {
    await _loadFont('MaterialIcons', [
      '${Platform.environment['FLUTTER_ROOT'] ?? '/tmp/flutter'}/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    ]);
    await _loadFont('Fraunces', ['assets/fonts/Fraunces-Variable.ttf']);
    await _loadFont('Almarai', [
      'assets/fonts/Almarai-Regular.ttf',
      'assets/fonts/Almarai-Bold.ttf',
      'assets/fonts/Almarai-ExtraBold.ttf',
    ]);
  });

  Future<Store> openStore() async {
    SharedPreferences.setMockInitialValues({});
    return Store.open();
  }

  Future<void> shot(
    WidgetTester tester,
    String name,
    Widget child, {
    String locale = 'en',
  }) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    appLocale.value = locale;
    await tester.pumpWidget(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(locale),
      locale: Locale(locale),
      builder: (context, c) => Directionality(
        textDirection: locale == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child: c ?? const SizedBox.shrink(),
      ),
      home: child,
    ));
    await tester.pump(const Duration(milliseconds: 300));
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('shots/$name.png'));
  }

  testWidgets('home en', (tester) async {
    if (!run) return;
    final store = await openStore();
    await shot(tester, 'home_en', DeductionsTab(store: store));
  });

  testWidgets('home ar', (tester) async {
    if (!run) return;
    final store = await openStore();
    await shot(tester, 'home_ar', DeductionsTab(store: store), locale: 'ar');
  });

  testWidgets('flow en', (tester) async {
    if (!run) return;
    await openStore();
    await shot(tester, 'flow_en', DeductionFlow(deduction: deductions.first));
  });

  testWidgets('guide en', (tester) async {
    if (!run) return;
    await openStore();
    await shot(tester, 'guide_en', GuidePage(guide: guides.first));
  });

  testWidgets('tools en', (tester) async {
    if (!run) return;
    final store = await openStore();
    await shot(tester, 'tools_en', ToolsPage(store: store));
  });

  testWidgets('log en', (tester) async {
    if (!run) return;
    final store = await openStore();
    await shot(tester, 'log_en', LogPage(store: store));
  });


  testWidgets('onboarding en', (tester) async {
    if (!run) return;
    await openStore();
    await shot(tester, 'onboarding_en', OnboardingPage(onDone: () {}));
  });
}
