import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Owner rules guard (Muhammad, 2026-12-15): Latin digits only, no Turkish
/// number, no phone number rendered as text, WhatsApp message is the
/// approved app-development text. Fails CI instead of reaching the owner.
void main() {
  final libFiles = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart'))
      .toList();

  test('no Arabic-Indic digits anywhere in lib', () {
    final bad = <String>[];
    final pattern = RegExp('[٠-٩۰-۹]');
    for (final file in libFiles) {
      if (pattern.hasMatch(file.readAsStringSync())) bad.add(file.path);
    }
    expect(bad, isEmpty, reason: bad.join(', '));
  });

  test('no Turkish number and no phone number as UI text', () {
    final bad = <String>[];
    for (final file in libFiles) {
      final text = file.readAsStringSync();
      if (text.contains('+90') || text.contains('905510185488')) {
        bad.add('${file.path}: turkish number');
      }
      // The Syrian number may exist only in AppConfig, behind the button.
      if (!file.path.endsWith('app_config.dart') &&
          (text.contains('963933025098') || text.contains('+963'))) {
        bad.add('${file.path}: phone number outside AppConfig');
      }
    }
    expect(bad, isEmpty, reason: bad.join(', '));
  });

  test('contact by market: Arabic WhatsApp services, English support', () {
    final config = File('lib/core/app_config.dart').readAsStringSync();
    // Arabic UI keeps the development-services message.
    expect(config.contains('أرغب بتطوير تطبيقات'), isTrue);
    // English/US UI never sells development services on WhatsApp; it is a
    // secondary support route behind the support email.
    expect(config.contains('custom apps'), isFalse);
    expect(config.contains('I need help with'), isTrue);
    expect(config.contains('info@roidnet.com'), isTrue);
    expect(config.contains('ملاحظات تطبيق'), isFalse);
  });

  test('app identity first: developer name only in settings About', () {
    // No RoidNet branding on home, onboarding, paywall or any feature
    // screen; settings shows it once, with the website link.
    for (final file in libFiles) {
      if (file.path.contains('features') &&
          !file.path.endsWith('settings_tab.dart')) {
        expect(file.readAsStringSync().contains('RoidNet'), isFalse,
            reason: file.path);
        expect(file.readAsStringSync().contains('developerName'), isFalse,
            reason: file.path);
      }
    }
    final settings =
        File('lib/features/settings_tab.dart').readAsStringSync();
    expect(settings.contains('AppConfig.developerName'), isTrue);
    expect(settings.contains('AppConfig.websiteUrl'), isTrue);
    // English branch: email tile comes before the WhatsApp tile.
    final englishBranch = settings.indexOf('] else ...[');
    final emailAt = settings.indexOf("s['settingsEmail']", englishBranch);
    final whatsappAt =
        settings.indexOf("s['settingsWhatsappChat']", englishBranch);
    expect(emailAt, greaterThan(englishBranch));
    expect(whatsappAt, greaterThan(emailAt));
  });

  test('all five ad formats are wired with a native MediaView factory', () {
    final ads = Directory('lib/core/ads')
        .listSync()
        .whereType<File>()
        .map((f) => f.readAsStringSync())
        .join('\n');
    for (final token in [
      'BannerAd',
      'InterstitialAd',
      'AppOpenAd',
      'RewardedAd',
      'NativeAd',
      "factoryId: 'listTile'",
    ]) {
      expect(ads.contains(token), isTrue, reason: 'missing $token');
    }
    final kotlin = File(
      'android/app/src/main/kotlin/com/roidnet/smallbusinessdeductions/'
      'ListTileNativeAdFactory.kt',
    ).readAsStringSync();
    expect(kotlin.contains('MediaView'), isTrue);
    expect(kotlin.contains('mediaContent'), isTrue);
    final swift = File('ios/Runner/AppDelegate.swift').readAsStringSync();
    expect(swift.contains('MediaView'), isTrue);
    expect(swift.contains('mediaContent'), isTrue);
  });
}
