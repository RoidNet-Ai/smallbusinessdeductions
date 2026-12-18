import 'package:material_ui/material_ui.dart';

import '../content/family_steps.dart';
import '../content/family_examples_2.dart';
import '../content/guides.dart';
import '../content/guides_more.dart';
import '../content/library.dart';
import '../content/return_examples.dart';
import '../core/ads/native_ad_card.dart';
import '../core/app_config.dart';
import '../core/billing.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets.dart';
import '../widgets/art.dart';
import 'deduction_flow.dart';
import 'guide_page.dart';
import 'guides_page.dart';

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
      body: PageBody(child: SafeArea(
        bottom: false,
        child: ValueListenableBuilder<bool>(
          valueListenable: Billing.isPro,
          builder: (context, pro, _) {
            return CustomScrollView(
              slivers: [
                const SliverToBoxAdapter(child: _Hero()),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                    child: TextField(
                      onChanged: (value) => setState(() => _query = value),
                      decoration: InputDecoration(
                        hintText: s['searchHintN'].replaceAll(
                          '{n}',
                          '${library.length}',
                        ),
                        prefixIcon: const Icon(Icons.search, size: 20),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SectionTitle(
                    s['familiesTitle'],
                    trailing: s.families(allGroups.length),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 176,
                    child: _RailFade(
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
                            width: (MediaQuery.sizeOf(context).width - 50) / 2,
                            onTap: () => setState(() => _group = group.id),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SectionTitle(
                    s['guideTitle'],
                    trailing: s['guidesAll'],
                    onTrailingTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const GuidesPage()),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 160,
                    child: _RailFade(
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: _reads.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 10),
                        itemBuilder: (context, i) => _ReadCard(
                          guide: _reads[i],
                          width: MediaQuery.sizeOf(context).width - 34,
                        ),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SectionTitle(
                    _group == 'all'
                        ? s['allDeductions']
                        : groupById(_group).name(isAr),
                    trailing: '${visible.length}',
                  ),
                ),
                if (!pro)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                      child: _RewardedEntry(
                        freeCount: freeDeductionIds.length,
                        total: library.length,
                        onTap: () {
                          final firstLocked = library.firstWhere(
                            (d) => !Billing.isOpen(d.id, freeDeductionIds),
                            orElse: () => library.first,
                          );
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => DeductionFlow(
                                deduction: firstLocked,
                                store: widget.store,
                              ),
                            ),
                          );
                        },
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
                      // One native ad after every 8 write-offs, labelled
                      // as an ad by its own factory; it collapses to
                      // nothing on no-fill or for Pro users.
                      itemCount: visible.length + (visible.length ~/ 8),
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, i) {
                        if (i % 9 == 8) return const NativeAdCard();
                        final deduction = visible[i - (i ~/ 9)];
                        final locked =
                            !Billing.isOpen(deduction.id, freeDeductionIds);
                        return _DeductionTile(
                          deduction: deduction,
                          locked: locked,
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => DeductionFlow(
                                deduction: deduction,
                                store: widget.store,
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
      )),
    );
  }
}

List<Guide> get _reads => [...guides.take(2), ...moreGuides.where((g) => g.id == productReturn.id || g.id == 'g-se-qbi')];

class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Material(
        color: AppConfig.seed,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SceneArt(Scene.hero, height: 138, radius: 0),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s['returnLandingTitle'], style: theme.textTheme.headlineSmall?.copyWith(color: Colors.white)),
                  const SizedBox(height: 6),
                  Text(s['returnLandingSub'], style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white)),
                  const SizedBox(height: 10),
                  FilledButton(
                    onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => GuidePage(guide: photographyReturn.guide),
                    )),
                    child: Text(s['returnWalkthrough']),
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

/// A rail whose trailing edge fades out, so the next card looks like it
/// continues off the screen instead of a word being sliced at the edge.
class _RailFade extends StatelessWidget {
  const _RailFade({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (rect) => LinearGradient(
        begin: rtl ? Alignment.centerRight : Alignment.centerLeft,
        end: rtl ? Alignment.centerLeft : Alignment.centerRight,
        colors: const [Color(0xFFFFFFFF), Color(0xFFFFFFFF), Color(0x00FFFFFF)],
        stops: const [0, 0.96, 1],
      ).createShader(rect),
      child: child,
    );
  }
}

class _FamilyCard extends StatelessWidget {
  const _FamilyCard({
    required this.group,
    required this.count,
    required this.width,
    required this.onTap,
  });

  final Group group;
  final int count;
  final double width;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: width,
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
              s.writeOffs(count),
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
  const _ReadCard({required this.guide, required this.width});

  final Guide guide;
  final double width;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    return InkWell(
      onTap: () =>
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => GuidePage(guide: guide))),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: AppConfig.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppConfig.hair),
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: 92,
              child: SceneArt(Scene.book, height: 92, radius: 12),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    guide.title(isAr),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(height: 1.22),
                  ),
                  const SizedBox(height: 4),
                  Flexible(
                    child: Text(
                      guide.lead(isAr),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppConfig.muted,
                        height: 1.3,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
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
          Text(
            s['workedExample'],
            style: theme.textTheme.labelSmall?.copyWith(
              color: AppConfig.accent,
            ),
          ),
          const SizedBox(height: 4),
          Text(group.example(isAr), style: theme.textTheme.bodyMedium),
          if (second != null && second.length == 2) ...[
            const SizedBox(height: 12),
            Text(
              s['workedExample2'],
              style: theme.textTheme.labelSmall?.copyWith(
                color: AppConfig.accent,
              ),
            ),
            const SizedBox(height: 4),
            Text(second[isAr ? 1 : 0], style: theme.textTheme.bodyMedium),
          ],
          if (steps.isNotEmpty) ...[
            const SizedBox(height: 14),
            Text(
              s['stepsTitle'],
              style: theme.textTheme.labelSmall?.copyWith(
                color: AppConfig.accent,
              ),
            ),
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
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: AppConfig.seed,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(steps[i], style: theme.textTheme.bodyMedium),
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
              child: SceneArt(
                sceneForFamily(deduction.groupId),
                height: 62,
                radius: 12,
              ),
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

/// The rewarded entry, visible on the home screen before any free content
/// runs out: how much is free, and the free way to open one locked item.
class _RewardedEntry extends StatelessWidget {
  const _RewardedEntry({
    required this.freeCount,
    required this.total,
    required this.onTap,
  });

  final int freeCount;
  final int total;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppConfig.brassSoft,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.play_circle_outline, color: AppConfig.seed),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s['lockedFreeCount']
                      .replaceAll('{free}', '$freeCount')
                      .replaceAll('{total}', '$total'),
                  style: theme.textTheme.titleSmall
                      ?.copyWith(color: AppConfig.seed),
                ),
                Text(
                  s['rewardedTitle'],
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: AppConfig.ink),
                ),
              ],
            ),
          ),
          TextButton(onPressed: onTap, child: Text(s['readLabel'])),
        ],
      ),
    );
  }
}
