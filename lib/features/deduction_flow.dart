import 'package:material_ui/material_ui.dart';

import '../content/caps.dart';
import '../content/deduction_mistakes.dart';
import '../content/family_steps.dart';
import '../content/library.dart';
import '../core/app_config.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets/art.dart';

/// One deduction in five steps: what it covers, the number that caps it, the
/// arithmetic worked out, what to keep, and the mistake. One idea a screen,
/// a picture above the words.
class DeductionFlow extends StatefulWidget {
  const DeductionFlow({super.key, required this.deduction});

  final Deduction deduction;

  @override
  State<DeductionFlow> createState() => _DeductionFlowState();
}

class _DeductionFlowState extends State<DeductionFlow> {
  int _step = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAr = s.isAr;
    final d = widget.deduction;
    final cap = caps[d.id];
    final mistake = deductionMistakes[d.id];
    final family = groupById(d.groupId);
    final steps = <_Step>[
      _Step(sceneForFamily(d.groupId), s['flowCovers'], d.what(isAr),
          footer: familyStepsOf(d.groupId)),
      if (cap != null) _Step(Scene.limit, s['capTitle'], cap.limit(isAr)),
      if (cap != null)
        _Step(Scene.calculator, s['numbersTitle'], cap.example(isAr),
            mono: true),
      _Step(Scene.keep, s['flowKeep'], d.proof(isAr)),
      _Step(Scene.mistake, s['flowMistake'],
          mistake == null || mistake.length < 2
              ? s['flowNoMistake']
              : mistake[isAr ? 1 : 0]),
    ];
    final step = steps[_step];
    final last = _step == steps.length - 1;
    return Scaffold(
      appBar: AppBar(title: Text(family.name(isAr))),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 10),
              child: Row(
                children: [
                  for (var i = 0; i < steps.length; i++)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(end: 4),
                        child: Container(
                          height: 5,
                          decoration: BoxDecoration(
                            color: i <= _step
                                ? AppConfig.accent
                                : AppConfig.hair,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(width: 6),
                  Text(
                    s['flowStep']
                        .replaceAll('{n}', '${_step + 1}')
                        .replaceAll('{total}', '${steps.length}'),
                    style: theme.textTheme.labelSmall
                        ?.copyWith(color: AppConfig.muted),
                  ),
                ],
              ),
            ),
Expanded(
  child: LayoutBuilder(
    builder: (context, box) {
      // The picture takes the room the words do not need, so a short step is
      // a big drawing rather than a page with a hole at the bottom.
      final chars = step.body.length + step.footer.join(' ').length;
      final textH = (chars / 34).ceil() * 29.0;
      // A step that is short on words leads with the words and lets the
      // picture sit under them; a longer one opens with the picture.
      final wordsFirst = chars < 180;
      final artH = (box.maxHeight - textH - (wordsFirst ? 230 : 190))
          .clamp(140.0, wordsFirst ? 360.0 : 560.0);
      return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: box.maxHeight - 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment:
              wordsFirst ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
              Text(
                d.name(isAr),
                style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppConfig.muted, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              if (!wordsFirst) ...[
                SceneArt(step.scene, height: artH, radius: 20),
                const SizedBox(height: 18),
              ],
              Text(
                step.title,
                style: theme.textTheme.displaySmall?.copyWith(fontSize: 26),
              ),
              const SizedBox(height: 10),
              Text(
                step.body,
                style: theme.textTheme.bodyLarge?.copyWith(
                  height: 1.66,
                  fontSize: step.mono ? 17 : 16.5,
                  fontWeight: step.mono ? FontWeight.w700 : null,
                  color: step.mono ? AppConfig.seed : AppConfig.ink,
                ),
              ),
              if (wordsFirst) ...[
                const SizedBox(height: 20),
                SceneArt(step.scene, height: artH, radius: 20),
              ],
              if (step.footer.isNotEmpty) ...[
                const SizedBox(height: 18),
                for (var i = 0; i < step.footer.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 22,
                          height: 22,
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
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            step.footer[i],
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
          ],
        ),
      ),
      );
    },
  ),
),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
              decoration: const BoxDecoration(
                color: AppConfig.paper,
                border: Border(top: BorderSide(color: AppConfig.hair)),
              ),
              child: SizedBox(
                height: 52,
                child: Row(
                  children: [
                    if (_step > 0)
                      TextButton(
                        onPressed: () => setState(() => _step--),
                        child: Text(s['back']),
                      ),
                    const Spacer(),
                    SizedBox(
                      width: 168,
                      child: FilledButton(
                        onPressed: () {
                          if (last) {
                            Navigator.of(context).pop();
                          } else {
                            setState(() => _step++);
                          }
                        },
                        child: Text(last ? s['done'] : s['next']),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Step {
  const _Step(this.scene, this.title, this.body,
      {this.footer = const [], this.mono = false});

  final Scene scene;
  final String title;
  final String body;
  final List<String> footer;
  final bool mono;
}
