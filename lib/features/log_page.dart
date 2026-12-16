import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart' show FilteringTextInputFormatter;
import 'package:share_plus/share_plus.dart';

import '../content/library.dart';
import '../core/app_config.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import '../tax_engine.dart';
import '../widgets.dart';
import '../widgets/art.dart';

class LogPage extends StatefulWidget {
  const LogPage({super.key, required this.store});

  final Store store;

  @override
  State<LogPage> createState() => _LogPageState();
}

class _LogPageState extends State<LogPage> {
  String groupName(String id) {
    for (final group in allGroups) {
      if (group.id == id) return group.name(s.isAr);
    }
    return id;
  }

  Future<void> _add() async {
    final amount = TextEditingController();
    final note = TextEditingController();
    var groupId = allGroups.first.id;
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(s['addExpense']),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: amount,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],
                  decoration: InputDecoration(labelText: s['calcAmount']),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: groupId,
                  items: [
                    for (final group in allGroups)
                      DropdownMenuItem(
                        value: group.id,
                        child: Text(group.name(s.isAr)),
                      ),
                  ],
                  onChanged: (value) =>
                      setDialogState(() => groupId = value ?? groupId),
                  decoration: InputDecoration(labelText: s['calcFamily']),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: note,
                  decoration: InputDecoration(labelText: s['calcNote']),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(s['cancel']),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(s['save']),
            ),
          ],
        ),
      ),
    );
    if (saved != true) return;
    final value = double.tryParse(amount.text.replaceAll(',', '.').trim()) ?? 0;
    if (value <= 0) return;
    await widget.store.addExpense(
      Expense(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        groupId: groupId,
        cents: (value * 100).round(),
        note: note.text.trim(),
        date: DateTime.now(),
      ),
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final expenses = widget.store.expenses;
    final totals = widget.store.totalsByGroup;
    return Scaffold(
      appBar: AppBar(title: Text(s['homeLetters'])),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          SceneArt(Scene.log, height: 150, radius: 20),
          const SizedBox(height: 16),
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
                  s['loggedTotal'],
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  money(widget.store.totalLogged),
                  style: theme.textTheme.displaySmall?.copyWith(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${expenses.length} ${s['entries']}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white60,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _add,
                  icon: const Icon(Icons.add, size: 20),
                  label: Text(s['addExpense']),
                ),
              ),
              if (expenses.isNotEmpty) ...[
                const SizedBox(width: 10),
                IconButton.outlined(
                  onPressed: () => SharePlus.instance.share(
                    ShareParams(
                      text: expensesToCsv(
                        expenses,
                        allGroups,
                        s.isAr,
                      ),
                      subject: 'expenses.csv',
                    ),
                  ),
                  icon: const Icon(Icons.ios_share, size: 20),
                  tooltip: s['exportCsv'],
                ),
              ],
            ],
          ),
          if (totals.isNotEmpty) ...[
            SectionTitle(s['byFamily']),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final entry in totals.entries)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFE7DDCE)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          groupName(entry.key),
                          style: theme.textTheme.labelMedium,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          money(entry.value),
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: AppConfig.seed,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ],
          SectionTitle(s['entries']),
          if (expenses.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Text(
                s['logEmpty'],
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF6B6255),
                ),
              ),
            )
          else
            for (final expense in expenses)
              Dismissible(
                key: ValueKey(expense.id),
                onDismissed: (_) async {
                  await widget.store.removeExpense(expense.id);
                  if (mounted) setState(() {});
                },
                background: Container(
                  alignment: AlignmentDirectional.centerEnd,
                  padding: const EdgeInsets.only(right: 20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFB3261E),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Icon(Icons.delete_outline, color: Colors.white),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: ListTile(
                      title: Text(
                        expense.note.isEmpty
                            ? groupName(expense.groupId)
                            : expense.note,
                        style: theme.textTheme.titleSmall,
                      ),
                      subtitle: Text(
                        '${expense.date.year}-${expense.date.month.toString().padLeft(2, '0')}-${expense.date.day.toString().padLeft(2, '0')}  ·  ${groupName(expense.groupId)}',
                      ),
                      trailing: Text(
                        money(expense.amount),
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: AppConfig.seed,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          const SizedBox(height: 10),
          NoteBox(s.disclaimerText),
        ],
      ),
    );
  }
}
