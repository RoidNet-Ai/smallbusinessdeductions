"""The store sheet's colours, read from the app's own theme.

The sheet is part of the app it sells, so its ground, pill, accent word and ink
come from the same constants the app's screens use. No colour is typed here, and
a name that no longer exists stops the render instead of letting this app quietly
wear another app's palette.
"""
from __future__ import annotations

import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parent.parent
CANDIDATES = ('lib/app_config.dart', 'lib/core/app_config.dart',
              'lib/core/theme/app_theme.dart', 'lib/theme/app_theme.dart')
# both spellings the apps use: `paper: Color(0xFF...)` in a palette map and
# `static const Color paper = Color(0xFF...)` in a config class
_NAMED = re.compile(r'(?:static const (?:Color )?)?(\w+)\s*[:=]\s*Color\(0xFF([0-9A-Fa-f]{6})\)')


def colours():
    found = {}
    for rel in CANDIDATES:
        path = ROOT / rel
        if not path.exists():
            continue
        for m in _NAMED.finditer(path.read_text(encoding='utf-8')):
            found.setdefault(m.group(1), tuple(int(m.group(2)[i:i + 2], 16)
                                               for i in (0, 2, 4)))
    if not found:
        raise SystemExit(f'no colours found in any of {CANDIDATES}')
    return found


def store_palette(spec):
    """(ground top, ground bottom, pill, accent word, ink) by constant name."""
    have = colours()
    missing = [name for name in spec if name not in have]
    if missing:
        raise SystemExit(
            f'{", ".join(missing)} missing from {CANDIDATES}: the store sheet must '
            f"take its colours from this app, not from another app's")
    return tuple(have[name] for name in spec)


def _mix(a, b, t):
    return tuple(round(a[i] + (b[i] - a[i]) * t) for i in range(3))


def brand(seed_name, accent_name):
    """The dark sheet ground, built from this app's own seed and accent.

    These two apps use the dark template, so the ground is the seed colour taken
    down and brought up rather than a second typed colour, and the glow is the
    accent pulled toward the seed. Every value comes from a constant in the
    app's own theme.
    """
    have = colours()
    for name in (seed_name, accent_name):
        if name not in have:
            raise SystemExit(f'{name} missing from {CANDIDATES}: the store sheet '
                             f"must take its colours from this app, not another app's")
    seed, accent = have[seed_name], have[accent_name]
    def hx(c):
        return '#%02X%02X%02X' % c
    return {'top': hx(_mix(seed, (0, 0, 0), 0.45)),
            'bottom': hx(_mix(seed, (255, 255, 255), 0.16)),
            'accent': hx(accent),
            'glow': hx(_mix(accent, seed, 0.55))}
