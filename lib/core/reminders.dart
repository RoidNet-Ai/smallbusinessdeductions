import 'package:clock/clock.dart';
import 'package:flutter/services.dart';

import 'quarterly.dart';
import 'strings.dart';

/// Optional local reminders for the quarterly due dates. No account, no
/// server: the phone itself shows the notification 7 days and 1 day
/// before each due date at 9 in the morning. The native side is a small
/// method channel (AlarmManager on Android, UNUserNotificationCenter on
/// iOS) so no extra plugin is needed.
class Reminders {
  Reminders._();

  static const MethodChannel _channel =
      MethodChannel('com.roidnet.smallbusinessdeductions/reminders');

  /// Ask for notification permission. True when reminders may be shown.
  static Future<bool> requestPermission() async {
    try {
      return await _channel.invokeMethod<bool>('requestPermission') ?? false;
    } catch (_) {
      return false;
    }
  }

  /// Schedule reminders for the next four due dates in the current
  /// language. Safe to call again; the old set is replaced.
  static Future<void> schedule() async {
    final now = clock.now();
    final items = <Map<String, Object>>[];
    var id = 4100;
    for (final due in upcomingDueDates(now)) {
      for (final daysBefore in [7, 1]) {
        final when = DateTime(
          due.due.year,
          due.due.month,
          due.due.day - daysBefore,
          9,
        );
        if (!when.isAfter(now)) continue;
        final dateText =
            '${due.due.year}-${due.due.month.toString().padLeft(2, '0')}-'
            '${due.due.day.toString().padLeft(2, '0')}';
        items.add({
          'id': id++,
          'when': when.millisecondsSinceEpoch,
          'title': s['reminderTitle'],
          'body': s['reminderBody']
              .replaceAll('{date}', dateText)
              .replaceAll('{days}', '$daysBefore'),
        });
      }
    }
    try {
      await _channel.invokeMethod('schedule', {'items': items});
    } catch (_) {
      // Reminders are a help, never a blocker: the dates stay on screen.
    }
  }

  static Future<void> cancelAll() async {
    try {
      await _channel.invokeMethod('cancelAll');
    } catch (_) {}
  }
}
