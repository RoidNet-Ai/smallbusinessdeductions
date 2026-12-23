import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../billing.dart';
import 'ad_config.dart';
import 'ads_init.dart';

/// Full-screen formats: interstitial at natural breaks, app-open on return
/// from background, rewarded only when the user asks for it. Policy-safe:
/// never on cold launch, never back to back, 30s cooldown after any
/// full-screen ad, app-open expires after 4 hours, Pro removes all.
class FullscreenAds {
  FullscreenAds._();

  static InterstitialAd? _interstitial;
  static AppOpenAd? _appOpen;
  static DateTime? _appOpenLoadedAt;
  static RewardedAd? _rewarded;
  static bool _showing = false;
  static DateTime? _lastShown;
  static DateTime? _lastDismissed;

  static bool get _blocked =>
      Billing.isPro.value ||
      _showing ||
      !AdsInit.adsReady.value ||
      (_lastDismissed != null &&
          clock.now().difference(_lastDismissed!) <
              const Duration(seconds: 30));

  static Future<void> preloadAll() async {
    if (!AdConfig.isConfigured || Billing.isPro.value) return;
    await AdsInit.whenReady();
    if (!AdsInit.adsReady.value) return;
    await Future.wait([_loadInterstitial(), _loadAppOpen(), _loadRewarded()]);
  }

  static Future<void> _loadInterstitial() async {
    if (_interstitial != null || !AdConfig.isUsable(AdConfig.interstitialUnitId)) {
      return;
    }
    await InterstitialAd.load(
      adUnitId: AdConfig.interstitialUnitId,
      request: const AdRequest(nonPersonalizedAds: true),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitial = ad;
          debugPrint('Ads: interstitial loaded');
        },
        onAdFailedToLoad: (e) =>
            debugPrint('Ads: interstitial failed ${e.code}'),
      ),
    );
  }

  static Future<void> _loadAppOpen() async {
    if (_appOpen != null || !AdConfig.isUsable(AdConfig.appOpenUnitId)) return;
    await AppOpenAd.load(
      adUnitId: AdConfig.appOpenUnitId,
      request: const AdRequest(nonPersonalizedAds: true),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) {
          _appOpen = ad;
          _appOpenLoadedAt = clock.now();
          debugPrint('Ads: app-open loaded');
        },
        onAdFailedToLoad: (e) =>
            debugPrint('Ads: app-open failed ${e.code}'),
      ),
    );
  }

  static Future<void> _loadRewarded() async {
    if (_rewarded != null || !AdConfig.isUsable(AdConfig.rewardedUnitId)) {
      return;
    }
    await RewardedAd.load(
      adUnitId: AdConfig.rewardedUnitId,
      request: const AdRequest(nonPersonalizedAds: true),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewarded = ad;
          debugPrint('Ads: rewarded loaded');
        },
        onAdFailedToLoad: (e) => debugPrint('Ads: rewarded failed ${e.code}'),
      ),
    );
  }

  static FullScreenContentCallback<T> _callbacks<T extends Ad>(
    void Function() reload,
  ) {
    return FullScreenContentCallback<T>(
      onAdShowedFullScreenContent: (_) {
        _showing = true;
        debugPrint('Ads: fullscreen shown');
      },
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _showing = false;
        _lastDismissed = clock.now();
        reload();
      },
      onAdFailedToShowFullScreenContent: (ad, e) {
        ad.dispose();
        _showing = false;
        _lastDismissed = clock.now();
        debugPrint('Ads: fullscreen failed to show ${e.code}');
        reload();
      },
    );
  }

  /// Natural break only (a finished deduction or guide), at most once
  /// every three minutes.
  static Future<void> maybeShowInterstitial() async {
    if (_blocked) return;
    final now = clock.now();
    if (_lastShown != null &&
        now.difference(_lastShown!) < const Duration(minutes: 3)) {
      return;
    }
    final ad = _interstitial;
    if (ad == null) {
      await _loadInterstitial();
      return;
    }
    _interstitial = null;
    _lastShown = now;
    ad.fullScreenContentCallback =
        _callbacks<InterstitialAd>(_loadInterstitial);
    await ad.show();
  }

  /// Return from background only; the caller never calls this on launch.
  static Future<void> maybeShowAppOpen() async {
    if (_blocked) return;
    final ad = _appOpen;
    final loadedAt = _appOpenLoadedAt;
    if (ad == null ||
        loadedAt == null ||
        clock.now().difference(loadedAt) > const Duration(hours: 4)) {
      _appOpen?.dispose();
      _appOpen = null;
      await _loadAppOpen();
      return;
    }
    _appOpen = null;
    _appOpenLoadedAt = null;
    ad.fullScreenContentCallback = _callbacks<AppOpenAd>(_loadAppOpen);
    await ad.show();
  }

  static bool get rewardedReady => _rewarded != null && !_blocked;

  /// Shows the rewarded ad the user asked for. Returns true only when the
  /// reward was actually earned.
  static Future<bool> showRewarded() async {
    if (Billing.isPro.value) return false;
    if (_rewarded == null) await _loadRewarded();
    final ad = _rewarded;
    if (ad == null) return false;
    _rewarded = null;
    final earned = Completer<bool>();
    ad.fullScreenContentCallback = FullScreenContentCallback<RewardedAd>(
      onAdShowedFullScreenContent: (_) => _showing = true,
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _showing = false;
        _lastDismissed = clock.now();
        if (!earned.isCompleted) earned.complete(false);
        _loadRewarded();
      },
      onAdFailedToShowFullScreenContent: (ad, e) {
        ad.dispose();
        _showing = false;
        _lastDismissed = clock.now();
        if (!earned.isCompleted) earned.complete(false);
        _loadRewarded();
      },
    );
    await ad.show(
      onUserEarnedReward: (_, _) {
        if (!earned.isCompleted) earned.complete(true);
      },
    );
    return earned.future;
  }
}
