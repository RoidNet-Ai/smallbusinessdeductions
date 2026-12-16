import 'package:material_ui/material_ui.dart';

import '../content/family_steps.dart';
import '../content/family_examples_2.dart';
import '../content/guides.dart';
import '../content/guides_more.dart';
import '../content/library.dart';
import '../core/app_config.dart';
import '../core/billing.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets.dart';
import '../widgets/art.dart';
import 'deduction_flow.dart';
import 'guide_page.dart';

/// The home screen: one picture, one sentence, then the families as pictures
/// before a single line of the library is listed.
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
    final isAr = s.isAr;
    final q = _query.trim().toLowerCase();
    final library = allDeductions;
    final visible = library.where((d) {
      if (_group != 'all' && d.groupId != _group) return false;
      if (q.isEmpty) return true;
      return d.name(isAr).toLowerCase().contains(q) ||
          d.what(isAr).toLowerCase().contains(q);
    }).toList();
    final groups = [
      ('all', s['all']),
      for (final g in allGroups) (g.id, g.name(isAr)),
    ];
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ValueListenableBuilder<bool>(
          valueListenable: Billing.isPro,
          builder: (context, pro, _) {
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: _Hero(count: library.length)),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                    child: TextField(
                      onChanged: (value) => setState(() => _query = value),
                      decoration: InputDecoration(
                        hintText: s['searchHintN']
                            .replaceAll('{n}', '${library.length}'),
                        prefixIcon: const Icon(Icons.search, size: 20),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SectionTitle(
                    s['familiesTitle'],
                    trailing: s['familiesN']
                        .replaceAll('{n}', '${allGroups.length}'),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 176,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: allGroups.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (context, i) {
                        final group = allGroups[i];
                        final count = library
                            .where((d) => d.groupId == group.id)
                            .length;
                        return _FamilyCard(
                          group: group,
                          count: count,
                          onTap: () => setState(() => _group = group.id),
                        );
                      },
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: SectionTitle(s['guideTitle'])),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 152,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: _reads.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (context, i) => _ReadCard(guide: _reads[i]),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SectionTitle(
                    _group == 'all' ? s['allDeductions'] : groupById(_group).name(isAr),
                    trailing: '${visible.length}',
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
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                      child: _FamilyPanel(group: groupById(_group)),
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
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    sliver: SliverList.separated(
                      itemCount: visible.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, i) {
                        final deduction = visible[i];
                        final locked = !pro &&
                            !Billing.freeGroups.contains(deduction.groupId);
                        return _DeductionTile(
                          deduction: deduction,
                          locked: locked,
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  DeductionFlow(deduction: deduction),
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

List<Guide> get _reads => [...guides.take(2), ...moreGuides.take(2)];

class _Hero extends StatelessWidget {
  const _Hero({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Container(
        decoration: BoxDecoration(
          color: AppConfig.seed,
          borderRadius: BorderRadius.circular(24),
        ),
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              s['heroKicker'],
              style: theme.textTheme.labelSmall?.copyWith(
                color: AppConfig.brass,
                letterSpacing: 1.4,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              s['heroTitle'],
              style: theme.textTheme.displaySmall?.copyWith(
                color: Colors.white,
                fontSize: 30,
                height: 1.06,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              s['heroSub'],
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white.withValues(alpha: 0.78),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 6),
            SceneArt(Scene.hero, height: 150, radius: 16),
          ],
        ),
      ),
    );
  }
}

class _FamilyCard extends StatelessWidget {
  const _FamilyCard({
    required this.group,
    required this.count,
    required this.onTap,
  });

  final Group group;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: 168,
        decoration: BoxDecoration(
          color: AppConfig.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppConfig.hair),
        ),
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SceneArt(sceneForFamily(group.id), height: 76, radius: 12),
            const SizedBox(height: 8),
            Text(
              group.name(isAr),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleSmall?.copyWith(height: 1.2),
            ),
            const Spacer(),
            Text(
              s['familyCount'].replaceAll('{n}', '$count'),
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppConfig.accent,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReadCard extends StatelessWidget {
  const _ReadCard({required this.guide});

  final Guide guide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => GuidePage(guide: guide)),
      ),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: 232,
        decoration: BoxDecoration(
          color: AppConfig.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppConfig.hair),
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            SizedBox(
              width: 64,
              child: SceneArt(Scene.book, height: 64, radius: 12),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    guide.title(isAr),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(height: 1.25),
                  ),
                  const Spacer(),
                  Text(
                    s['readLabel'],
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppConfig.accent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The family that is currently filtered: its picture, its four steps and its
/// two worked cases, before the individual write-offs.
class _FamilyPanel extends StatelessWidget {
  const _FamilyPanel({required this.group});

  final Group group;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    final steps = familyStepsOf(group.id);
    final second = familyExample2[group.id];
    return Container(
      decoration: BoxDecoration(
        color: AppConfig.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppConfig.hair),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SceneArt(sceneForFamily(group.id), height: 116, radius: 14),
          const SizedBox(height: 12),
          Text(s['workedExample'],
              style: theme.textTheme.labelSmall
                  ?.copyWith(color: AppConfig.accent)),
          const SizedBox(height: 4),
          Text(group.example(isAr), style: theme.textTheme.bodyMedium),
          if (second != null && second.length == 2) ...[
            const SizedBox(height: 12),
            Text(s['workedExample2'],
                style: theme.textTheme.labelSmall
                    ?.copyWith(color: AppConfig.accent)),
            const SizedBox(height: 4),
            Text(second[isAr ? 1 : 0], style: theme.textTheme.bodyMedium),
          ],
          if (steps.isNotEmpty) ...[
            const SizedBox(height: 14),
            Text(s['stepsTitle'],
                style: theme.textTheme.labelSmall
                    ?.copyWith(color: AppConfig.accent)),
            const SizedBox(height: 6),
            for (var i = 0; i < steps.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppConfig.mint,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${i + 1}',
                        style: theme.textTheme.labelSmall
                            ?.copyWith(color: AppConfig.seed),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(steps[i],
                          style: theme.textTheme.bodyMedium),
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _DeductionTile extends StatelessWidget {
  const _DeductionTile({
    required this.deduction,
    required this.locked,
    required this.onTap,
  });

  final Deduction deduction;
  final bool locked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: BoxDecoration(
          color: AppConfig.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppConfig.hair),
        ),
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 62,
              child: SceneArt(sceneForFamily(deduction.groupId),
                  height: 62, radius: 12),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          deduction.name(isAr),
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                      if (locked) const ProTag(),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    deduction.what(isAr),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Padding(
              padding: const EdgeInsets.only(top: 18),
              child: Icon(
                locked ? Icons.lock_outline : Icons.chevron_right,
                size: 18,
                color: locked ? AppConfig.accent : AppConfig.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
