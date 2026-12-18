import 'package:material_ui/material_ui.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/app_config.dart';
import '../core/billing.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../widgets.dart';
import '../widgets/art.dart';
import 'paywall_page.dart';

class SettingsTab extends StatefulWidget {
  const SettingsTab({super.key, required this.store});

  final Store store;

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
  String _version = '';

  @override
  void initState() {
    super.initState();
    PackageInfo.fromPlatform().then((info) {
      if (!mounted) return;
      setState(() => _version = '${info.version} (${info.buildNumber})');
    });
  }

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (!mounted) return;
      toast(context, url);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          children: [
            SceneArt(Scene.settings, height: 120, radius: 18),
            const SizedBox(height: 14),
            Text(
              s['settings'],
              style: theme.textTheme.headlineSmall?.copyWith(
                color: AppConfig.seed,
              ),
            ),
            const SizedBox(height: 2),
            // The app names itself here, where the developer name used to sit
            // on the other apps. The store name, not the studio wordmark.
            Text(
              _version.isEmpty
                  ? s.appName
                  : '${s.appName} · \u2068$_version\u2069',
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppConfig.muted,
              ),
            ),
            SectionTitle(s['settingsGeneral']),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.language),
                    title: Text(s['language']),
                    subtitle: Text(
                      s.isAr ? s['arabic'] : s['english'],
                      style: theme.textTheme.bodySmall,
                    ),
                    trailing: Switch(
                      value: s.isAr,
                      onChanged: (value) async {
                        final code = value ? 'ar' : 'en';
                        appLocale.value = code;
                        await widget.store.setLocale(code);
                      },
                    ),
                  ),
                  const Divider(height: 1),
                  ValueListenableBuilder<bool>(
                    valueListenable: Billing.isPro,
                    builder: (context, pro, _) => ListTile(
                      leading: const Icon(Icons.workspace_premium_outlined),
                      title: Text(pro ? s['pro'] : s['settingsRemoveAds']),
                      trailing: const Icon(Icons.chevron_right, size: 20),
                      onTap: () => showPaywall(context, widget.store),
                    ),
                  ),
                ],
              ),
            ),
            SectionTitle(s['settingsAbout']),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.star_outline),
                    title: Text(s['settingsRate']),
                    onTap: () async {
                      final review = InAppReview.instance;
                      if (await review.isAvailable()) {
                        await review.requestReview();
                      } else {
                        await _open(AppConfig.playStoreUrl);
                      }
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.share_outlined),
                    title: Text(s['settingsShare']),
                    onTap: () => SharePlus.instance.share(
                      ShareParams(
                        text: '${s.appName}: ${s.tagline} ${AppConfig.playStoreUrl}',
                      ),
                    ),
                  ),
                  const Divider(height: 1),
                  // Contact by market (owner rule 2026-12-18): Arabic UI
                  // leads with WhatsApp; English/US UI leads with the
                  // support email, WhatsApp secondary in settings only.
                  if (s.isAr) ...[
                    ListTile(
                      leading: const Icon(Icons.chat_bubble_outline),
                      title: Text(s['settingsWhatsappChat']),
                      onTap: () => _open(AppConfig.getWhatsappUrl(s.locale)),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.mail_outline),
                      title: Text(s['settingsEmail']),
                      onTap: () =>
                          _open('mailto:${AppConfig.supportEmail}'),
                    ),
                  ] else ...[
                    ListTile(
                      leading: const Icon(Icons.mail_outline),
                      title: Text(s['settingsEmail']),
                      subtitle: Text(AppConfig.supportEmail),
                      onTap: () =>
                          _open('mailto:${AppConfig.supportEmail}'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.chat_bubble_outline),
                      title: Text(s['settingsWhatsappChat']),
                      onTap: () => _open(AppConfig.getWhatsappUrl(s.locale)),
                    ),
                  ],
                  const Divider(height: 1),
                  // The developer name and website live here in About only,
                  // never on home, onboarding, paywall or store images.
                  ListTile(
                    leading: const Icon(Icons.language_outlined),
                    title: Text(
                        '${s['settingsDeveloper']} ${AppConfig.developerName}'),
                    subtitle: Text(s['settingsWebsite']),
                    onTap: () => _open(AppConfig.websiteUrl),
                  ),
                ],
              ),
            ),
            SectionTitle(s['legalNote']),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.privacy_tip_outlined),
                    title: Text(s['settingsPrivacy']),
                    onTap: () => _open(AppConfig.privacyPolicyUrl),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.description_outlined),
                    title: Text(s['settingsTerms']),
                    onTap: () => _open(AppConfig.termsOfUseUrl),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.info_outline),
                    title: Text(s['settingsVersion']),
                    subtitle: Text(_version),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            NoteBox(s.disclaimerText),
          ],
        ),
      ),
    );
  }
}
