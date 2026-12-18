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

  Future<void> _add() => _edit(null);

  /// Add a new expense, or edit an existing one keeping its values, id
  /// and date. Clear text actions only (owner rule).
  Future<void> _edit(Expense? existing) async {
    final amount = TextEditingController(
      text: existing == null ? '' : existing.amount.toStringAsFixed(2),
    );
    final note = TextEditingController(text: existing?.note ?? '');
    var groupId = existing?.groupId ?? allGroups.first.id;
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(existing == null ? s['addExpense'] : s['editExpense']),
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
    final expense = Expense(
      id: existing?.id ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      groupId: groupId,
      cents: (value * 100).round(),
      note: note.text.trim(),
      date: existing?.date ?? DateTime.now(),
    );
    if (existing == null) {
      await widget.store.addExpense(expense);
    } else {
      await widget.store.updateExpense(expense);
    }
    if (mounted) setState(() {});
  }

  Future<void> _delete(Expense expense) async {
    final name = expense.note.isEmpty
        ? groupName(expense.groupId)
        : expense.note;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(s['deleteExpenseTitle']),
        content: Text(
          s['deleteExpenseBody']
              .replaceAll('{name}', name)
              .replaceAll('{amount}', money(expense.amount)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(s['cancel']),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(s['delete']),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await widget.store.removeExpense(expense.id);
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
          if (!widget.store.logExplained) ...[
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
                    s['logExplainTitle'],
                    style: theme.textTheme.titleMedium
                        ?.copyWith(color: AppConfig.seed),
                  ),
                  const SizedBox(height: 6),
                  Text(s['logExplainBody'], style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: () async {
                      await widget.store.setLogExplained();
                      if (mounted) setState(() {});
                    },
                    child: Text(s['gotIt']),
                  ),
                ],
              ),
            ),
          ],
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
                OutlinedButton.icon(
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
                  label: Text(s['exportCsv']),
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
              Padding(
                key: ValueKey(expense.id),
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                expense.note.isEmpty
                                    ? groupName(expense.groupId)
                                    : expense.note,
                                style: theme.textTheme.titleSmall,
                              ),
                            ),
                            Text(
                              money(expense.amount),
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: AppConfig.seed,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${expense.date.year}-${expense.date.month.toString().padLeft(2, '0')}-${expense.date.day.toString().padLeft(2, '0')}  ·  ${groupName(expense.groupId)}',
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: AppConfig.muted),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () => _edit(expense),
                              child: Text(s['edit']),
                            ),
                            TextButton(
                              onPressed: () => _delete(expense),
                              child: Text(
                                s['delete'],
                                style: const TextStyle(
                                  color: Color(0xFFB3261E),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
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
