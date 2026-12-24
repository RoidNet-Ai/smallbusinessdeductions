import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smallbusinessdeductions/content/guides.dart';
import 'package:smallbusinessdeductions/content/guides_extra.dart';
import 'package:smallbusinessdeductions/content/guides_more.dart';
import 'package:smallbusinessdeductions/core/store.dart';
import 'package:smallbusinessdeductions/core/strings.dart';
import 'package:smallbusinessdeductions/core/theme.dart';
import 'package:smallbusinessdeductions/features/guide_page.dart';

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

  Future<void> shot(WidgetTester tester, String name, String id,
      {double scroll = 900}) async {
    tester.view.physicalSize = const Size(1320, 2868);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    await Store.open();
    appLocale.value = 'en';
    final guide = [...guides, ...moreGuides, ...extraGuides]
        .firstWhere((g) => g.id == id);
    await tester.pumpWidget(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme('en'),
      locale: const Locale('en'),
      home: GuidePage(guide: guide),
    ));
    await tester.pump(const Duration(milliseconds: 150));
    await tester.drag(find.byType(Scrollable).first, Offset(0, -scroll));
    await tester.pump(const Duration(milliseconds: 150));
    expect(tester.takeException(), isNull);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../store/frames/en/$name.png'),
    );
  }

  testWidgets('mileage second picture', (tester) async {
    await shot(tester, '13-guide-mileage-second', 'g-mileage-lock');
  }, skip: !run);
  testWidgets('mileage log second picture', (tester) async {
    await shot(tester, '15-guide-mileage-log-second', 'g-mileage', scroll: 780);
  }, skip: !run);
  testWidgets('employee second picture', (tester) async {
    await shot(tester, '14-guide-employee-second', 'g-first-employee');
  }, skip: !run);
}
