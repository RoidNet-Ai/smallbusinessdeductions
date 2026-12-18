import 'package:material_ui/material_ui.dart';

import '../content/library.dart';
import '../core/app_config.dart';
import '../core/strings.dart';
import '../widgets.dart';
import '../widgets/art.dart';
import 'guide_page.dart';

/// Every guide, reachable in one list. All guides are free.
class GuidesPage extends StatelessWidget {
  const GuidesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final guides = allGuides;
    return Scaffold(
      appBar: AppBar(title: Text(s['guidesAll'])),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          SceneArt(Scene.book, height: 120, radius: 18),
          const SizedBox(height: 14),
          Text(
            s['guidesLead'],
            style: theme.textTheme.bodyLarge?.copyWith(color: AppConfig.ink),
          ),
          SectionTitle(s['guideTitle'], trailing: '${guides.length}'),
          for (final guide in guides)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: const Icon(Icons.menu_book_outlined),
                  title: Text(
                    guide.title(s.isAr),
                    style: theme.textTheme.titleSmall,
                  ),
                  subtitle: Text(
                    guide.lead(s.isAr),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: const Icon(Icons.chevron_right, size: 20),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => GuidePage(guide: guide),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
