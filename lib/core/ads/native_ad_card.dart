import 'package:material_ui/material_ui.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../billing.dart';
import 'ad_config.dart';
import 'ads_init.dart';

/// A native ad inside the deductions list, rendered by the app's own
/// platform factory (id "listTile", real MediaView, visible "Ad" badge).
/// Collapses to nothing while loading, on no-fill, or for Pro users.
class NativeAdCard extends StatefulWidget {
  const NativeAdCard({super.key});

  @override
  State<NativeAdCard> createState() => _NativeAdCardState();
}

class _NativeAdCardState extends State<NativeAdCard> {
  NativeAd? _ad;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    AdsInit.adsReady.addListener(_load);
    Billing.isPro.addListener(_load);
    _load();
  }

  @override
  void dispose() {
    AdsInit.adsReady.removeListener(_load);
    Billing.isPro.removeListener(_load);
    _ad?.dispose();
    super.dispose();
  }

  void _load() {
    if (!mounted || _ad != null) return;
    if (!AdsInit.adsReady.value ||
        Billing.isPro.value ||
        !AdConfig.isUsable(AdConfig.nativeUnitId)) {
      return;
    }
    final ad = NativeAd(
      adUnitId: AdConfig.nativeUnitId,
      factoryId: 'listTile',
      request: const AdRequest(nonPersonalizedAds: true),
      listener: NativeAdListener(
        onAdLoaded: (_) {
          debugPrint('Ads: native loaded');
          if (mounted) setState(() => _loaded = true);
        },
        onAdFailedToLoad: (ad, e) {
          debugPrint('Ads: native failed ${e.code}');
          ad.dispose();
          if (mounted) {
            setState(() {
              _ad = null;
              _loaded = false;
            });
          }
        },
      ),
    );
    _ad = ad;
    ad.load();
  }

  @override
  Widget build(BuildContext context) {
    final ad = _ad;
    if (ad == null || !_loaded || Billing.isPro.value) {
      return const SizedBox.shrink();
    }
    return Container(
      height: 320,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      clipBehavior: Clip.antiAlias,
      child: AdWidget(ad: ad),
    );
  }
}
