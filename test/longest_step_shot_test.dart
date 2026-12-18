import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smallbusinessdeductions/content/caps.dart';
import 'package:smallbusinessdeductions/content/deduction_mistakes.dart';
import 'package:smallbusinessdeductions/content/family_steps.dart';
import 'package:smallbusinessdeductions/content/library.dart';
import 'package:smallbusinessdeductions/core/store.dart';
import 'package:smallbusinessdeductions/core/strings.dart';
import 'package:smallbusinessdeductions/core/theme.dart';
import 'package:smallbusinessdeductions/features/deduction_flow.dart';
import 'package:smallbusinessdeductions/models.dart';

/// The worst case in the app: the longest Arabic step at 1.3 text scale, shot
/// so a person can look at it rather than trust a green test.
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

  testWidgets('longest Arabic step at 1.3x', (tester) async {
    if (!run) return;
    // Same step list the flow builds, so the taps land on the longest screen.
    final worst = <(Deduction, int, int)>[];
    for (final d in allDeductions) {
      final cap = caps[d.id];
      final mistake = deductionMistakes[d.id];
      final steps = <(int, int)>[
        (0, d.what(true).length + familyStepsOf(d.groupId).join(' ').length),
        if (cap != null) (1, cap.limit(true).length),
        if (cap != null) (2, cap.example(true).length),
        (cap == null ? 1 : 3, d.proof(true).length),
        (
          cap == null ? 2 : 4,
          mistake == null || mistake.length < 2
              ? s['flowNoMistake'].length
              : mistake[1].length
        ),
      ];
      final top = steps.reduce((a, b) => a.$2 >= b.$2 ? a : b);
      worst.add((d, top.$1, top.$2));
    }
    worst.sort((a, b) => b.$3.compareTo(a.$3));
    final pick = worst.first;
    // ignore: avoid_print
    print('longest: ${pick.$1.id} step ${pick.$2} chars ${pick.$3}');

    tester.view.physicalSize = const Size(1320, 2868);
    tester.view.devicePixelRatio = 3;
    tester.view.padding = const FakeViewPadding(top: 156, bottom: 102);
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    await Store.open();
    appLocale.value = 'ar';
    await tester.pumpWidget(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme('ar'),
      locale: const Locale('ar'),
      builder: (context, c) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: const TextScaler.linear(1.3),
        ),
        child: Directionality(textDirection: TextDirection.rtl, child: c!),
      ),
      home: DeductionFlow(deduction: pick.$1),
    ));
    await tester.pump(const Duration(milliseconds: 150));
    for (var i = 0; i < pick.$2; i++) {
      await tester.tap(find.byType(FilledButton), warnIfMissed: false);
      await tester.pump(const Duration(milliseconds: 150));
    }
    expect(tester.takeException(), isNull);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../store/frames/ar/12-longest-13x.png'),
    );
  });
}
