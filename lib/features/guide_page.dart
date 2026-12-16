import 'package:material_ui/material_ui.dart';

import '../core/app_config.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets.dart';
import '../widgets/art.dart';

/// A long read: one picture, one lead, then the paragraphs with air between
/// them so a page of tax prose stays readable on a phone.
class GuidePage extends StatelessWidget {
  const GuidePage({super.key, required this.guide});

  final Guide guide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    final paragraphs = guide
        .body(isAr)
        .split('\n')
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .toList();
    return Scaffold(
      appBar: AppBar(title: Text(s['guideTitle'])),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        children: [
          SceneArt(sceneForGuide(guide.id), height: 168, radius: 20),
          const SizedBox(height: 18),
          Text(
            guide.title(isAr),
            style: theme.textTheme.displaySmall?.copyWith(fontSize: 28),
          ),
          const SizedBox(height: 8),
          Text(
            guide.lead(isAr),
            style: theme.textTheme.bodyLarge?.copyWith(
              color: AppConfig.pineMid,
              fontWeight: FontWeight.w700,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          for (var i = 0; i < paragraphs.length; i++) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(
                paragraphs[i],
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.7),
              ),
            ),
            // A second picture partway down, so the page is not one wall of
            // text under one illustration.
            if (i == (paragraphs.length > 5 ? 3 : paragraphs.length - 1))
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: SceneArt(
                  sceneAccentForGuide(guide.id),
                  height: 132,
                  radius: 18,
                ),
              ),
          ],
          const SizedBox(height: 6),
          NoteBox(s.disclaimerText),
        ],
      ),
    );
  }
}
