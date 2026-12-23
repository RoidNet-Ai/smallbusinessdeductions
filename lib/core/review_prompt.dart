import 'dart:io' show Platform;

import 'package:clock/clock.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_config.dart';

/// Store rating, final owner rule (Muhammad, 2026-12-18): ask only after
/// a real value moment (here: a finished PDF/CSV export for the
/// accountant), never at first open, never at launch, never during a
/// task. No incentives, no satisfaction pre-screening. Official
/// Google/Apple UI first with a 3-second timeout; if it does not
/// respond, skip silently and carry on. At most once per 90 days and at
/// most 3 times ever. It must never block the app; the settings rate
/// button opens the store page on every tap.
bool reviewPromptEligible({
  required int shownCount,
  required int lastShownMs,
  required int nowMs,
}) {
  if (shownCount >= 3) return false;
  const ninetyDaysMs = 90 * 24 * 60 * 60 * 1000;
  if (lastShownMs > 0 && nowMs - lastShownMs < ninetyDaysMs) return false;
  return true;
}

/// Call only after a completed value moment, never from launch or
/// onboarding. Best-effort and silent on every failure.
Future<void> maybeAskReviewAfterValueMoment() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final nowMs = clock.now().millisecondsSinceEpoch;
    final eligible = reviewPromptEligible(
      shownCount: prefs.getInt('review_prompt_count') ?? 0,
      lastShownMs: prefs.getInt('review_prompt_last_ms') ?? 0,
      nowMs: nowMs,
    );
    if (!eligible) return;
    await prefs.setInt(
      'review_prompt_count',
      (prefs.getInt('review_prompt_count') ?? 0) + 1,
    );
    await prefs.setInt('review_prompt_last_ms', nowMs);
    final review = InAppReview.instance;
    final available = await review.isAvailable().timeout(
      const Duration(seconds: 3),
      onTimeout: () => false,
    );
    if (!available) return;
    await review.requestReview().timeout(
      const Duration(seconds: 3),
      onTimeout: () {},
    );
  } catch (_) {
    // Rating request is best-effort only; never block the app.
  }
}

/// Settings rate button: every tap opens the store page (official
/// listing), with a plain store URL fallback so a tap always responds.
Future<void> openStoreListingForRating() async {
  try {
    await InAppReview.instance
        .openStoreListing(appStoreId: AppConfig.appStoreId)
        .timeout(const Duration(seconds: 3), onTimeout: () {});
    return;
  } catch (_) {
    // Fall through to the store URL below.
  }
  final url = Platform.isIOS ? AppConfig.appStoreUrl : AppConfig.playStoreUrl;
  await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
}
