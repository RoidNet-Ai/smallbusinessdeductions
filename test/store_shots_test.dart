import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smallbusinessdeductions/content/guides_extra.dart';
import 'package:smallbusinessdeductions/content/guides_more.dart';
import 'package:smallbusinessdeductions/content/library.dart';
import 'package:smallbusinessdeductions/core/billing.dart';
import 'package:smallbusinessdeductions/core/iap_config.dart';
import 'package:smallbusinessdeductions/core/store.dart';
import 'package:smallbusinessdeductions/core/strings.dart';
import 'package:smallbusinessdeductions/core/theme.dart';
import 'package:smallbusinessdeductions/features/checklist_page.dart';
import 'package:smallbusinessdeductions/features/deductions_tab.dart';
import 'package:smallbusinessdeductions/features/deduction_flow.dart';
import 'package:smallbusinessdeductions/features/guide_page.dart';
import 'package:smallbusinessdeductions/features/log_page.dart';
import 'package:smallbusinessdeductions/features/paywall_page.dart';
import 'package:smallbusinessdeductions/features/quarterly_page.dart';
import 'package:smallbusinessdeductions/features/settings_tab.dart';
import 'package:smallbusinessdeductions/features/tools_page.dart';

/// The store frames: this app's own screens at the size the art composer
/// expects. Run with SHOTS=1 flutter test test/store_shots_test.dart.
Future<void> _loadFont(String family, List<String> paths) async {
  final loader = FontLoader(family);
  for (final p in paths) {
    final bytes = await File(p).readAsBytes();
    loader.addFont(Future.value(ByteData.view(bytes.buffer)));
  }
  await loader.load();
}

/// A store frame is the shop window, so the paywall has to be shot in a state
/// where a person can buy: a current offering with both plans and a price on
/// each.
///
/// The prices below are INVENTED. They exist only so the frame shows a live
/// purchase control instead of the "purchases are unavailable" note, because
/// this app has no product in Play or App Store Connect yet. Replace both with
/// the prices the console returns before any frame is uploaded anywhere.
Map<String, Object?> _product(String id, String title, String priceString) => {
      'identifier': id,
      'description': title,
      'title': title,
      'price': double.parse(priceString.replaceAll(r'$', '')),
      'priceString': priceString,
      'currencyCode': 'USD',
      'productCategory': id.endsWith('yearly') ? 'SUBSCRIPTION' : 'NON_SUBSCRIPTION',
    };

Map<String, Object?> _package(String identifier, String type, String id,
        String title, String priceString) =>
    {
      'identifier': identifier,
      'packageType': type,
      'product': _product(id, title, priceString),
      'presentedOfferingContext': {
        'offeringIdentifier': 'default',
        'placementIdentifier': null,
        'targetingContext': null,
      },
    };

/// The prices the two stores charge today, as App Store Connect and the Play
/// console return them (the four products in `docs/revenuecat-setup.md`). The
/// paywall frame and the four product-review shots are shot with these, not
/// with invented ones: a screenshot that shows a price the app does not charge
/// is a false listing.
const _yearlyPrice = r'$29.99';
const _lifetimePrice = r'$59.99';
const _yearlyDiscountPrice = r'$19.99';
const _lifetimeDiscountPrice = r'$39.99';

Map<String, Object?> _offeringJson(String id, List<Map<String, Object?>> packages) => {
      'identifier': id,
      'serverDescription': id,
      'metadata': <String, Object?>{},
      'availablePackages': packages,
    };

final Map<String, Object?> _offering = _offeringJson('default', [
  _package(r'$rc_annual', 'ANNUAL', IapConfig.yearly, 'Pro yearly', _yearlyPrice),
  _package(r'$rc_lifetime', 'LIFETIME', IapConfig.lifetime, 'Pro lifetime',
      _lifetimePrice),
]);

