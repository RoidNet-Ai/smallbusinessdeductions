import 'package:material_ui/material_ui.dart';

import '../core/app_config.dart';
import '../core/strings.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _controller = PageController();
  int _page = 0;

  static const _icons = [
    Icons.draw_outlined,
    Icons.gavel_outlined,
    Icons.outgoing_mail,
  ];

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
    final isLast = _page == pages.length - 1;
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
                    padding: const EdgeInsets.fromLTRB(26, 40, 26, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: AppConfig.seed,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(
                            _icons[i],
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                        const SizedBox(height: 28),
                        Text(title, style: theme.textTheme.displaySmall),
                        const SizedBox(height: 14),
                        Text(
                          body,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: const Color(0xFF4A443A),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < pages.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: i == _page ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _page
                          ? AppConfig.seed
                          : const Color(0xFFD6CBB9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(26, 22, 26, 26),
              child: Column(
                children: [
                  FilledButton(
                    onPressed: () {
                      if (isLast) {
                        widget.onDone();
                      } else {
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 260),
                          curve: Curves.easeOut,
                        );
                      }
                    },
                    child: Text(isLast ? s['start'] : s['continue']),
                  ),
                  if (!isLast)
                    TextButton(
                      onPressed: widget.onDone,
                      child: Text(s['paywallClose']),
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
