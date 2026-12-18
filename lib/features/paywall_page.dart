import 'package:material_ui/material_ui.dart';
import 'package:purchases_flutter/purchases_flutter.dart' show Package;

import '../core/ads/ad_config.dart';
import '../core/app_config.dart';
import '../widgets.dart';
import '../core/billing.dart';
import '../core/iap_config.dart';
import '../content/library.dart';
import '../core/store.dart';
import '../widgets/art.dart';
import '../core/strings.dart';
import 'package:url_launcher/url_launcher.dart';

/// The offer. Closing the first paywall immediately shows the discount
/// offer with its real discount products (owner rule); closing that goes
/// home. If no discount products are available, closing goes home.
Future<void> showPaywall(
  BuildContext context,
  Store store, {
  bool once = false,
}) async {
  final navigator = Navigator.of(context);
  await navigator.push(
    MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) => PaywallPage(store: store, dismissible: true),
    ),
  );
  if (Billing.isPro.value || !context.mounted) return;
  // Owner rule: closing the first paywall always shows the discount
  // offer. Its real discount products/prices load from the store; when
  // the store is unreachable the page says so, like the first paywall,
  // instead of silently skipping the offer.
  await navigator.push(
    MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) => PaywallPage(store: store, dismissible: true, discount: true),
    ),
  );
}

class PaywallPage extends StatefulWidget {
  const PaywallPage({
    super.key,
    required this.store,
    this.dismissible = true,
    this.discount = false,
  });

  final Store store;
  final bool dismissible;

  /// True for the discount offer shown when the first paywall is closed.
  final bool discount;

  @override
  State<PaywallPage> createState() => _PaywallPageState();
}

class _PaywallPageState extends State<PaywallPage> {
  List<Package> _packages = const [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final packages = widget.discount
        ? await Billing.discountPackages()
        : await Billing.packages();
    if (!mounted) return;
    setState(() {
      _packages = packages;
      _loading = false;
    });
  }

  // The price is a store string with a currency sign in it, so it is
  // isolated: in Arabic the sign would otherwise jump to the wrong side
  // of the number.
  String _price(Package package) =>
      '\u2066${package.storeProduct.priceString}\u2069';

  Future<void> _buy(Package package) async {
    final ok = await Billing.purchase(widget.store, package);
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pop();
      return;
    }
    toast(context, s['paywallUnavailable']);
  }

  Future<void> _restore() async {
    final ok = await Billing.restore(widget.store);
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pop();
    } else {
      toast(context, s['paywallUnavailable']);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final reads = allGuides.length;
    final rows = [
      (Icons.description_outlined, s['homeTemplates'], '${allDeductions.length}'),
      (Icons.rule_folder_outlined, s['familiesTitle'], '${allGroups.length}'),
      (Icons.menu_book_outlined, s['guideTitle'], '$reads'),
      (Icons.calculate_outlined, s['homeTools'], '3'),
    ];
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          if (widget.dismissible)
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.close),
              tooltip: s['paywallClose'],
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
        children: [
          SceneArt(Scene.welcome, height: 128, radius: 20),
          const SizedBox(height: 16),
          Text(
            widget.discount ? s['discountTitle'] : s['paywallTitle'],
            style: theme.textTheme.displaySmall,
          ),
          if (widget.discount) ...[
            const SizedBox(height: 8),
            Text(
              s['discountBody'],
              style: theme.textTheme.bodyLarge
                  ?.copyWith(color: AppConfig.accent, fontWeight: FontWeight.w700),
            ),
          ],
          const SizedBox(height: 10),
          Text(
            s['paywallPro'].replaceAll('{n}', '${allDeductions.length}'),
            style: theme.textTheme.bodyLarge?.copyWith(
              color: const Color(0xFF4A443A),
            ),
          ),
          const SizedBox(height: 20),
          for (final (icon, label, count) in rows)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppConfig.seed.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, size: 20, color: AppConfig.seed),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(label, style: theme.textTheme.titleMedium),
                  ),
                  Text(
                    count,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppConfig.accent,
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 8),
          if (AdConfig.isConfigured)
            Text(
              s['adsOff'],
              style: theme.textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF6B6255),
              ),
            ),
          const SizedBox(height: 18),
          if (_loading)
            const Center(child: CircularProgressIndicator())
          else if (_packages.isEmpty)
            NoteBox(
              s['paywallUnavailable'],
              icon: Icons.info_outline,
            )
          else
            for (final package in _packages)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _PlanCard(
                  title: isLifetime(package)
                      ? s['paywallLifetime']
                      : s['paywallYearly'],
                  price: _price(package),
                  highlight: isLifetime(package),
                  onTap: () => _buy(package),
                ),
              ),
          const SizedBox(height: 6),
          TextButton(
            onPressed: _restore,
            child: Text(s['paywallRestore']),
          ),
          Text(
            s['paywallTerms'],
            style: theme.textTheme.bodySmall?.copyWith(
              color: const Color(0xFF7A7266),
              height: 1.5,
            ),
          ),
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              TextButton(
                onPressed: () => launchUrl(
                  Uri.parse(AppConfig.termsOfUseUrl),
                  mode: LaunchMode.externalApplication,
                ),
                child: Text(s['settingsTerms']),
              ),
              TextButton(
                onPressed: () => launchUrl(
                  Uri.parse(AppConfig.privacyPolicyUrl),
                  mode: LaunchMode.externalApplication,
                ),
                child: Text(s['settingsPrivacy']),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            s['disclaimer'],
            style: theme.textTheme.bodySmall?.copyWith(
              color: const Color(0xFF7A7266),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

/// True for the lifetime unlock, whatever the store calls it: Google Play
/// uses the bare id and the App Store puts the bundle prefix in front.
bool isLifetime(Package package) {
  final id = package.storeProduct.identifier;
  return id == IapConfig.lifetime ||
      id.endsWith('.${IapConfig.lifetime}') ||
      id == IapConfig.lifetimeDiscount ||
      id.endsWith('.${IapConfig.lifetimeDiscount}');
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.title,
    required this.price,
    required this.highlight,
    required this.onTap,
  });

  final String title;
  final String price;
  final bool highlight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
        decoration: BoxDecoration(
          color: highlight ? AppConfig.seed : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: highlight ? AppConfig.seed : const Color(0xFFE0D6C6),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // A Wrap, not a Row: the "best value" badge moves to its
                  // own line instead of pushing the card wider than the
                  // screen when the plan name and the price are long.
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: highlight ? Colors.white : AppConfig.seed,
                        ),
                      ),
                      if (highlight)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppConfig.accent,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            s['paywallBest'],
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            // A wide currency ("SAR 1,234.00", "CHF 1’299.00") must shrink to
            // the space left, never push the card wider than the screen.
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: Text(
                  price,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: highlight ? Colors.white : AppConfig.seed,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
