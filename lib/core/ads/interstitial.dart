import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../billing.dart';
import 'ad_config.dart';
import 'ads_init.dart';

/// One interstitial, preloaded and shown on a natural break, never on launch
/// and never twice in a row. Pro removes it entirely.
class Interstitial {
  Interstitial._();

  static InterstitialAd? _ad;
  static int _shown = 0;
  static DateTime? _lastShown;

  static int get shownCount => _shown;

  static Future<void> preload() async {
    if (!AdConfig.isConfigured || Billing.isPro.value) return;
    await AdsInit.whenReady();
    if (!AdsInit.adsReady.value || _ad != null) return;
    try {
      await InterstitialAd.load(
        adUnitId: AdConfig.interstitialUnitId,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (ad) => _ad = ad,
          onAdFailedToLoad: (error) {
            _ad = null;
            debugPrint('Interstitial: load failed ${error.code}');
          },
        ),
      );
    } catch (e) {
      debugPrint('Interstitial: load threw $e');
    }
  }

  /// Shows at most once every three minutes, and only after the user has
  /// already done something worth a break.
  static Future<void> maybeShow() async {
    if (Billing.isPro.value) return;
    final now = DateTime.now();
    if (_lastShown != null &&
        now.difference(_lastShown!) < const Duration(minutes: 3)) {
      return;
    }
    final ad = _ad;
    if (ad == null) {
      await preload();
      return;
    }
    _ad = null;
    _lastShown = now;
    _shown++;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        preload();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        preload();
      },
    );
    await ad.show();
  }
}
