import 'package:material_ui/material_ui.dart';

import '../content/deduction_mistakes.dart';
import '../core/app_config.dart';
import '../core/strings.dart';
import '../models.dart';
import '../widgets/glyphs.dart';

/// A deduction in four steps: what it covers, the rule that limits it, what to
/// keep, and the mistake people make. One idea per screen.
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
    final mistake = deductionMistakes[d.id];
    final steps = <_Step>[
      _Step(Glyph.situation, s['flowCovers'], body: d.what(isAr)),
      _Step(Glyph.prepare, s['flowLimit'], body: d.rule(isAr)),
      _Step(Glyph.say, s['flowKeep'], body: d.proof(isAr)),
      _Step(Glyph.close, s['flowMistake'],
          body: mistake == null || mistake.length < 2
              ? s['flowNoMistake']
              : mistake[isAr ? 1 : 0]),
    ];
    final step = steps[_step];
    final last = _step == steps.length - 1;
    return Scaffold(
      appBar: AppBar(title: Text(d.name(isAr))),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
              child: Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: (_step + 1) / steps.length,
                        minHeight: 6,
                        backgroundColor: const Color(0x14000000),
                        valueColor:
                            AlwaysStoppedAnimation<Color>(AppConfig.seed),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    s['flowStep']
                        .replaceAll('{n}', '${_step + 1}')
                        .replaceAll('{total}', '${steps.length}'),
                    style: theme.textTheme.labelMedium
                        ?.copyWith(color: const Color(0xFF5E6659)),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                children: [
                  Center(
                    child: AppGlyph(step.glyph,
                        size: 108, accent: AppConfig.seed),
                  ),
                  const SizedBox(height: 16),
                  Text(step.title,
                      style: theme.textTheme.headlineSmall
                          ?.copyWith(color: AppConfig.seed)),
                  const SizedBox(height: 12),
                  Text(step.body,
                      style: theme.textTheme.bodyLarge?.copyWith(height: 1.6)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
              child: SizedBox(
                height: 48,
                child: Row(
                  children: [
                    if (_step > 0)
                      TextButton(
                        onPressed: () => setState(() => _step--),
                        child: Text(s['back']),
                      ),
                    const Spacer(),
                    Flexible(child: FilledButton(
                      onPressed: () {
                        if (last) {
                          Navigator.of(context).pop();
                        } else {
                          setState(() => _step++);
                        }
                      },
                      child: Text(last ? s['done'] : s['next']),
                    )),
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
  const _Step(this.glyph, this.title, {required this.body});

  final Glyph glyph;
  final String title;
  final String body;
}
