import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smallbusinessdeductions/content/library.dart';
import 'package:smallbusinessdeductions/core/store.dart';
import 'package:smallbusinessdeductions/core/strings.dart';
import 'package:smallbusinessdeductions/core/theme.dart';
import 'package:smallbusinessdeductions/features/deduction_flow.dart';
import 'package:smallbusinessdeductions/features/deductions_tab.dart';

/// Walks every family's flow at the largest text scale people actually use,
/// in Arabic as well as English, and fails on the first overflow. The copy is
/// longer than the screens were first built for, and Arabic runs longer still,
/// so a walk that only checks English at 1.0 proves nothing.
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
  final run = Platform.environment['SCALE_WALK'] == '1';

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

  for (final lang in ['en', 'ar']) {
    for (final scale in [1.0, 1.3]) {
      testWidgets('every family flow, $lang at ${scale}x', (tester) async {
        if (!run) return;
        tester.view.physicalSize = const Size(1320, 2868);
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);
        SharedPreferences.setMockInitialValues({});
        await Store.open();
        appLocale.value = lang;
        for (final group in allGroups) {
          final d = allDeductions.firstWhere((d) => d.groupId == group.id);
          await tester.pumpWidget(MaterialApp(
            key: ValueKey('${group.id}-$lang-$scale'),
            debugShowCheckedModeBanner: false,
            theme: buildTheme(lang),
            locale: Locale(lang),
            builder: (context, c) => MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(scale),
              ),
              child: Directionality(
                textDirection:
                    lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
                child: c ?? const SizedBox.shrink(),
              ),
            ),
            home: DeductionFlow(deduction: d),
          ));
          await tester.pump(const Duration(milliseconds: 120));
          var visited = 0;
          for (var step = 0; step < 6; step++) {
            visited++;
            expect(tester.takeException(), isNull,
                reason: '${group.id} $lang ${scale}x step $step');
            final next = find.byType(FilledButton);
            if (next.evaluate().isEmpty) break;
            final label = tester.widget<Text>(
                find.descendant(of: next, matching: find.byType(Text)).first);
            if (label.data == s['done']) break;
            await tester.tap(next, warnIfMissed: false);
            await tester.pump(const Duration(milliseconds: 120));
          }
          expect(tester.takeException(), isNull,
              reason: '${group.id} $lang ${scale}x last step');
          expect(visited, greaterThanOrEqualTo(3),
              reason: '${group.id} $lang ${scale}x visited $visited steps');
        }
      });
    }
  }

  for (final lang in ['en', 'ar']) {
    for (final scale in [1.0, 1.3]) {
      testWidgets('every family panel, $lang at ${scale}x', (tester) async {
        if (!run) return;
        tester.view.physicalSize = const Size(1320, 2868);
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);
        SharedPreferences.setMockInitialValues({});
        final store = await Store.open();
        appLocale.value = lang;
        for (final group in allGroups) {
          await tester.pumpWidget(MaterialApp(
            key: ValueKey('panel-${group.id}-$lang-$scale'),
            debugShowCheckedModeBanner: false,
            theme: buildTheme(lang),
            locale: Locale(lang),
            builder: (context, c) => MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(scale),
              ),
              child: Directionality(
                textDirection:
                    lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
                child: c ?? const SizedBox.shrink(),
              ),
            ),
            home: DeductionsTab(store: store, initialGroup: group.id),
          ));
          await tester.pump(const Duration(milliseconds: 120));
          expect(tester.takeException(), isNull,
              reason: '${group.id} $lang ${scale}x panel');
          final scrollable = find.byType(Scrollable).first;
          await tester.drag(scrollable, const Offset(0, -600));
          await tester.pump(const Duration(milliseconds: 120));
          expect(tester.takeException(), isNull,
              reason: '${group.id} $lang ${scale}x panel scrolled');
        }
      });
    }
  }
}
