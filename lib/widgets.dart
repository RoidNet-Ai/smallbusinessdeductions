import 'package:material_ui/material_ui.dart';

import 'core/app_config.dart';
import 'core/strings.dart';

/// A section title with an optional count on the far side.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.trailing, this.onTrailingTap});

  final String text;
  final String? trailing;
  final VoidCallback? onTrailingTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 20, 4, 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppConfig.seed,
                    letterSpacing: 0.2,
                  ),
            ),
          ),
          if (trailing != null)
            InkWell(
              onTap: onTrailingTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                child: Text(
                  trailing!,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: onTrailingTap == null
                            ? const Color(0xFF7A6F5F)
                            : AppConfig.accent,
                        fontWeight: onTrailingTap == null
                            ? null
                            : FontWeight.w700,
                      ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The small PRO tag on a locked row.
class ProTag extends StatelessWidget {
  const ProTag({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppConfig.accent.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        s['proBadge'],
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppConfig.accent,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.6,
            ),
      ),
    );
  }
}

/// A card that opens something: title, one line of context, chevron or lock.
class ContentTile extends StatelessWidget {
  const ContentTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.locked = false,
    this.trailing,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool locked;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: const Color(0xFF16202F),
                            ),
                          ),
                        ),
                        if (locked) const ProTag(),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: const Color(0xFF6B6255),
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: trailing ??
                    Icon(
                      locked ? Icons.lock_outline : Icons.chevron_right,
                      size: 20,
                      color: locked ? AppConfig.accent : const Color(0xFF9A9082),
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The pill row used to filter a list by group.
class GroupFilter extends StatelessWidget {
  const GroupFilter({
    super.key,
    required this.groups,
    required this.selected,
    required this.onSelected,
  });

  final List<(String, String)> groups;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: groups.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final (id, label) = groups[i];
          final isSelected = id == selected;
          return ChoiceChip(
            label: Text(label),
            selected: isSelected,
            onSelected: (_) => onSelected(id),
            labelStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: isSelected ? Colors.white : const Color(0xFF3C3730),
                ),
          );
        },
      ),
    );
  }
}

/// A quiet note at the bottom of a screen, for disclaimers and legal notes.
class NoteBox extends StatelessWidget {
  const NoteBox(this.text, {super.key, this.icon = Icons.gavel_outlined});

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF3ECE1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: const Color(0xFF8A7B63)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: const Color(0xFF5F574A),
                    height: 1.5,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

void toast(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
}

/// The page column on a tablet.
///
/// A phone lays one column out at the full width, which is right at 440 points.
/// At 1032 points the same column stretches: lines get long, cards get wide and
/// the screen reads like a phone layout pulled apart. So on a wide viewport the
/// content keeps a readable column and is centred, with the page's own
/// background either side. Below [maxWidth] nothing changes.
class PageBody extends StatelessWidget {
  const PageBody({super.key, required this.child, this.maxWidth = 720});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth <= maxWidth) return child;
        return Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: child,
          ),
        );
      },
    );
  }
}
