import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smallbusinessdeductions/content/library.dart';
import 'package:smallbusinessdeductions/core/strings.dart';
import 'package:smallbusinessdeductions/core/theme.dart';
import 'package:smallbusinessdeductions/features/guide_page.dart';
import 'package:smallbusinessdeductions/models.dart';

/// The numbered procedures, shot so the steps can be looked at rather than
/// trusted: the pills have to line up with the sentences, in both directions.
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

  Future<void> shot(WidgetTester tester, Guide guide, String locale,
      double scale, String path, {double scroll = 0}) async {
    tester.view.physicalSize = const Size(1320, 2868);
    tester.view.devicePixelRatio = 3;
    tester.view.padding = const FakeViewPadding(top: 156, bottom: 102);
    addTearDown(tester.view.reset);
    appLocale.value = locale;
    final isAr = locale == 'ar';
    await tester.pumpWidget(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(locale),
      locale: Locale(locale),
      builder: (context, c) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(scale),
        ),
        child: Directionality(
          textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
          child: c!,
        ),
      ),
      home: GuidePage(guide: guide),
    ));
    await tester.pump(const Duration(milliseconds: 150));
    if (scroll != 0) {
      await tester.drag(find.byType(ListView), Offset(0, -scroll));
      await tester.pump(const Duration(milliseconds: 150));
    }
    expect(tester.takeException(), isNull);
    await expectLater(find.byType(MaterialApp), matchesGoldenFile(path));
  }

  testWidgets('every numbered guide fits at 1.3 in Arabic', (tester) async {
    final numbered = allGuides
        .where((g) => RegExp(r'^\d{1,2}\. ', multiLine: true)
            .hasMatch(g.body(true)))
        .toList();
    expect(numbered.length, greaterThanOrEqualTo(7));
    for (final g in numbered) {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      appLocale.value = 'ar';
      await tester.pumpWidget(MaterialApp(
        theme: buildTheme('ar'),
        locale: const Locale('ar'),
        builder: (context, c) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: const TextScaler.linear(1.3),
          ),
          child: Directionality(textDirection: TextDirection.rtl, child: c!),
        ),
        home: GuidePage(guide: g),
      ));
      await tester.pump(const Duration(milliseconds: 100));
      expect(tester.takeException(), isNull, reason: g.id);
    }
  }, skip: !run);

  testWidgets('numbered guide shots', (tester) async {
    Guide byId(String id) => allGuides.firstWhere((g) => g.id == id);
    await shot(tester, byId('g-mixed-use'), 'en', 1.0,
        '../store/frames/en/guide-steps-en.png');
    await shot(tester, byId('g-home-exclusive'), 'ar', 1.3,
        '../store/frames/ar/guide-steps-ar.png');
    await shot(tester, byId('g-mixed-use'), 'ar', 1.3,
        '../store/frames/ar/guide-steps-pills.png', scroll: 900);
  }, skip: !run);
}
