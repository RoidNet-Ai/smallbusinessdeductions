import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../content/return_examples.dart';
import '../core/app_config.dart';
import '../core/strings.dart';
import '../widgets.dart';
import '../widgets/art.dart';

/// A worked example, not a calculator or an intended filing. One stage a
/// screen, a picture above it, and the two controls always in reach, so a long
/// stage is read by scrolling and never hides the way forward.
class ReturnWalkthrough extends StatefulWidget {
  const ReturnWalkthrough({super.key, required this.example});
  final ReturnExample example;

  @override
  State<ReturnWalkthrough> createState() => _ReturnWalkthroughState();
}

class _ReturnWalkthroughState extends State<ReturnWalkthrough> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final example = widget.example;
    final total = example.steps.length;
    final step = example.steps[index];
    final last = index == total - 1;
    final alt = example.id == photographyReturn.id
        ? productReturn
        : photographyReturn;
    return Scaffold(
      appBar: AppBar(title: Text(example.guide.title(s.isAr))),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              key: ValueKey(index),
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 16),
              children: [
                LinearProgressIndicator(
                  value: (index + 1) / total,
                  minHeight: 6,
                  semanticsLabel: '${index + 1} / $total',
                ),
                const SizedBox(height: 12),
                SceneArt(step.scene, height: 144, radius: 16),
                const SizedBox(height: 16),
                Text(step.title(s.isAr), style: theme.textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text(
                  step.body(s.isAr),
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
                ),
                const SizedBox(height: 12),
                if (index == 0 || last) ...[
                  TextButton(
                    onPressed: () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => ReturnWalkthrough(example: alt),
                      ),
                    ),
                    child: Text(alt.guide.title(s.isAr)),
                  ),
                  TextButton(
                    onPressed: () => launchUrl(
                      AppConfig.scheduleCInstructions,
                      mode: LaunchMode.externalApplication,
                    ),
                    child: Text(s['returnIrsSource']),
                  ),
                ],
                const SizedBox(height: 8),
                NoteBox(s.disclaimerText),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Row(
                children: [
                  if (index > 0) ...[
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => setState(() => index--),
                        child: Text(s['back']),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: FilledButton(
                      onPressed: () => last
                          ? Navigator.of(context).maybePop()
                          : setState(() => index++),
                      child: Text(s[last ? 'done' : 'next']),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
