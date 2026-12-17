import 'package:flutter/foundation.dart';

/// The AdMob identifiers this app is wired to.
///
/// They are this app's own record on the AdMob account (pub-1953373847953177),
/// read back from the AdMob API on 2026-12-17. An id that is missing,
/// malformed or Google's test publisher turns ads off rather than shipping a
/// build that looks wired and earns nothing. [isConfigured] is the one thing
/// the rest of the app reads.
class AdConfig {
  AdConfig._();

  static const String testPublisher = 'ca-app-pub-3940256099942544';

  static const String androidAppId = 'ca-app-pub-1953373847953177~7695740618';
  static const String iosAppId = 'ca-app-pub-1953373847953177~1752827996';
  static const String androidBannerUnitId = 'ca-app-pub-1953373847953177/6982258898';
  static const String iosBannerUnitId = 'ca-app-pub-1953373847953177/7664785171';
  static const String androidInterstitialUnitId = 'ca-app-pub-1953373847953177/9934570341';
  static const String iosInterstitialUnitId = 'ca-app-pub-1953373847953177/2279441603';

  /// Capture builds run with ads off: a store screenshot may not carry an ad.
  static const bool captureMode = bool.fromEnvironment('CAPTURE_MODE');

  static bool get isIos => defaultTargetPlatform == TargetPlatform.iOS;

  static String get appId => isIos ? iosAppId : androidAppId;
  static String get bannerUnitId => isIos ? iosBannerUnitId : androidBannerUnitId;
  static String get interstitialUnitId =>
      isIos ? iosInterstitialUnitId : androidInterstitialUnitId;

  static bool get isConfigured =>
      !captureMode &&
      isReal(androidAppId) &&
      isReal(iosAppId) &&
      isReal(androidBannerUnitId) &&
      isReal(iosBannerUnitId);

  static final RegExp _shape = RegExp(r'^ca-app-pub-\d{16}[~/]\d+$');

  static bool isReal(String id) =>
      _shape.hasMatch(id) && !id.startsWith(testPublisher);
}
