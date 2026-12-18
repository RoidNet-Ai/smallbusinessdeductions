import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smallbusinessdeductions/content/guides_extra.dart';
import 'package:smallbusinessdeductions/content/guides_more.dart';
import 'package:smallbusinessdeductions/content/library.dart';
import 'package:smallbusinessdeductions/core/billing.dart';
import 'package:smallbusinessdeductions/core/iap_config.dart';
import 'package:smallbusinessdeductions/core/store.dart';
import 'package:smallbusinessdeductions/core/strings.dart';
import 'package:smallbusinessdeductions/core/theme.dart';
import 'package:smallbusinessdeductions/features/deductions_tab.dart';
import 'package:smallbusinessdeductions/features/deduction_flow.dart';
import 'package:smallbusinessdeductions/features/guide_page.dart';
import 'package:smallbusinessdeductions/features/log_page.dart';
import 'package:smallbusinessdeductions/features/paywall_page.dart';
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

final Map<String, Object?> _offering = {
  'identifier': 'default',
  'serverDescription': 'Default offering',
  'metadata': <String, Object?>{},
  'availablePackages': [
    _package(r'$rc_annual', 'ANNUAL', IapConfig.yearly, 'Pro yearly', r'$19.99'),
    _package(r'$rc_lifetime', 'LIFETIME', IapConfig.lifetime, 'Pro lifetime',
        r'$49.99'),
  ],
};

final Map<String, Object?> _offerings = {
  'all': {'default': _offering},
  'current': _offering,
};

void mockStoreOffering() {
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(const MethodChannel('purchases_flutter'),
          (call) async => call.method == 'getOfferings' ? _offerings : null);
  Billing.configured = true;
}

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

  Future<Store> openStore() async {
    SharedPreferences.setMockInitialValues({});
    return Store.open();
  }

  Future<void> frame(
    WidgetTester tester,
    String lang,
    String name,
    Widget child, {
    int taps = 0,
  }) async {
    if (!run) return;
    tester.view.physicalSize = const Size(1320, 2868);
    tester.view.devicePixelRatio = 3;
    // The status bar and the home indicator a real phone has, so the frames
    // clear the notch in both directions instead of sitting under it.
    tester.view.padding = const FakeViewPadding(top: 156, bottom: 102);
    addTearDown(tester.view.reset);
    appLocale.value = lang;
    await tester.pumpWidget(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildTheme(lang),
      locale: Locale(lang),
      builder: (context, c) => Directionality(
        textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child: c ?? const SizedBox.shrink(),
      ),
      home: child,
    ));
    await tester.pump(const Duration(milliseconds: 200));
    for (var i = 0; i < taps; i++) {
      await tester.tap(find.text(s['next']));
      await tester.pump(const Duration(milliseconds: 200));
    }
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../store/frames/$lang/$name.png'),
    );
  }

  for (final lang in ['en', 'ar']) {
    testWidgets('home $lang', (tester) async {
      final store = await openStore();
      await frame(tester, lang, '01-deductions', DeductionsTab(store: store));
    });
    testWidgets('flow $lang', (tester) async {
      await openStore();
      await frame(tester, lang, '02-flow',
          DeductionFlow(deduction: allDeductions.first));
    });
    testWidgets('flow numbers $lang', (tester) async {
      await openStore();
      await frame(tester, lang, '03-flow-numbers',
          DeductionFlow(deduction: allDeductions.first),
          taps: 2);
    });
    testWidgets('flow mistake $lang', (tester) async {
      await openStore();
      await frame(tester, lang, '03-flow-mistake',
          DeductionFlow(deduction: allDeductions.first),
          taps: 4);
    });
    testWidgets('guide $lang', (tester) async {
      await openStore();
      await frame(tester, lang, '03-guide', GuidePage(guide: moreGuides.first));
    });
    testWidgets('tools $lang', (tester) async {
      final store = await openStore();
      await frame(tester, lang, '04-tools', ToolsPage(store: store));
    });
    testWidgets('mileage $lang', (tester) async {
      await openStore();
      await frame(tester, lang, '05-mileage',
          CalculatorPage(kind: 0, title: s['toolMileage']));
    });
    testWidgets('quarterly $lang', (tester) async {
      await openStore();
      await frame(tester, lang, '06-quarterly',
          CalculatorPage(kind: 2, title: s['toolQuarterly']));
    });
    testWidgets('log $lang', (tester) async {
      final store = await openStore();
      await frame(tester, lang, '07-log', LogPage(store: store));
    });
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
    });
    testWidgets('pro $lang', (tester) async {
      final store = await openStore();
      await frame(tester, lang, '08-pro',
          PaywallPage(store: store, dismissible: false));
    });
    testWidgets('home office $lang', (tester) async {
      await openStore();
      await frame(tester, lang, '09-home-office',
          CalculatorPage(kind: 1, title: s['toolHomeOffice']));
    });
    testWidgets('guide mileage $lang', (tester) async {
      await openStore();
      await frame(tester, lang, '11-guide-mileage',
          GuidePage(guide: extraGuides.first));
    });
    testWidgets('flow inventory $lang', (tester) async {
      await openStore();
      final cogs = allDeductions.firstWhere((d) => d.id == 'd-cogs');
      await frame(tester, lang, '10-flow-inventory',
          DeductionFlow(deduction: cogs),
          taps: 4);
    });
    testWidgets('family $lang', (tester) async {
      final store = await openStore();
      await frame(tester, lang, 'family',
          DeductionsTab(store: store, initialGroup: 'depreciation'));
    });
  }
}
