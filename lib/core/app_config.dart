import 'package:material_ui/material_ui.dart';

/// Central app configuration (RoidNet standard): identity, links, contact.
class AppConfig {
  AppConfig._();

  static const String appNameEn = 'Small Business Tax Deductions';
  static const String appNameAr = 'خصومات المشاريع الصغيرة';

  static const String packageName = 'com.roidnet.smallbusinessdeductions';
  static String get packageSuffix =>
      packageName.replaceFirst('com.roidnet.', '');

  /// Aubergine and gold: a ledger, not a dashboard. This app's own identity,
  /// deliberately nothing like the contract app's navy and copper.
  static const Color seed = Color(0xFF2B1B3D);
  static const Color accent = Color(0xFFE8B84B);
  static const Color paper = Color(0xFFFAF6EF);

  static const String defaultLocale = 'en';

  static String get privacyPolicyUrl =>
      'https://roidnet.com/links/app-privacy.html?utm_source=$packageSuffix';
  static String get termsOfUseUrl =>
      'https://roidnet.com/links/app-terms.html?utm_source=$packageSuffix';
  static String get ourAppsUrl =>
      'https://roidnet.com/links/apps.html?utm_source=$packageSuffix';
  static String get whatsappChannelUrl =>
      'https://roidnet.com/l/wa-channel/?utm_source=$packageSuffix';
  static const String supportEmail = 'info@roidnet.com';
  static const String developerName = 'RoidNet';
  static const String whatsappNumber = '+963933025098';

  static String getWhatsappUrl(String languageCode) {
    final isArabic = languageCode == 'ar';
    final appName = isArabic ? appNameAr : appNameEn;
    final message = isArabic
        ? 'السلام عليكم، أرغب بتطوير تطبيقات مخصصة لعملي، وأريد الاستفسار عن الخدمات والأسعار ومدة التنفيذ. أنا قادم من تطبيق ($appName).'
        : 'Hello, I would like to develop custom apps for my business. Please tell me about your services, prices and timeline. I am coming from the ($appName) app.';
    return 'https://wa.me/${whatsappNumber.replaceAll('+', '').replaceAll(' ', '')}'
        '?text=${Uri.encodeComponent(message)}';
  }

  static String get playStoreUrl =>
      'https://play.google.com/store/apps/details?id=$packageName';
  static const String playSubscriptionsUrl =
      'https://play.google.com/store/account/subscriptions';
  static const String appStoreSubscriptionsUrl =
      'https://apps.apple.com/account/subscriptions';
}
