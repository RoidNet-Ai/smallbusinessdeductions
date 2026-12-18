import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:smallbusinessdeductions/core/review_prompt.dart';

/// Guard for the final rating rule (Muhammad, 2026-12-18): value moment
/// only, once per 90 days, cap 3 ever, official UI with a 3-second
/// timeout and silent skip, settings button opens the store page.
void main() {
  const dayMs = 24 * 60 * 60 * 1000;
  const now = 200 * dayMs;

  test('eligible first time, then not again inside 90 days', () {
    expect(
      reviewPromptEligible(shownCount: 0, lastShownMs: 0, nowMs: now),
      isTrue,
    );
    expect(
      reviewPromptEligible(
        shownCount: 1,
        lastShownMs: now - 89 * dayMs,
        nowMs: now,
      ),
      isFalse,
    );
    expect(
      reviewPromptEligible(
        shownCount: 1,
        lastShownMs: now - 90 * dayMs,
        nowMs: now,
      ),
      isTrue,
    );
  });

  test('cap of 3 ever', () {
    expect(
      reviewPromptEligible(shownCount: 3, lastShownMs: 0, nowMs: now),
      isFalse,
    );
  });

  test('no rating request outside review_prompt, none at launch', () {
    final lib = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'));
    for (final file in lib) {
      final text = file.readAsStringSync();
      if (!file.path.endsWith('review_prompt.dart')) {
        expect(text.contains('requestReview'), isFalse, reason: file.path);
        expect(text.contains('InAppReview'), isFalse, reason: file.path);
      }
      // The old second-launch template trigger must never come back.
      expect(text.contains('opens == 2'), isFalse, reason: file.path);
      expect(text.contains('launchCount'), isFalse, reason: file.path);
    }
    final prompt = File('lib/core/review_prompt.dart').readAsStringSync();
    expect(prompt.contains('Duration(seconds: 3)'), isTrue);
    expect(prompt.contains('openStoreListing'), isTrue);
    // The value-moment hook is the finished export, not a screen open.
    final log = File('lib/features/log_page.dart').readAsStringSync();
    expect(log.contains('maybeAskReviewAfterValueMoment'), isTrue);
    final settings =
        File('lib/features/settings_tab.dart').readAsStringSync();
    expect(settings.contains('openStoreListingForRating'), isTrue);
  });
}
