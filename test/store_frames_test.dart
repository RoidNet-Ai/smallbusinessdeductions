// Renders this app's own screens at phone size so the store art is built from
// the real UI.
//   STORE_FRAMES=1 FRAME_LANG=en flutter test test/store_frames_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:smallbusinessdeductions/content/deductions.dart';
import 'package:smallbusinessdeductions/content/guides.dart';
import 'package:smallbusinessdeductions/core/store.dart';
import 'package:smallbusinessdeductions/core/strings.dart';
import 'package:smallbusinessdeductions/features/deduction_flow.dart';
import 'package:smallbusinessdeductions/features/deductions_tab.dart';
import 'package:smallbusinessdeductions/features/guide_page.dart';
import 'package:smallbusinessdeductions/features/log_page.dart';
import 'package:smallbusinessdeductions/features/paywall_page.dart';
import 'package:smallbusinessdeductions/features/tools_page.dart';
import 'package:smallbusinessdeductions/features/checklist_page.dart';
import 'package:smallbusinessdeductions/features/quarterly_page.dart';
import 'package:smallbusinessdeductions/main.dart';

import 'package:clock/clock.dart';

/// The instant every frame is drawn at: the day the set was shot. These screens
/// print dates and countdowns, so a capture taken on the wall clock asserts that
/// day - a countdown moves a day per day and the frame goes red with no commit
/// to blame. The harness pins the clock here; lib/ reads it through clock.now().
final DateTime kShotAt = DateTime.utc(2026, 12, 21, 9, 30);

/// A capture test with the clock frozen at [kShotAt] for the whole body, so
/// every date on every frame comes from the pin and not from the runner.
void shotTest(String description, Future<void> Function(WidgetTester tester) body,
    {dynamic skip, Timeout? timeout, List<String>? tags}) {
  testWidgets(description,
      (tester) => withClock(Clock.fixed(kShotAt), () => body(tester)),
      skip: skip, timeout: timeout, tags: tags);
}

Future<void> _fonts() async {
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root == null) {
    fail('FLUTTER_ROOT is not set; without it every icon is a box');
  }
  for (final (family, path) in [
    ('Almarai', 'assets/fonts/Almarai-Regular.ttf'),
    ('Almarai', 'assets/fonts/Almarai-Bold.ttf'),
    ('Almarai', 'assets/fonts/Almarai-ExtraBold.ttf'),
    ('MaterialIcons',
        '$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf'),
  ]) {
    final loader = FontLoader(family)
      ..addFont(
        Future.value(ByteData.sublistView(File(path).readAsBytesSync())),
      );
    await loader.load();
  }
}

Future<void> _write(WidgetTester tester, GlobalKey key, String lang,
    String name) async {
  await tester.runAsync(() async {
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3);
    final data = (await image.toByteData(format: ui.ImageByteFormat.png))!;
    final dir = Directory('store/frames/$lang')..createSync(recursive: true);
    final bytes = data.buffer.asUint8List();
    File('${dir.path}/$name.png').writeAsBytesSync(bytes);
    image.dispose();
    // ignore: avoid_print
    print('wrote store/frames/$lang/$name.png (${bytes.length} bytes)');
  });
}

