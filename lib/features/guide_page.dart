import 'package:material_ui/material_ui.dart';

import '../content/return_examples.dart';
import '../core/app_config.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets.dart';
import '../widgets/art.dart';
import 'return_walkthrough.dart';

/// A long read: one picture, one lead, then the paragraphs with air between
/// them so a page of tax prose stays readable on a phone.
class GuidePage extends StatelessWidget {
  const GuidePage({super.key, required this.guide});

  final Guide guide;

  @override
  Widget build(BuildContext context) {
    final example = returnExampleFor(guide.id);
    if (example != null) return ReturnWalkthrough(example: example);
    final theme = Theme.of(context);
    final isAr = s.isAr;
    final paragraphs = guide
        .body(isAr)
        .split('\n')
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .toList();
    final numbered = paragraphs.any((p) => _stepOf(p) != null);
    // A numbered procedure keeps its list unbroken: the second picture goes
    // after the last step, not into the middle of the counting.
    final accentAt = numbered
        ? paragraphs.length - 1
        : (paragraphs.length > 5 ? 3 : paragraphs.length - 1);
    return Scaffold(
      appBar: AppBar(title: Text(s['guideTitle'])),
      body: PageBody(child: ListView(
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
            if (_stepOf(paragraphs[i]) == null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  paragraphs[i],
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.7),
                ),
              )
            else
              _StepLine(
                number: _stepOf(paragraphs[i])!.$1,
                body: _stepOf(paragraphs[i])!.$2,
                theme: theme,
              ),
            // A second picture partway down, so the page is not one wall of
            // text under one illustration.
            if (i == accentAt)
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
      )),
    );
  }
}

/// A numbered step, when a line in a guide is one. The number sits in a pill
/// that grows with the text, so a two-digit step and a large font still fit.
(String, String)? _stepOf(String line) {
  final m = RegExp(r'^(\d{1,2})\.\s+(.*)$').firstMatch(line);
  if (m == null) return null;
  return (m.group(1)!, m.group(2)!);
}

class _StepLine extends StatelessWidget {
  const _StepLine({
    required this.number,
    required this.body,
    required this.theme,
  });

  final String number;
  final String body;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: AppConfig.accent.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              number,
              style: theme.textTheme.labelMedium?.copyWith(
                color: AppConfig.accent,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              body,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
            ),
          ),
        ],
      ),
    );
  }
}
