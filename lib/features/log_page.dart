import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart' show FilteringTextInputFormatter;
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';

import '../content/library.dart';
import '../core/app_config.dart';
import '../core/pdf_export.dart';
import '../core/receipts.dart';
import '../core/review_prompt.dart';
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
      receiptFile: existing?.receiptFile,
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
    await ReceiptStore.deleteFor(expense.id);
    await widget.store.removeExpense(expense.id);
    if (mounted) setState(() {});
  }


  /// Pick a receipt photo (camera or gallery) and keep a copy on this
  /// phone only. Replacing removes the old photo first.
  Future<void> _pickReceipt(Expense expense) async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(s['receiptCamera']),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(s['receiptGallery']),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: Text(s['receiptOnPhone']),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;
    final picked = await ImagePicker().pickImage(
      source: source,
      maxWidth: 2000,
      imageQuality: 85,
    );
    if (picked == null) return;
    final name = await ReceiptStore.save(expense.id, picked.path);
    await widget.store.updateExpense(expense.copyWith(receiptFile: name));
    if (mounted) setState(() {});
  }

  Future<void> _viewReceipt(Expense expense) async {
    final file = await ReceiptStore.fileFor(expense.receiptFile);
    if (file == null || !mounted) return;
    await showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: InteractiveViewer(
                child: Image.file(file, fit: BoxFit.contain),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(s['close']),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _deleteReceipt(Expense expense) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(s['receiptDeleteTitle']),
        content: Text(s['receiptDeleteBody']),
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
    await ReceiptStore.deleteFor(expense.id);
    await widget.store.updateExpense(expense.copyWith(clearReceipt: true));
    if (mounted) setState(() {});
  }

  Widget _receiptRow(Expense expense) {
    if (expense.receiptFile == null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          TextButton.icon(
            onPressed: () => _pickReceipt(expense),
            icon: const Icon(Icons.receipt_long_outlined, size: 18),
            label: Text(s['receiptAdd']),
          ),
        ],
      );
    }
    return _ReceiptFileFutureBuilder(
      receiptFile: expense.receiptFile,
      builder: (context, snapshot) {
        final file = snapshot.data;
        return Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (file != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(
                  file,
                  width: 44,
                  height: 44,
                  fit: BoxFit.cover,
                ),
              ),
            TextButton(
              onPressed: () => _viewReceipt(expense),
              child: Text(s['receiptView']),
            ),
            TextButton(
              onPressed: () => _pickReceipt(expense),
              child: Text(s['receiptReplace']),
            ),
            TextButton(
              onPressed: () => _deleteReceipt(expense),
              child: Text(
                s['receiptDelete'],
                style: const TextStyle(color: Color(0xFFB3261E)),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final expenses = widget.store.expenses;
    final totals = widget.store.totalsByGroup;
    return Scaffold(
      appBar: AppBar(title: Text(s['homeLetters'])),
      body: PageBody(child: ListView(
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
                // Both buttons are flex children on purpose. The theme gives
                // every button a full-width minimum (Size.fromHeight(54)), and
                // a Row hands a non-flex child unbounded width, so an
                // OutlinedButton left bare here asks for infinite width and the
                // screen fails to lay out as soon as the log has one entry.
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final result = await SharePlus.instance.share(
                        ShareParams(
                          text: expensesToCsv(
                            expenses,
                            allGroups,
                            s.isAr,
                          ),
                          subject: 'expenses.csv',
                        ),
                      );
                      // Value moment: the export for the accountant is done.
                      if (result.status == ShareResultStatus.success) {
                        await maybeAskReviewAfterValueMoment();
                      }
                    },
                    icon: const Icon(Icons.ios_share, size: 20),
                    label: Text(s['exportCsv']),
                  ),
                ),
              ],
            ],
          ),
          if (expenses.isNotEmpty) ...[
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () async {
                final result = await SharePlus.instance.share(
                  ShareParams(
                  files: [
                    XFile.fromData(
                      expensesToPdf(expenses, allGroups),
                      name: 'expenses.pdf',
                      mimeType: 'application/pdf',
                    ),
                  ],
                    subject: 'expenses.pdf',
                  ),
                );
                // Value moment: the export for the accountant is done.
                if (result.status == ShareResultStatus.success) {
                  await maybeAskReviewAfterValueMoment();
                }
              },
              icon: const Icon(Icons.picture_as_pdf_outlined, size: 20),
              label: Text(s['exportPdf']),
            ),
          ],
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
                        _receiptRow(expense),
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
      )),
    );
  }
}

class _ReceiptFileFutureBuilder extends StatefulWidget {
  const _ReceiptFileFutureBuilder({
    required this.receiptFile,
    required this.builder,
  });

  final String? receiptFile;
  final Widget Function(BuildContext, AsyncSnapshot<File?>) builder;

  @override
  State<_ReceiptFileFutureBuilder> createState() =>
      _ReceiptFileFutureBuilderState();
}

class _ReceiptFileFutureBuilderState
    extends State<_ReceiptFileFutureBuilder> {
  late Future<File?> _fileFuture;

  @override
  void initState() {
    super.initState();
    _fileFuture = ReceiptStore.fileFor(widget.receiptFile);
  }

  @override
  void didUpdateWidget(covariant _ReceiptFileFutureBuilder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.receiptFile != widget.receiptFile) {
      _fileFuture = ReceiptStore.fileFor(widget.receiptFile);
    }
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<File?>(
        future: _fileFuture,
        builder: widget.builder,
      );
}
