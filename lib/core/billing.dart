import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart' hide Store;

import 'iap_config.dart';
import 'store.dart';

/// Pro entitlement state, fail-closed.
///
/// The gate is `!isPro`, always. It is never conditioned on RevenueCat being
/// configured: if the SDK key is missing or init fails, free content stays
/// open and paid content stays locked, while a cached entitlement still
/// unlocks a subscriber who is offline.
class Billing {
  Billing._();

  static final ValueNotifier<bool> isPro = ValueNotifier<bool>(false);
  static bool configured = false;
  static String? lastError;

  static bool get gating => !isPro.value;

  /// The free slice: two whole families of deductions (vehicle and home
  /// office) plus the guides and the log, so the app is useful before it is
  /// paid for. Everything else needs Pro.
  static const Set<String> freeGroups = {'vehicle', 'home'};

  static Future<void> start(Store store) async {
    isPro.value = store.cachedPro;
    final key = defaultTargetPlatform == TargetPlatform.iOS
        ? IapConfig.revenueCatApiKeyIos
        : IapConfig.revenueCatApiKeyAndroid;
    configured = key.isNotEmpty && !kIsWeb;
    if (!configured) {
      debugPrint('Billing: unconfigured (no SDK key), gate stays closed');
      return;
    }
    try {
      await Purchases.configure(PurchasesConfiguration(key));
      final info = await Purchases.getCustomerInfo();
      await _apply(store, info);
      debugPrint('Billing: ready pro=${isPro.value}');
    } catch (e) {
      lastError = '$e';
      debugPrint('Billing: init failed, cached pro=${isPro.value}');
    }
  }

  static Future<void> _apply(Store store, CustomerInfo info) async {
    final active =
        info.entitlements.all[IapConfig.entitlementId]?.isActive ?? false;
    isPro.value = active;
    await store.setCachedPro(active);
  }

  /// The packages this app sells, in the order the paywall shows them.
  /// Empty when billing is unconfigured or the store has nothing yet; the
  /// paywall then says so instead of inventing a price.
  /// Test hook: the packages a widget test walks the paywall with, so the
  /// sheet can be rendered without a store. Null in every real run.
  @visibleForTesting
  static List<Package>? debugPackages;

  static Future<List<Package>> packages() async {
    if (debugPackages != null) return debugPackages!;
    if (!configured) return const [];
    try {
      final offerings = await Purchases.getOfferings();
      final available = offerings.current?.availablePackages ?? const <Package>[];
      Package? match(String id) {
        for (final p in available) {
          final storeId = p.storeProduct.identifier;
          if (storeId == id ||
              storeId.startsWith('$id:') ||
              storeId.endsWith('.$id')) {
            return p;
          }
        }
        return null;
      }

      return [
        for (final id in IapConfig.productIds)
          if (match(id) != null) match(id)!,
      ];
    } catch (e) {
      lastError = '$e';
      return const [];
    }
  }

  static Future<bool> purchase(Store store, Package package) async {
    if (!configured) return false;
    try {
      final result = await Purchases.purchase(PurchaseParams.package(package));
      await _apply(store, result.customerInfo);
      return isPro.value;
    } catch (e) {
      lastError = '$e';
      return false;
    }
  }

  static Future<bool> restore(Store store) async {
    if (!configured) return isPro.value;
    try {
      final info = await Purchases.restorePurchases();
      await _apply(store, info);
      return isPro.value;
    } catch (e) {
      lastError = '$e';
      return false;
    }
  }
}