void main() {
  shotTest('store frames', (tester) async {
    if (Platform.environment['STORE_FRAMES'] != '1') {
      markTestSkipped('needs STORE_FRAMES=1; the frames are taken locally');
      return;
    }
    final lang = Platform.environment['FRAME_LANG'] ?? 'en';
    appLocale.value = lang;
    SharedPreferences.setMockInitialValues({
      'locale': lang,
      'onboarding': true,
      'paywall': true,
      'expenses': [
        '{"id":"e1","groupId":"vehicle","cents":8640,"note":"Client site visit","date":"2026-03-02T09:00:00.000"}',
        '{"id":"e2","groupId":"software","cents":4900,"note":"Invoicing software","date":"2026-03-04T09:00:00.000"}',
        '{"id":"e3","groupId":"meals","cents":3250,"note":"Client lunch","date":"2026-03-06T09:00:00.000"}',
        '{"id":"e4","groupId":"home","cents":15000,"note":"Internet, business share","date":"2026-03-08T09:00:00.000"}',
      ],
    });
    await _fonts();
    tester.view.physicalSize = const Size(1320, 2868);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final store = await Store.open();
    final key = GlobalKey();

    // `scroll` exists because two slots can be the same picture for a reason that
    // is not a defect in the capture: the difference is below the fold. family.png
    // was byte-identical to 01-deductions.png because the group filter changes the
    // list under the chips, not the chips themselves, so the frame has to be moved
    // to show what the slot is for.
    Future<void> shot(String name, Widget page,
        {int taps = 0, double scroll = 0}) async {
      await tester.pumpWidget(
        DeductionsApp(
          store: store,
          home: RepaintBoundary(
            key: key,
            child: KeyedSubtree(
              key: ValueKey(name),
              child: MediaQuery(
              data: const MediaQueryData(
                size: Size(440, 956),
                padding: EdgeInsets.only(top: 54, bottom: 30),
                viewPadding: EdgeInsets.only(top: 54, bottom: 30),
              ),
                child: page,
              ),
            ),
          ),
        ),
      );
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 220));
      }
      for (var t = 0; t < taps; t++) {
        await tester.tap(find.byType(FilledButton).last);
        for (var i = 0; i < 4; i++) {
          await tester.pump(const Duration(milliseconds: 220));
        }
      }
      if (scroll != 0) {
        final scrollable = find.byType(Scrollable);
        if (scrollable.evaluate().isEmpty) {
          fail('shot $name asked to scroll ${scroll}px but the page has no Scrollable, '
              'so the frame would be the top of the page again');
        }
        await tester.drag(scrollable.first, Offset(0, scroll));
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 220));
        }
      }
      await _write(tester, key, lang, name);
    }

    await shot('01-deductions', DeductionsTab(store: store));
    await shot('family', DeductionsTab(store: store, initialGroup: 'gifts'),
        scroll: -260);
    await shot(
      '02-deduction',
      DeductionFlow(deduction: deductions.first, store: store),
    );
    await shot('03-guide', GuidePage(guide: guides.first));
    await shot('04-tools', ToolsPage(store: store));
    await shot(
      '05-mileage',
      CalculatorPage(kind: 0, title: s['toolMileage']),
    );
    await shot(
      '06-quarterly',
      CalculatorPage(kind: 2, title: s['toolQuarterly']),
    );
    await shot('07-log', LogPage(store: store));
    // Two frames the compositor composes and the walk did not shoot, so they
    // were shipping from captures an older walk had left in the tree.
    await shot('11-checklist', ChecklistPage(store: store));
    await shot('12-quarterly-dates', QuarterlyPage(store: store));
    await shot(
      '09-home-office',
      const CalculatorPage(kind: 1, title: 'Home office'),
    );
    // A search in progress: the list filtered down to one family.
    await tester.pumpWidget(
      DeductionsApp(
        store: store,
        home: RepaintBoundary(
          key: key,
          child: MediaQuery(
            data: const MediaQueryData(
              size: Size(440, 956),
              padding: EdgeInsets.only(top: 54, bottom: 30),
              viewPadding: EdgeInsets.only(top: 54, bottom: 30),
            ),
            child: KeyedSubtree(
              key: const ValueKey('search'),
              child: DeductionsTab(store: store),
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 250));
    await tester.enterText(
      find.byType(TextField).first,
      lang == 'ar' ? 'المسافات' : 'mileage',
    );
    await tester.pump(const Duration(milliseconds: 400));
    await _write(tester, key, lang, '10-search');
    await shot('08-pro', PaywallPage(store: store));
    // The second step of the flow, not a second copy of the first: 02-flow was the
    // same widget as 02-deduction with no store, which rendered the same bytes.
    await shot('02-flow', SizedBox(width: 440, height: 956, child: DeductionFlow(deduction: deductions.first)), taps: 1);
    await shot('03-flow-mistake',
        SizedBox(width: 440, height: 956, child: DeductionFlow(deduction: deductions.first)),
        taps: 3);
  });
}
