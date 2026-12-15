import 'package:flutter/foundation.dart';

/// The AdMob identifiers this app is wired to.
///
/// They are empty until the AdMob record for this app exists: an id that is
/// missing, malformed or Google's test publisher turns ads off rather than
/// shipping a build that looks wired and earns nothing. [isConfigured] is
/// the one thing the rest of the app reads.
class AdConfig {
  AdConfig._();

  static const String testPublisher = 'ca-app-pub-3940256099942544';

  static const String androidAppId = '';
  static const String iosAppId = '';
  static const String androidBannerUnitId = '';
  static const String iosBannerUnitId = '';
  static const String androidInterstitialUnitId = '';
  static const String iosInterstitialUnitId = '';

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
