import 'package:material_ui/material_ui.dart';

/// One drawing style for the whole app: thin ink lines, a single filled accent
/// shape, rounded corners. Each glyph shows the thing its step is about, and
/// the directional ones mirror in Arabic.
enum Glyph { situation, prepare, say, answer, silence, close, steps }

class AppGlyph extends StatelessWidget {
  const AppGlyph(
    this.glyph, {
    super.key,
    this.size = 96,
    this.ink = const Color(0xFF1E3327),
    this.accent = const Color(0xFF2E7D5B),
  });

  final Glyph glyph;
  final double size;
  final Color ink;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _GlyphPainter(glyph: glyph, ink: ink, accent: accent, rtl: rtl),
      ),
    );
  }
}

class _GlyphPainter extends CustomPainter {
  _GlyphPainter({
    required this.glyph,
    required this.ink,
    required this.accent,
    required this.rtl,
  });

  final Glyph glyph;
  final Color ink;
  final Color accent;
  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide;
    final stroke = Paint()
      ..color = ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.035
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fill = Paint()..color = accent.withValues(alpha: 0.16);
    final solid = Paint()..color = accent;
    final r = s * 0.08;

    canvas.save();
    if (rtl) {
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    }

    switch (glyph) {
      case Glyph.situation:
        final page = RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.24, s * 0.16, s * 0.52, s * 0.68),
            Radius.circular(r));
        canvas.drawRRect(page, fill);
        canvas.drawRRect(page, stroke);
        canvas.drawLine(Offset(s * 0.34, s * 0.42), Offset(s * 0.66, s * 0.42), stroke);
        canvas.drawLine(Offset(s * 0.34, s * 0.55), Offset(s * 0.58, s * 0.55), stroke);
        canvas.drawLine(Offset(s * 0.34, s * 0.68), Offset(s * 0.62, s * 0.68), stroke);
        break;
      case Glyph.prepare:
        for (var i = 0; i < 3; i++) {
          final top = s * (0.2 + i * 0.24);
          final box = RRect.fromRectAndRadius(
              Rect.fromLTWH(s * 0.22, top, s * 0.18, s * 0.18),
              Radius.circular(r * 0.6));
          if (i < 2) canvas.drawRRect(box, fill);
          canvas.drawRRect(box, stroke);
          if (i < 2) {
            canvas.drawLine(Offset(s * 0.255, top + s * 0.09),
                Offset(s * 0.29, top + s * 0.13), stroke);
            canvas.drawLine(Offset(s * 0.29, top + s * 0.13),
                Offset(s * 0.36, top + s * 0.05), stroke);
          }
          canvas.drawLine(Offset(s * 0.48, top + s * 0.09),
              Offset(s * 0.76, top + s * 0.09), stroke);
        }
        break;
      case Glyph.say:
        canvas.drawRRect(
            RRect.fromRectAndRadius(
                Rect.fromLTWH(s * 0.14, s * 0.18, s * 0.5, s * 0.34),
                Radius.circular(s * 0.1)),
            stroke);
        final front = RRect.fromRectAndRadius(
            Rect.fromLTWH(s * 0.36, s * 0.44, s * 0.5, s * 0.34),
            Radius.circular(s * 0.1));
        canvas.drawRRect(front, fill);
        canvas.drawRRect(front, stroke);
        canvas.drawLine(Offset(s * 0.46, s * 0.56), Offset(s * 0.76, s * 0.56), stroke);
        canvas.drawLine(Offset(s * 0.46, s * 0.66), Offset(s * 0.68, s * 0.66), stroke);
        break;
      case Glyph.answer:
        canvas.drawCircle(Offset(s * 0.32, s * 0.36), s * 0.1, fill);
        canvas.drawCircle(Offset(s * 0.32, s * 0.36), s * 0.1, stroke);
        canvas.drawCircle(Offset(s * 0.68, s * 0.36), s * 0.1, fill);
        canvas.drawCircle(Offset(s * 0.68, s * 0.36), s * 0.1, stroke);
        canvas.drawArc(
            Rect.fromLTWH(s * 0.18, s * 0.5, s * 0.28, s * 0.3), 3.14, 3.14, false, stroke);
        canvas.drawArc(
            Rect.fromLTWH(s * 0.54, s * 0.5, s * 0.28, s * 0.3), 3.14, 3.14, false, stroke);
        canvas.drawLine(Offset(s * 0.44, s * 0.62), Offset(s * 0.56, s * 0.62), stroke);
        break;
      case Glyph.silence:
        canvas.drawCircle(Offset(s * 0.5, s * 0.5), s * 0.3, fill);
        canvas.drawCircle(Offset(s * 0.5, s * 0.5), s * 0.3, stroke);
        canvas.drawLine(Offset(s * 0.5, s * 0.5), Offset(s * 0.5, s * 0.3), stroke);
        canvas.drawLine(Offset(s * 0.5, s * 0.5), Offset(s * 0.66, s * 0.58), stroke);
        canvas.drawCircle(Offset(s * 0.5, s * 0.5), s * 0.03, solid);
        break;
      case Glyph.close:
        canvas.drawLine(Offset(s * 0.2, s * 0.72), Offset(s * 0.78, s * 0.72), stroke);
        final pen = Path()
          ..moveTo(s * 0.28, s * 0.56)
          ..lineTo(s * 0.62, s * 0.22)
          ..lineTo(s * 0.74, s * 0.34)
          ..lineTo(s * 0.4, s * 0.68)
          ..close();
        canvas.drawPath(pen, fill);
        canvas.drawPath(pen, stroke);
        break;
      case Glyph.steps:
        final a = Rect.fromLTWH(s * 0.16, s * 0.6, s * 0.22, s * 0.22);
        final b = Rect.fromLTWH(s * 0.39, s * 0.4, s * 0.22, s * 0.42);
        final c = Rect.fromLTWH(s * 0.62, s * 0.2, s * 0.22, s * 0.62);
        canvas.drawRect(a, stroke);
        canvas.drawRect(b, stroke);
        canvas.drawRect(c, fill);
        canvas.drawRect(c, stroke);
        break;
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _GlyphPainter old) =>
      old.glyph != glyph ||
      old.ink != ink ||
      old.accent != accent ||
      old.rtl != rtl;
}
