import 'package:material_ui/material_ui.dart';

import '../content/business_types.dart';
import '../content/library.dart';
import '../core/app_config.dart';
import '../core/billing.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets.dart';
import 'deduction_flow.dart';

/// "What does a business like mine usually claim?" The items are the
/// library's own deductions, picked per business type. Marking one
/// "I have this" is saved on the phone and never unlocks locked content:
/// tapping a locked item goes through the same gate as everywhere else.
class ChecklistPage extends StatefulWidget {
  const ChecklistPage({super.key, required this.store});

  final Store store;

  @override
  State<ChecklistPage> createState() => _ChecklistPageState();
}

class _ChecklistPageState extends State<ChecklistPage> {
  BusinessType get _type => businessTypes.firstWhere(
        (type) => type.id == widget.store.businessType,
        orElse: () => businessTypes.first,
      );

  List<Deduction> get _items {
    final byId = {for (final d in allDeductions) d.id: d};
    return [
      for (final id in _type.deductionIds)
        if (byId[id] != null) byId[id]!,
    ];
  }

  Future<void> _mark(Deduction deduction, String mark) async {
    final current = widget.store.checklistMarks(_type.id)[deduction.id];
    await widget.store.setChecklistMark(
      _type.id,
      deduction.id,
      current == mark ? null : mark,
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final items = _items;
    final marks = widget.store.checklistMarks(_type.id);
    final answered = items.where((d) => marks.containsKey(d.id)).length;
    return Scaffold(
      appBar: AppBar(title: Text(s['toolChecklist'])),
      body: PageBody(child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Text(
            s['checklistLead'],
            style: theme.textTheme.bodyLarge?.copyWith(height: 1.45),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final type in businessTypes)
                ChoiceChip(
                  label: Text(type.name(s.isAr)),
                  selected: type.id == _type.id,
                  onSelected: (_) async {
                    await widget.store.setBusinessType(type.id);
                    if (mounted) setState(() {});
                  },
                ),
            ],
          ),
          if (!widget.store.checklistExplained) ...[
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
                    s['checklistExplainTitle'],
                    style: theme.textTheme.titleMedium
                        ?.copyWith(color: AppConfig.seed),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    s['checklistExplainBody'],
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                  ),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: () async {
                      await widget.store.setChecklistExplained();
                      if (mounted) setState(() {});
                    },
                    child: Text(s['gotIt']),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          Text(
            s['checkProgress']
                .replaceAll('{done}', '$answered')
                .replaceAll('{total}', '${items.length}'),
            style: theme.textTheme.titleMedium?.copyWith(
              color: AppConfig.seed,
            ),
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: items.isEmpty ? 0 : answered / items.length,
            minHeight: 8,
            borderRadius: BorderRadius.circular(8),
          ),
          const SizedBox(height: 14),
          for (final deduction in items)
            Padding(
              key: ValueKey('${_type.id}-${deduction.id}'),
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => DeductionFlow(
                              deduction: deduction,
                              store: widget.store,
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    deduction.name(s.isAr),
                                    style: theme.textTheme.titleSmall,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    groupById(deduction.groupId).name(s.isAr),
                                    style: theme.textTheme.bodySmall
                                        ?.copyWith(color: AppConfig.muted),
                                  ),
                                ],
                              ),
                            ),
                            if (!Billing.isOpen(
                                deduction.id, freeDeductionIds))
                              const ProTag(),
                            const Icon(Icons.chevron_right, size: 20),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () => _mark(deduction, 'have'),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (marks[deduction.id] == 'have')
                                  const Icon(Icons.check, size: 18),
                                Text(
                                  s['checkHave'],
                                  style: TextStyle(
                                    fontWeight:
                                        marks[deduction.id] == 'have'
                                            ? FontWeight.w800
                                            : null,
                                    color: AppConfig.pineMid,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () => _mark(deduction, 'dont'),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (marks[deduction.id] == 'dont')
                                  const Icon(Icons.check, size: 18),
                                Text(
                                  s['checkDont'],
                                  style: TextStyle(
                                    fontWeight:
                                        marks[deduction.id] == 'dont'
                                            ? FontWeight.w800
                                            : null,
                                    color: AppConfig.muted,
                                  ),
                                ),
                              ],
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
