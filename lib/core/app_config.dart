import 'package:material_ui/material_ui.dart';

/// Central app configuration (RoidNet standard): identity, links, contact.
class AppConfig {
  AppConfig._();

  static final scheduleCInstructions = Uri.https(
    'www.irs.gov', '/instructions/i1040sc', {'utm_source': 'smallbusinessdeductions'},
  );

  static const String appNameEn = 'Small Business Tax Deductions';
  static const String appNameAr = 'خصومات المشاريع الصغيرة';

  static const String packageName = 'com.roidnet.smallbusinessdeductions';
  static String get packageSuffix =>
      packageName.replaceFirst('com.roidnet.', '');

  /// Ledger pine: deep green ink, chalk paper, one persimmon accent for the
  /// number that matters. This app's own identity, nothing like the other
  /// RoidNet apps' navy, aubergine or pastel palettes.
  static const Color seed = Color(0xFF12352C);
  static const Color accent = Color(0xFFE2542A);
  static const Color paper = Color(0xFFF3F5F2);

  /// The rest of the palette, so no screen hardcodes a color.
  static const Color ink = Color(0xFF101E19);
  static const Color pineMid = Color(0xFF1E5A4A);
  static const Color mint = Color(0xFFD3E6DC);
  static const Color brass = Color(0xFFC08A2B);
  static const Color card = Color(0xFFFFFFFF);
  static const Color chalk = Color(0xFFF3F5F2);
  static const Color hair = Color(0xFFDEE5DF);
  static const Color muted = Color(0xFF5F6F68);
  static const Color persimmonSoft = Color(0xFFFBE4DA);
  static const Color brassSoft = Color(0xFFF7EBD2);

  static const String defaultLocale = 'en';

  static String get privacyPolicyUrl =>
      'https://roidnet.com/links/app-privacy.html?utm_source=$packageSuffix';
  static String get termsOfUseUrl =>
      'https://roidnet.com/links/app-terms.html?utm_source=$packageSuffix';
  /// The developer website, shown only in About/settings (owner rule
  /// 2026-12-18: the app leads with its own identity everywhere else).
  static String get websiteUrl =>
      'https://roidnet.com/?utm_source=$packageSuffix';
  static const String supportEmail = 'info@roidnet.com';
  static const String developerName = 'RoidNet';
  static const String whatsappNumber = '+963933025098';

  static String getWhatsappUrl(String languageCode) {
    final isArabic = languageCode == 'ar';
    final appName = isArabic ? appNameAr : appNameEn;
    // Arabic UI: development-services message. English/US UI: WhatsApp is
    // only a secondary support route in settings, so the message asks for
    // app support and never sells development services.
    final message = isArabic
        ? 'السلام عليكم، أرغب بتطوير تطبيقات مخصصة لعملي، وأريد الاستفسار عن الخدمات والأسعار ومدة التنفيذ. أنا قادم من تطبيق ($appName).'
        : 'Hello, I need help with the ($appName) app.';
    return 'https://wa.me/${whatsappNumber.replaceAll('+', '').replaceAll(' ', '')}'
        '?text=${Uri.encodeComponent(message)}';
  }

  static String get playStoreUrl =>
      'https://play.google.com/store/apps/details?id=$packageName';
  static const String appStoreId = '6848825555';
  static String get appStoreUrl =>
      'https://apps.apple.com/app/id$appStoreId';
  static const String playSubscriptionsUrl =
      'https://play.google.com/store/account/subscriptions';
  static const String appStoreSubscriptionsUrl =
      'https://apps.apple.com/account/subscriptions';
}
