/// What the stores sell. The SDK keys are empty until the RevenueCat project
/// for this app exists, so billing stays unconfigured and the gate fails
/// closed: free content open, the rest locked.
class IapConfig {
  IapConfig._();

  static const String entitlementId = 'pro';
  static const String defaultOfferingId = 'default';

  /// A deduction guide is used hardest in one season and then kept, so this
  /// app sells a yearly plan and a lifetime unlock rather than a weekly one.
  /// Fleet naming: `pro_<period>` on Google Play, and the same id behind the
  /// bundle prefix on the App Store. Billing matches either shape.
  static const String yearly = 'pro_yearly';
  static const String lifetime = 'pro_lifetime';

  /// The discount offer shown when the first paywall is closed (owner rule):
  /// real discount products with their own store prices, in the `discount`
  /// RevenueCat offering. Closing the discount offer goes home.
  static const String discountOfferingId = 'discount';
  static const String yearlyDiscount = 'pro_yearly_discount';
  static const String lifetimeDiscount = 'pro_lifetime_discount';

  static const List<String> productIds = [yearly, lifetime];
  static const List<String> discountProductIds = [
    yearlyDiscount,
    lifetimeDiscount,
  ];

  /// This app's own RevenueCat project (RoidNet, read 2026-12-17). A public
  /// SDK key is made to ship inside the app: it can only read this project's
  /// offerings, never the account. A build needs no extra input, and an empty
  /// `--dart-define` falls back here instead of blanking the key.
  static const String _androidDefine = String.fromEnvironment('RC_ANDROID_KEY');
  static const String _iosDefine = String.fromEnvironment('RC_IOS_KEY');
  static const String _androidBuiltIn = 'goog_UIpcWWWqTQAUZiuRxXdDabnIJOq';
  static const String _iosBuiltIn = 'appl_bzzQQybenhGJMKnsprLBEdXAsYH';

  static const String revenueCatApiKeyAndroid =
      _androidDefine == '' ? _androidBuiltIn : _androidDefine;
  static const String revenueCatApiKeyIos =
      _iosDefine == '' ? _iosBuiltIn : _iosDefine;
}