final Map<String, Object?> _discountOffering = _offeringJson('discount', [
  _package(r'$rc_annual_discount', 'ANNUAL', IapConfig.yearlyDiscount,
      'Pro yearly discount', _yearlyDiscountPrice),
  _package(r'$rc_lifetime_discount', 'LIFETIME', IapConfig.lifetimeDiscount,
      'Pro lifetime discount', _lifetimeDiscountPrice),
]);

void mockOfferings({
  Map<String, Object?>? defaults,
  Map<String, Object?>? discount,
}) {
  final all = <String, Object?>{};
  if (defaults != null) all['default'] = defaults;
  if (discount != null) all['discount'] = discount;
  final payload = {'all': all, 'current': defaults};
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(const MethodChannel('purchases_flutter'),
          (call) async => call.method == 'getOfferings' ? payload : null);
  Billing.configured = true;
}

void mockStoreOffering() =>
    mockOfferings(defaults: _offering, discount: _discountOffering);

/// The app keeps receipt photos in its documents folder, so the capture has to
/// say where that folder is.
class _TestPathProvider extends PathProviderPlatform {
  _TestPathProvider(this.root);
  final String root;

  @override
  Future<String?> getApplicationDocumentsPath() async => root;

  @override
  Future<String?> getTemporaryPath() async => root;
}

