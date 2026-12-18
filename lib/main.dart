import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'core/ads/ads_init.dart';
import 'core/ads/fullscreen_ads.dart';
import 'core/app_config.dart';
import 'core/billing.dart';
import 'core/reminders.dart';
import 'core/store.dart';
import 'core/strings.dart';
import 'core/theme.dart';
import 'features/onboarding_page.dart';
import 'features/paywall_page.dart';
import 'features/shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = await Store.open();
  appLocale.value = store.locale;
  unawaited(AdsInit.start());
  unawaited(FullscreenAds.preloadAll());
  unawaited(Billing.start(store));
  if (store.remindersOn) unawaited(Reminders.schedule());
  runApp(DeductionsApp(store: store, firstRunFlow: true));
}

class DeductionsApp extends StatelessWidget {
  const DeductionsApp({
    super.key,
    required this.store,
    this.firstRunFlow = false,
    this.home,
  });

  final Store store;
  final bool firstRunFlow;
  final Widget? home;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: appLocale,
      builder: (context, locale, _) {
        final isAr = locale == 'ar';
        return MaterialApp(
          title: AppConfig.appNameEn,
          debugShowCheckedModeBanner: false,
          theme: buildTheme(locale),
          locale: Locale(locale),
          supportedLocales: const [Locale('en'), Locale('ar')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          builder: (context, child) => Directionality(
            textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
            child: child ?? const SizedBox.shrink(),
          ),
          home: home ?? _Entry(store: store, firstRunFlow: firstRunFlow),
        );
      },
    );
  }
}

class _Entry extends StatefulWidget {
  const _Entry({required this.store, required this.firstRunFlow});

  final Store store;
  final bool firstRunFlow;

  @override
  State<_Entry> createState() => _EntryState();
}

class _EntryState extends State<_Entry> {
  bool _onboardingDone = false;
  bool _paywallOffered = false;

  bool get _showOnboarding =>
      widget.firstRunFlow && !widget.store.onboardingSeen && !_onboardingDone;

  Future<void> _finishOnboarding() async {
    await widget.store.setOnboardingSeen();
    if (!mounted) return;
    setState(() => _onboardingDone = true);
    if (!widget.store.paywallShown &&
        !Billing.isPro.value &&
        !_paywallOffered) {
      _paywallOffered = true;
      await widget.store.setPaywallShown();
      if (!mounted) return;
      await showPaywall(context, widget.store);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_showOnboarding) {
      return OnboardingPage(onDone: _finishOnboarding);
    }
    return Shell(store: widget.store);
  }
}
