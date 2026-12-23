import 'package:clock/clock.dart';
import 'package:material_ui/material_ui.dart';

import '../core/app_config.dart';
import '../core/quarterly.dart';
import '../core/reminders.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../widgets.dart';

/// The 4 IRS estimated-payment dates, the next one first, with an
/// optional reminder on this phone. The app never sends a payment.
class QuarterlyPage extends StatefulWidget {
  const QuarterlyPage({super.key, required this.store});

  final Store store;

  @override
  State<QuarterlyPage> createState() => _QuarterlyPageState();
}

class _QuarterlyPageState extends State<QuarterlyPage> {
  String _dateText(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  Future<void> _toggleReminders(bool value) async {
    if (value) {
      final granted = await Reminders.requestPermission();
      if (!granted) {
        if (mounted) toast(context, s['reminderDenied']);
        return;
      }
      await widget.store.setRemindersOn(true);
      await Reminders.schedule();
    } else {
      await widget.store.setRemindersOn(false);
      await Reminders.cancelAll();
    }
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final upcoming = upcomingDueDates(clock.now());
    final next = upcoming.first;
    return Scaffold(
      appBar: AppBar(title: Text(s['toolQuarterlyDates'])),
      body: PageBody(child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Text(
            s['quarterlyLead'],
            style: theme.textTheme.bodyLarge?.copyWith(height: 1.45),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppConfig.seed,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s['quarterlyNext'],
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: Colors.white70),
                ),
                const SizedBox(height: 4),
                Text(
                  _dateText(next.due),
                  style: theme.textTheme.displaySmall
                      ?.copyWith(color: Colors.white),
                ),
                if (next.moved) ...[
                  const SizedBox(height: 6),
                  Text(
                    s['quarterlyMoved']
                        .replaceAll('{date}', _dateText(next.nominal)),
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: Colors.white70, height: 1.4),
                  ),
                ],
              ],
            ),
          ),
          if (!widget.store.quarterlyExplained) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppConfig.mint,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s['quarterlyExplainTitle'],
                    style: theme.textTheme.titleMedium
                        ?.copyWith(color: AppConfig.seed),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    s['quarterlyExplainBody'],
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                  ),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: () async {
                      await widget.store.setQuarterlyExplained();
                      if (mounted) setState(() {});
                    },
                    child: Text(s['gotIt']),
                  ),
                ],
              ),
            ),
          ],
          SectionTitle(s['toolQuarterlyDates']),
          for (final due in upcoming)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: const Icon(Icons.event_outlined),
                  title: Text(
                    _dateText(due.due),
                    style: theme.textTheme.titleMedium,
                  ),
                  subtitle: due.moved
                      ? Text(
                          s['quarterlyMoved']
                              .replaceAll('{date}', _dateText(due.nominal)),
                        )
                      : null,
                ),
              ),
            ),
          const SizedBox(height: 6),
          Card(
            child: SwitchListTile(
              title: Text(s['reminderSwitch']),
              subtitle: Text(s['reminderSwitchSub']),
              value: widget.store.remindersOn,
              onChanged: _toggleReminders,
            ),
          ),
          const SizedBox(height: 16),
          NoteBox(s.disclaimerText),
        ],
      )),
    );
  }
}
