import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smallbusinessdeductions/content/return_examples.dart';
import 'package:smallbusinessdeductions/core/store.dart';
import 'package:smallbusinessdeductions/core/strings.dart';
import 'package:smallbusinessdeductions/core/theme.dart';
import 'package:smallbusinessdeductions/features/return_walkthrough.dart';

/// The worked-return walkthrough, captured in both locales so the picture, the
/// step counter and the pinned controls can be inspected at full size.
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

  Future<void> shot(WidgetTester tester, String lang, String name,
      {required ReturnExample example, int taps = 0}) async {
    tester.view.physicalSize = const Size(1320, 2868);
    tester.view.devicePixelRatio = 3;
    tester.view.padding = const FakeViewPadding(top: 156, bottom: 102);
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    await Store.open();
    appLocale.value = lang;
    await tester.pumpWidget(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(lang),
      locale: Locale(lang),
      builder: (context, c) => Directionality(
        textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child: c ?? const SizedBox.shrink(),
      ),
      home: ReturnWalkthrough(example: example),
    ));
    await tester.pump(const Duration(milliseconds: 200));
    for (var i = 0; i < taps; i++) {
      await tester.tap(find.text(s['next']));
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(tester.takeException(), isNull);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../store/frames/$lang/$name.png'),
    );
  }

  for (final lang in ['en', 'ar']) {
    testWidgets('return first step $lang', (tester) async {
      await shot(tester, lang, '16-return-step-1', example: photographyReturn);
    }, skip: !run);
    testWidgets('return last step $lang', (tester) async {
      await shot(tester, lang, '17-return-last',
          example: photographyReturn, taps: 5);
    }, skip: !run);
    testWidgets('product return inventory $lang', (tester) async {
      await shot(tester, lang, '18-return-inventory',
          example: productReturn, taps: 1);
    }, skip: !run);
  }
}
