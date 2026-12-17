import 'package:material_ui/material_ui.dart';

import '../content/not_deductible.dart';
import '../core/app_config.dart';
import '../core/strings.dart';
import '../widgets.dart';
import '../widgets/art.dart';

/// The claims that fail, with the honest alternative beside each one.
class NotDeductiblePage extends StatelessWidget {
  const NotDeductiblePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    return Scaffold(
      appBar: AppBar(title: Text(s['notDeductibleTitle'])),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            SceneArt(Scene.mistake, height: 132, radius: 20),
            const SizedBox(height: 14),
            Text(
              s['notDeductibleLead']
                  .replaceAll('{n}', '${notDeductible.length}'),
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: const Color(0xFF5E6659)),
            ),
            const SizedBox(height: 12),
            for (final item in notDeductible)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title(isAr),
                          style: theme.textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 6),
                        Text(item.why(isAr), style: theme.textTheme.bodyMedium),
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppConfig.seed.withValues(alpha: 0.07),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                s['insteadLabel'],
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: AppConfig.seed,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.6,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(item.instead(isAr),
                                  style: theme.textTheme.bodyMedium),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 8),
            NoteBox(s.disclaimerText),
          ],
        ),
      ),
    );
  }
}
