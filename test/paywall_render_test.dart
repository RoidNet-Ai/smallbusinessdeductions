// The paywall's failure mode, pinned: with packages from the store it shows
// the plans and their prices, and with nothing from the store it shows the
// "purchases are not available" line instead. The second half is the control:
// it proves this test would have caught the dead paywall.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:purchases_flutter/purchases_flutter.dart' hide Store;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smallbusinessdeductions/core/billing.dart';
import 'package:smallbusinessdeductions/core/iap_config.dart';
import 'package:smallbusinessdeductions/core/store.dart';
import 'package:smallbusinessdeductions/core/strings.dart';
import 'package:smallbusinessdeductions/features/paywall_page.dart';

/// A package shaped exactly like the one RevenueCat hands the app, with the
/// identifiers this app's RevenueCat project actually serves.
Package _package(String identifier, String price) => Package.fromJson({
  'identifier': r'$rc_lifetime',
  'packageType': 'LIFETIME',
  'product': {
    'identifier': identifier,
    'description': 'Every guide and the log',
    'title': 'Pro Lifetime',
    'price': 49.99,
    'priceString': price,
    'currencyCode': 'USD',
    'productCategory': 'NON_SUBSCRIPTION',
  },
  'presentedOfferingContext': {'offeringIdentifier': 'default'},
});

Future<Store> _store() async {
  SharedPreferences.setMockInitialValues({});
  return Store.open();
}

Future<void> _pump(WidgetTester tester, List<Package> packages) async {
  final store = await _store();
  Billing.debugPackages = packages;
  addTearDown(() => Billing.debugPackages = null);
  appLocale.value = 'en';
  tester.view.physicalSize = const Size(1080, 4200);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(home: PaywallPage(store: store)),
  );
  await tester.pump(const Duration(milliseconds: 300));
}

void main() {
  testWidgets('with store packages the paywall sells, and never says '
      'purchases are unavailable', (tester) async {
    await _pump(tester, [
      _package(IapConfig.yearly, r'$19.99'),
      _package(IapConfig.lifetime, r'$49.99'),
    ]);
    expect(find.textContaining('49.99'), findsOneWidget);
    expect(find.text(s['paywallUnavailable']!), findsNothing);
  });

  testWidgets('the App Store product ids are matched too', (tester) async {
    await _pump(tester, [
      _package('com.roidnet.smallbusinessdeductions.pro_yearly', r'$19.99'),
      _package('com.roidnet.smallbusinessdeductions.pro_lifetime', r'$49.99'),
    ]);
    expect(find.textContaining('49.99'), findsOneWidget);
    expect(find.text(s['paywallUnavailable']!), findsNothing);
  });

  testWidgets('a long price in a wide currency still fits the plan card', (
    tester,
  ) async {
    await _pump(tester, [_package(IapConfig.lifetime, 'SAR 1,234.00')]);
    expect(find.textContaining('1,234.00'), findsOneWidget);
    expect(find.text(s['paywallUnavailable']!), findsNothing);
  });

  testWidgets('with nothing from the store the paywall says so', (
    tester,
  ) async {
    await _pump(tester, const []);
    expect(find.text(s['paywallUnavailable']!), findsOneWidget);
    expect(find.textContaining('49.99'), findsNothing);
  });
}
