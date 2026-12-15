/// What the stores sell. The SDK keys are empty until the RevenueCat project
/// for this app exists, so billing stays unconfigured and the gate fails
/// closed: free content open, the rest locked.
class IapConfig {
  IapConfig._();

  static const String entitlementId = 'pro';
  static const String defaultOfferingId = 'default';

  /// A deduction guide is used hardest in one season and then kept, so this
  /// app sells a yearly plan and a lifetime unlock rather than a weekly one.
  static const String yearly =
      'com.roidnet.smallbusinessdeductions.pro.yearly';
  static const String lifetime =
      'com.roidnet.smallbusinessdeductions.pro.lifetime';

  static const List<String> productIds = [yearly, lifetime];

  static const String revenueCatApiKeyAndroid = '';
  static const String revenueCatApiKeyIos = '';
}
