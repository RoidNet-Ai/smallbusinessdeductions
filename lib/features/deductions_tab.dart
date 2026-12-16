import 'package:material_ui/material_ui.dart';

import '../content/deductions.dart';
import '../content/family_examples_2.dart';
import '../content/guides.dart';
import '../models.dart';
import '../core/app_config.dart';
import '../core/billing.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../widgets.dart';
import 'deduction_page.dart';
import 'guide_page.dart';

class DeductionsTab extends StatefulWidget {
  const DeductionsTab({super.key, required this.store, this.initialGroup});

  final Store store;
  final String? initialGroup;

  @override
  State<DeductionsTab> createState() => _DeductionsTabState();
}

class _DeductionsTabState extends State<DeductionsTab> {
  String _query = '';
  late String _group = widget.initialGroup ?? 'all';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    final q = _query.trim().toLowerCase();
    final visible = deductions.where((d) {
      if (_group != 'all' && d.groupId != _group) return false;
      if (q.isEmpty) return true;
      return d.name(isAr).toLowerCase().contains(q) ||
          d.what(isAr).toLowerCase().contains(q);
    }).toList();
    final groups = [
      ('all', s['all']),
      for (final g in deductionGroups) (g.id, g.name(isAr)),
    ];
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ValueListenableBuilder<bool>(
          valueListenable: Billing.isPro,
          builder: (context, pro, _) {
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.appName,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: AppConfig.seed,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          s.tagline,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: const Color(0xFF6B6255),
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextField(
                          onChanged: (value) => setState(() => _query = value),
                          decoration: InputDecoration(
                            hintText: s['searchHint'],
                            prefixIcon: const Icon(Icons.search, size: 20),
                          ),
                        ),
                        const SizedBox(height: 12),
                        _GuidesStrip(),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: GroupFilter(
                    groups: groups,
                    selected: _group,
                    onSelected: (id) => setState(() => _group = id),
                  ),
                ),
                if (_group != 'all')
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                      child: _FamilyExample(
                        group: deductionGroups.firstWhere((g) => g.id == _group),
                        isAr: isAr,
                      ),
                    ),
                  ),
                if (visible.isEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Text(s['noResults'], textAlign: TextAlign.center),
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 6, 16, 26),
                    sliver: SliverList.separated(
                      itemCount: visible.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, i) {
                        final deduction = visible[i];
                        final locked = !pro &&
                            !Billing.freeGroups.contains(deduction.groupId);
                        return ContentTile(
                          title: deduction.name(isAr),
                          subtitle: deduction.what(isAr),
                          locked: locked,
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => DeductionPage(
                                deduction: deduction,
                                store: widget.store,
                                locked: locked,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                    child: NoteBox(s.disclaimerText),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// The guides sit above the list: short reads that make the rest usable.
class _GuidesStrip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    return SizedBox(
      height: 96,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: guides.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final guide = guides[i];
          return InkWell(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => GuidePage(guide: guide)),
            ),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              width: 210,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppConfig.seed,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s['homeChecklist'],
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: AppConfig.accent,
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Expanded(
                    child: Text(
                      guide.title(isAr),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}


/// One worked example for the family that is currently filtered.
class _FamilyExample extends StatelessWidget {
  const _FamilyExample({required this.group, required this.isAr});

  final Group group;
  final bool isAr;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF2B1B3D),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            s['workedExample'],
            style: theme.textTheme.labelSmall?.copyWith(
              color: AppConfig.accent,
              letterSpacing: 1.2,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            group.example(isAr),
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.white,
              height: 1.55,
            ),
          ),
          if ((familyExample2[group.id] ?? const []).length == 2) ...[
            const SizedBox(height: 12),
            Text(
              s['workedExample2'],
              style: theme.textTheme.labelSmall?.copyWith(
                color: AppConfig.accent,
                letterSpacing: 1.2,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              familyExample2[group.id]![isAr ? 1 : 0],
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.white,
                height: 1.55,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
