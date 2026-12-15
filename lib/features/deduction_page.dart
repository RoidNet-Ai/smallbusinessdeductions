import 'package:material_ui/material_ui.dart';

import '../content/deductions.dart';
import '../core/app_config.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets.dart';
import 'paywall_page.dart';

class DeductionPage extends StatefulWidget {
  const DeductionPage({
    super.key,
    required this.deduction,
    required this.store,
    required this.locked,
  });

  final Deduction deduction;
  final Store store;
  final bool locked;

  @override
  State<DeductionPage> createState() => _DeductionPageState();
}

class _DeductionPageState extends State<DeductionPage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    final deduction = widget.deduction;
    String groupName(String id) {
      for (final group in deductionGroups) {
        if (group.id == id) return group.name(isAr);
      }
      return id;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(groupName(deduction.groupId)),
        actions: [
          IconButton(
            onPressed: () async {
              await widget.store.toggleFavorite(deduction.id);
              if (mounted) setState(() {});
            },
            icon: Icon(
              widget.store.isFavorite(deduction.id)
                  ? Icons.bookmark
                  : Icons.bookmark_border,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Text(deduction.name(isAr), style: theme.textTheme.displaySmall),
          const SizedBox(height: 16),
          if (widget.locked)
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFE7DDCE)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const ProTag(),
                  const SizedBox(height: 10),
                  Text(s['lockedBody'], style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 14),
                  FilledButton(
                    onPressed: () => showPaywall(context, widget.store),
                    child: Text(s['unlock']),
                  ),
                ],
              ),
            )
          else ...[
            _Block(
              icon: Icons.info_outline,
              label: s['whatItMeans'],
              body: deduction.what(isAr),
            ),
            _Block(
              icon: Icons.gavel_outlined,
              label: s['whenToUse'],
              body: deduction.rule(isAr),
            ),
            _Block(
              icon: Icons.fact_check_outlined,
              label: s['sampleWording'],
              body: deduction.proof(isAr),
            ),
            const SizedBox(height: 8),
            NoteBox(s.disclaimerText),
          ],
        ],
      ),
    );
  }
}

class _Block extends StatelessWidget {
  const _Block({required this.icon, required this.label, required this.body});

  final IconData icon;
  final String label;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppConfig.accent),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: AppConfig.seed,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.6,
                    color: const Color(0xFF3C3730),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