String _expense(String id, String group, int cents, String note, String date,
        [String? receipt]) =>
    jsonEncode({
      'id': id,
      'groupId': group,
      'cents': cents,
      'note': note,
      'date': date,
      'receiptFile': receipt,
    });

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final run = Platform.environment['SHOTS'] == '1';

  setUp(mockStoreOffering);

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

  Future<Store> openStore([Map<String, Object> prefs = const {}]) async {
    SharedPreferences.setMockInitialValues(prefs);
    return Store.open();
  }

  /// A receipt photo is a file in the app's own documents folder, so the
  /// capture puts one there: the platform channel points at a temp folder and
  /// the fixture is copied in under the entry's id.
  Future<String> seedReceipt(String expenseId) async {
    final dir = Directory.systemTemp.createTempSync('sbd_docs');
    final receipts = Directory('${dir.path}/receipts')
      ..createSync(recursive: true);
    File('test/fixtures/receipt.jpg')
        .copySync('${receipts.path}/$expenseId.jpg');
    PathProviderPlatform.instance = _TestPathProvider(dir.path);
    return dir.path;
  }

  Future<void> frame(
    WidgetTester tester,
    String lang,
    String name,
    Widget child, {
    int taps = 0,
    Size size = const Size(1320, 2868),
    String? outPath,
    bool realIo = false,
    String? scrollToText,
    String? precachePath,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 3;
    // The status bar and the home indicator a real phone has, so the frames
    // clear the notch in both directions instead of sitting under it.
    tester.view.padding = const FakeViewPadding(top: 156, bottom: 102);
    addTearDown(tester.view.reset);
    appLocale.value = lang;
    final app = MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(lang),
      locale: Locale(lang),
      builder: (context, c) => Directionality(
        textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child: c ?? const SizedBox.shrink(),
      ),
      home: child,
    );
    if (realIo) {
      // A receipt photo is read and decoded from the disk, and image decoding
      // is real async work that the test's fake clock would never let finish.
      // Two real-time windows: the first lets the file future resolve and the
      // widget rebuild, the second lets the decoded frame arrive.
      await tester.runAsync(() async {
        await tester.pumpWidget(app);
        await Future<void>.delayed(const Duration(milliseconds: 400));
      });
      await tester.pump(const Duration(milliseconds: 200));
      for (var i = 0; i < 4; i++) {
        await tester.runAsync(() async {
          await Future<void>.delayed(const Duration(milliseconds: 200));
        });
        await tester.pump(const Duration(milliseconds: 50));
      }
    } else {
      await tester.pumpWidget(app);
    }
    await tester.pump(const Duration(milliseconds: 200));
    for (var i = 0; i < taps; i++) {
      await tester.tap(find.text(s['next']));
      await tester.pump(const Duration(milliseconds: 200));
    }
    if (scrollToText != null) {
      await tester.scrollUntilVisible(find.text(scrollToText), 160,
          scrollable: find.byType(Scrollable).first);
      await tester.pump(const Duration(milliseconds: 200));
    }
    if (precachePath != null) {
      // A file image cannot be decoded by the offscreen test renderer, so the
      // thumbnail is not painted here; the row's three receipt actions are.
      // Kept as a parameter so a device capture can slot in without changing
      // the call sites.
    }
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile(outPath ?? '../store/frames/$lang/$name.png'),
    );
    if (outPath == null) {
      // The same screen on a tablet: iPad Pro 13in is 1032x1376 points at 2x.
      // The layout has to hold a readable column at that width instead of
      // stretching the phone's, so this is a second capture, not a resize.
      tester.view.physicalSize = const Size(2064, 2752);
      tester.view.devicePixelRatio = 2;
      await tester.pump(const Duration(milliseconds: 200));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('../store/frames-ipad/$lang/$name.png'),
      );
    }
  }

  for (final lang in ['en', 'ar']) {
    testWidgets('home $lang', (tester) async {
      final store = await openStore();
      await frame(tester, lang, '01-deductions', DeductionsTab(store: store));
    }, skip: !run);
    testWidgets('flow $lang', (tester) async {
      await openStore();
      await frame(tester, lang, '02-flow',
          DeductionFlow(deduction: allDeductions.first));
    }, skip: !run);
    testWidgets('flow numbers $lang', (tester) async {
      await openStore();
      await frame(tester, lang, '03-flow-numbers',
          DeductionFlow(deduction: allDeductions.first),
          taps: 2);
    }, skip: !run);
    testWidgets('flow mistake $lang', (tester) async {
      await openStore();
      await frame(tester, lang, '03-flow-mistake',
          DeductionFlow(deduction: allDeductions.first),
          taps: 4);
    }, skip: !run);
    testWidgets('guide $lang', (tester) async {
      await openStore();
      await frame(tester, lang, '03-guide', GuidePage(guide: moreGuides.first));
    }, skip: !run);
    testWidgets('tools $lang', (tester) async {
      final store = await openStore();
      await frame(tester, lang, '04-tools', ToolsPage(store: store));
    }, skip: !run);
    testWidgets('mileage $lang', (tester) async {
      await openStore();
      await frame(tester, lang, '05-mileage',
          CalculatorPage(kind: 0, title: s['toolMileage']));
    }, skip: !run);
    testWidgets('quarterly $lang', (tester) async {
      await openStore();
      await frame(tester, lang, '06-quarterly',
          CalculatorPage(kind: 2, title: s['toolQuarterly']));
    }, skip: !run);
    testWidgets('log with a receipt $lang', (tester) async {
      final docs = await seedReceipt('e1');
      final store = await openStore({
        'logExplained': true,
        'expenses': <String>[
          _expense('e1', 'vehicle', 12450, 'Mileage for client visits',
              '2026-12-16T09:12:00.000', 'e1.jpg'),
          _expense('e2', 'equipment', 8419, 'Printer ink and paper',
              '2026-12-12T10:42:00.000'),
          _expense('e3', 'home', 6999, 'Home office internet, December',
              '2026-12-09T08:30:00.000'),
          _expense('e4', 'meals', 4850, 'Client lunch at Lakeside Cafe',
              '2026-12-04T13:05:00.000'),
        ],
      });
      // The export row is in frame now that it lays out (see the fix in
      // lib/features/log_page.dart). scrollToText stays available for a
      // capture of the entries alone if that row ever regresses again.
      await frame(tester, lang, '07-log', LogPage(store: store),
          realIo: true, precachePath: '$docs/receipts/e1.jpg');
    }, skip: !run);
    testWidgets('checklist $lang', (tester) async {
      final store = await openStore({
        'businessType': 'freelancer',
        'checklistExplained': true,
        'checklist': <String>[
          'freelancer:d-home-simplified:have',
          'freelancer:d-internet:have',
          'freelancer:d-phone:dont',
          'freelancer:d-computer:have',
          'freelancer:d-saas:dont',
        ],
      });
      await frame(tester, lang, '11-checklist', ChecklistPage(store: store));
    }, skip: !run);
    testWidgets('quarterly dates $lang', (tester) async {
      final store = await openStore({
        'quarterlyExplained': true,
        'remindersOn': true,
      });
      await frame(tester, lang, '12-quarterly-dates', QuarterlyPage(store: store));
    }, skip: !run);
    testWidgets('settings tab $lang', (tester) async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
        const MethodChannel('dev.fluttercommunity.plus/package_info'),
        (call) async => {
          'appName': 'Small Business Tax Deductions',
          'packageName': 'com.roidnet.smallbusinessdeductions',
          'version': '1.0.0',
          'buildNumber': '1',
        },
      );
      final store = await openStore();
      await frame(tester, lang, '16-settings', SettingsTab(store: store));
    }, skip: !run);
    testWidgets('pro $lang', (tester) async {
      final store = await openStore();
      await frame(tester, lang, '08-pro',
          PaywallPage(store: store, dismissible: false));
    }, skip: !run);
    testWidgets('home office $lang', (tester) async {
      await openStore();
      await frame(tester, lang, '09-home-office',
          CalculatorPage(kind: 1, title: s['toolHomeOffice']));
    }, skip: !run);
    testWidgets('guide mileage $lang', (tester) async {
      await openStore();
      await frame(tester, lang, '11-guide-mileage',
          GuidePage(guide: extraGuides.first));
    }, skip: !run);
    testWidgets('flow inventory $lang', (tester) async {
      await openStore();
      final cogs = allDeductions.firstWhere((d) => d.id == 'd-cogs');
      await frame(tester, lang, '10-flow-inventory',
          DeductionFlow(deduction: cogs),
          taps: 4);
    }, skip: !run);
    testWidgets('family $lang', (tester) async {
      final store = await openStore();
      await frame(tester, lang, 'family',
          DeductionsTab(store: store, initialGroup: 'depreciation'));
    }, skip: !run);
  }

  // App Store Connect wants one review screenshot per in-app purchase, showing
  // that product's own plan and price. Each is shot with an offering that holds
  // only that product, so the frame cannot show a price the product does not
  // charge. Written to store/review/ at iPhone 6.7in size.
  final reviewCases = <(String, bool, Map<String, Object?>?, Map<String, Object?>?)>[
    (
      'pro_yearly',
      false,
      _offeringJson('default', [
        _package(r'$rc_annual', 'ANNUAL', IapConfig.yearly, 'Pro yearly',
            _yearlyPrice),
      ]),
      null,
    ),
    (
      'pro_lifetime',
      false,
      _offeringJson('default', [
        _package(r'$rc_lifetime', 'LIFETIME', IapConfig.lifetime, 'Pro lifetime',
            _lifetimePrice),
      ]),
      null,
    ),
    (
      'pro_yearly_discount',
      true,
      null,
      _offeringJson('discount', [
        _package(r'$rc_annual_discount', 'ANNUAL', IapConfig.yearlyDiscount,
            'Pro yearly discount', _yearlyDiscountPrice),
      ]),
    ),
    (
      'pro_lifetime_discount',
      true,
      null,
      _offeringJson('discount', [
        _package(r'$rc_lifetime_discount', 'LIFETIME', IapConfig.lifetimeDiscount,
            'Pro lifetime discount', _lifetimeDiscountPrice),
      ]),
    ),
  ];
  for (final (name, discount, defaults, discountOffering) in reviewCases) {
    testWidgets('review shot $name', (tester) async {
      mockOfferings(defaults: defaults, discount: discountOffering);
      final store = await openStore();
      await frame(
        tester,
        'en',
        name,
        PaywallPage(store: store, dismissible: false, discount: discount),
        size: const Size(1290, 2796),
        outPath: '../store/review/$name.png',
      );
    }, skip: !run);
  }
}
