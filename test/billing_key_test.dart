import 'package:flutter_test/flutter_test.dart';
import 'package:smallbusinessdeductions/core/iap_config.dart';

/// The paywall is dead without a RevenueCat key in the build, and a product
/// id that the store and RevenueCat do not share leaves it with no package.
/// These are this app's own public keys, read from the RevenueCat project
/// (RoidNet) on 2026-12-17. A public SDK key can only read this app's
/// offerings, so shipping it is what it is for.
void main() {
  test('the build carries this app\'s RevenueCat public keys', () {
    expect(IapConfig.revenueCatApiKeyAndroid, 'goog_UIpcWWWqTQAUZiuRxXdDabnIJOq');
    expect(IapConfig.revenueCatApiKeyIos, 'appl_bzzQQybenhGJMKnsprLBEdXAsYH');
  });

  test('product ids follow the fleet naming scheme', () {
    expect(IapConfig.yearly, 'pro_yearly');
    expect(IapConfig.lifetime, 'pro_lifetime');
    expect(IapConfig.productIds, ['pro_yearly', 'pro_lifetime']);
  });
}
