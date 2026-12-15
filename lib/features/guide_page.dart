import 'package:material_ui/material_ui.dart';

import '../core/app_config.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets.dart';

class GuidePage extends StatelessWidget {
  const GuidePage({super.key, required this.guide});

  final Guide guide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    return Scaffold(
      appBar: AppBar(title: Text(s['homeChecklist'])),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Text(guide.title(isAr), style: theme.textTheme.displaySmall),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppConfig.seed,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              guide.lead(isAr),
              style: theme.textTheme.titleSmall?.copyWith(
                color: Colors.white,
                height: 1.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 18),
          for (final paragraph in guide.body(isAr).split('\n\n'))
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Text(
                paragraph,
                style: theme.textTheme.bodyMedium?.copyWith(
                  height: 1.7,
                  color: const Color(0xFF2B2A26),
                ),
              ),
            ),
          const SizedBox(height: 8),
          NoteBox(s.disclaimerText),
        ],
      ),
    );
  }
}
