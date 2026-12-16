import 'package:material_ui/material_ui.dart';

import '../core/app_config.dart';
import '../core/strings.dart';
import '../widgets/art.dart';

/// Three screens, one idea each, a picture above the sentence. The third
/// screen is the only one with a button that says what happens next.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _controller = PageController();
  int _page = 0;

  static const _scenes = [Scene.welcome, Scene.calculator, Scene.log];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pages = [
      (s['onboardingTitle1'], s['onboardingBody1']),
      (s['onboardingTitle2'], s['onboardingBody2']),
      (s['onboardingTitle3'], s['onboardingBody3']),
    ];
    final last = _page == pages.length - 1;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: pages.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (context, i) {
                  final (title, body) = pages[i];
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s['onboardingKicker'],
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: AppConfig.accent,
                            letterSpacing: 1.4,
                          ),
                        ),
                        const SizedBox(height: 12),
                        SceneArt(_scenes[i], height: 230, radius: 24),
                        const SizedBox(height: 26),
                        Text(
                          title,
                          style: theme.textTheme.displaySmall
                              ?.copyWith(fontSize: 30),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          body,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            height: 1.7,
                            color: AppConfig.muted,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (var i = 0; i < pages.length; i++)
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: i == _page ? 22 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: i == _page
                                ? AppConfig.accent
                                : AppConfig.hair,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () {
                      if (last) {
                        widget.onDone();
                      } else {
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 260),
                          curve: Curves.easeOutCubic,
                        );
                      }
                    },
                    child: Text(last ? s['start'] : s['continue']),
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
