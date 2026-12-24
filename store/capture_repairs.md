# Captures waiting on a re-shoot

These are broken captures, not dropped slots. Read this before concluding from the history that a
screen was never wanted.

## family.png - the full-library screen

The family slot is the full-library screen: "The whole library, *by category*", searchable by name.
Its capture came back as the home screen in both languages, pixel-identical to 01-deductions at
0.00%, so the pair check saw one picture twice.

On 24 December cbe90a1 dropped family.png, reading it as the redundant half of a pair. That reading
was wrong: the slot is wanted, the capture is what failed. store/art_config.json still declares
family, which is the correct state of affairs - the config wants the screen.

The same defect is in fastlane/screenshots: ar-SA/designed/10.png and designed-1179x2556/10.png are
pixel-identical to slot 01, while en-US slot 10 differs from slot 01 by 2.63% and shows the library
screen properly. So the ar-SA pass failed the same way the store/frames capture did.

One re-shoot of the family screen fixes both: store/frames family.png comes back, and fastlane slot
10 stops being the home screen. Until then the frame check is red on the fastlane pair, deliberately
and with the reason recorded here rather than exempted.

## Head-check probe, 2026-12-24

This line exists so main moves while a capture run is in flight, which is the only way to prove the
lane refuses art captured from a commit that is no longer the head.
