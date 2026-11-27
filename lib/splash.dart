import 'dart:math';
import 'package:flutter/material.dart';

/// Start-up animation (under 2 seconds in total):
/// a brain draws itself in (knowledge), sparks burst out of it,
/// the sparks trace a faint heart (love), and the heart becomes one big spark.
class SplashOverlay extends StatefulWidget {
  final bool play;
  final VoidCallback onDone;
  const SplashOverlay({super.key, required this.play, required this.onDone});

  static const background = Color(0xFF10131F);

  @override
  State<SplashOverlay> createState() => _SplashOverlayState();
}

class _SplashOverlayState extends State<SplashOverlay>
    with SingleTickerProviderStateMixin {
  // 1750 ms animation + 200 ms fade-out = 1.95 s total.
  late final AnimationController _c = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1750));
  bool _fading = false;

  @override
  void initState() {
    super.initState();
    _c.addStatusListener((s) {
      if (s == AnimationStatus.completed) _finish();
    });
    if (widget.play) _c.forward();
  }

  @override
  void didUpdateWidget(SplashOverlay old) {
    super.didUpdateWidget(old);
    if (widget.play && !old.play) _c.forward();
  }

  void _finish() {
    if (_fading) return;
    setState(() => _fading = true);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _finish, // tap to skip
      child: AnimatedOpacity(
        opacity: _fading ? 0 : 1,
        duration: const Duration(milliseconds: 200),
        onEnd: () {
          if (_fading) widget.onDone();
        },
        child: Container(
          color: SplashOverlay.background,
          child: AnimatedBuilder(
            animation: _c,
            builder: (_, __) => CustomPaint(
              painter: _SplashPainter(_c.value),
              size: Size.infinite,
            ),
          ),
        ),
      ),
    );
  }
}

// ---------- helpers ----------

double _seg(double t, double a, double b) => ((t - a) / (b - a)).clamp(0.0, 1.0);
double _easeOut(double x) => 1 - pow(1 - x, 3).toDouble();
double _easeInOut(double x) =>
    x < 0.5 ? 4 * x * x * x : 1 - pow(-2 * x + 2, 3).toDouble() / 2;

const _brainColor = Color(0xFF7FD8FF); // cool light blue: knowledge
const _sparkColor = Color(0xFFFFC94D); // warm gold: ideas
const _heartColor = Color(0xFFFFE3A8); // soft warm light: love

class _Spark {
  final Offset start; // inside the brain
  final Offset burst; // where it flies out to
  final Offset target; // its place on the heart
  final double delay;
  _Spark(this.start, this.burst, this.target, this.delay);
}

// Brain and heart shapes in unit space (about -0.5..0.5), built once.
final Path _brainOutline = _buildBrainOutline();
final Path _brainFolds = _buildBrainFolds();
final Path _heart = _buildHeart();
final List<_Spark> _sparks = _buildSparks();

Path _buildBrainOutline() {
  final p = Path();
  for (final side in [-1.0, 1.0]) {
    const a = 0.24, b = 0.36;
    final cx = side * 0.245;
    const n = 180;
    for (var j = 0; j <= n; j++) {
      final th = 2 * pi * j / n;
      final bump = 1 + 0.07 * sin(6 * th).abs();
      final pt = Offset(cx + a * cos(th) * bump, b * sin(th) * bump);
      j == 0 ? p.moveTo(pt.dx, pt.dy) : p.lineTo(pt.dx, pt.dy);
    }
  }
  return p;
}

Path _buildBrainFolds() {
  final p = Path();
  // Wavy middle fissure.
  for (var j = 0; j <= 40; j++) {
    final y = -0.34 + 0.68 * j / 40;
    final pt = Offset(0.012 * sin(y * 30), y);
    j == 0 ? p.moveTo(pt.dx, pt.dy) : p.lineTo(pt.dx, pt.dy);
  }
  // Folds on each hemisphere.
  for (final side in [-1.0, 1.0]) {
    final cx = side * 0.245;
    for (final y0 in [-0.2, 0.0, 0.2]) {
      final w = 0.24 * sqrt(1 - pow(y0 / 0.36, 2)) * 0.65;
      for (var j = 0; j <= 30; j++) {
        final x = cx - w + 2 * w * j / 30;
        final pt = Offset(x, y0 + 0.03 * sin((x + y0) * 28));
        j == 0 ? p.moveTo(pt.dx, pt.dy) : p.lineTo(pt.dx, pt.dy);
      }
    }
  }
  return p;
}

Offset _heartPoint(double t) {
  // Classic heart curve, scaled into unit space.
  final x = 16 * pow(sin(t), 3);
  final y = 13 * cos(t) - 5 * cos(2 * t) - 2 * cos(3 * t) - cos(4 * t);
  return Offset(x / 34, -y / 34 + 0.03);
}

Path _buildHeart() {
  final p = Path();
  const n = 120;
  for (var j = 0; j <= n; j++) {
    final pt = _heartPoint(2 * pi * j / n);
    j == 0 ? p.moveTo(pt.dx, pt.dy) : p.lineTo(pt.dx, pt.dy);
  }
  return p..close();
}

List<_Spark> _buildSparks() {
  final rng = Random(7); // fixed seed: same animation every time
  const n = 36;
  return List.generate(n, (i) {
    final ang = 2 * pi * i / n + rng.nextDouble() * 0.2;
    final start = Offset(cos(ang) * 0.25 * rng.nextDouble(),
        sin(ang) * 0.3 * rng.nextDouble());
    final dist = 0.45 + rng.nextDouble() * 0.25;
    final burst = Offset(cos(ang) * dist, sin(ang) * dist);
    final target = _heartPoint(2 * pi * i / n);
    return _Spark(start, burst, target, rng.nextDouble() * 0.06);
  });
}

// ---------- painter ----------

class _SplashPainter extends CustomPainter {
  final double t; // 0..1
  _SplashPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final s = min(size.width, size.height) * 0.62;
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(s);

    // 1. Brain draws in (0 - 0.32), glows, then fades as the sparks leave (0.5 - 0.72).
    final draw = _easeInOut(_seg(t, 0.0, 0.32));
    final brainFade = 1 - _seg(t, 0.5, 0.72);
    if (brainFade > 0) {
      final glow = _seg(t, 0.25, 0.42) * (1 - _seg(t, 0.42, 0.6));
      final grow = 1 + 0.06 * _easeOut(_seg(t, 0.5, 0.72));
      canvas.save();
      canvas.scale(grow);
      final stroke = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = 0.014
        ..color = _brainColor.withValues(alpha: brainFade);
      if (glow > 0) {
        canvas.drawPath(
            _brainOutline,
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 0.05
              ..strokeJoin = StrokeJoin.round
              ..color = _brainColor.withValues(alpha: 0.18 * glow * brainFade));
      }
      canvas.drawPath(_partial(_brainOutline, draw), stroke);
      canvas.drawPath(_partial(_brainFolds, _seg(t, 0.12, 0.38)),
          stroke..strokeWidth = 0.009);
      canvas.restore();
    }

    // 2. Sparks burst out of the brain (0.3 - 0.52), then fly into a heart (0.52 - 0.78).
    final sparkFade = 1 - _seg(t, 0.8, 0.9);
    if (t > 0.28 && sparkFade > 0) {
      for (final sp in _sparks) {
        final b = _easeOut(_seg(t, 0.3 + sp.delay, 0.52 + sp.delay));
        final h = _easeInOut(_seg(t, 0.52 + sp.delay, 0.78));
        final pos = _sparkPos(sp, b, h);
        final prev = _sparkPos(sp, _easeOut(_seg(t - 0.03, 0.3 + sp.delay, 0.52 + sp.delay)),
            _easeInOut(_seg(t - 0.03, 0.52 + sp.delay, 0.78)));
        const color = _sparkColor;
        final a = sparkFade * (b > 0 ? 1.0 : 0.0);
        canvas.drawLine(
            prev,
            pos,
            Paint()
              ..strokeWidth = 0.012
              ..strokeCap = StrokeCap.round
              ..color = color.withValues(alpha: 0.5 * a));
        canvas.drawCircle(pos, 0.03, Paint()..color = color.withValues(alpha: 0.18 * a));
        canvas.drawCircle(pos, 0.018, Paint()..color = color.withValues(alpha: 0.5 * a));
        canvas.drawCircle(pos, 0.009, Paint()..color = Colors.white.withValues(alpha: a));
      }
    }

    // 3. A faint line-drawn heart appears where the sparks land (0.72 - 0.84),
    //    then pulls into the centre (0.84 - 0.92) and becomes one big spark (0.88 - 1.0).
    final outline = _seg(t, 0.72, 0.84);
    final pull = _easeInOut(_seg(t, 0.84, 0.92));
    if (outline > 0 && pull < 1) {
      canvas.save();
      canvas.scale(1 - 0.9 * pull);
      canvas.drawPath(
          _heart,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 0.008
            ..strokeJoin = StrokeJoin.round
            ..color = _heartColor.withValues(alpha: 0.45 * outline * (1 - pull)));
      canvas.restore();
    }

    final burst = _seg(t, 0.86, 1.0);
    if (burst > 0) {
      // Grows quickly, peaks, then softens as the app fades in.
      final grow = _easeOut(_seg(burst, 0, 0.45));
      final fade = 1 - _seg(burst, 0.55, 1.0) * 0.6;
      final r = 0.32 * grow;
      for (final layer in [(2.2, 0.06), (1.4, 0.12), (0.8, 0.25)]) {
        canvas.drawCircle(Offset.zero, r * layer.$1,
            Paint()..color = _sparkColor.withValues(alpha: layer.$2 * fade));
      }
      canvas.drawCircle(Offset.zero, r * 0.25,
          Paint()..color = Colors.white.withValues(alpha: 0.95 * fade));
      // Star rays: four long, four short, slowly turning.
      final ray = Paint()
        ..strokeCap = StrokeCap.round
        ..color = Colors.white.withValues(alpha: 0.85 * fade);
      for (var i = 0; i < 8; i++) {
        final ang = i * pi / 4 + burst * 0.4;
        final len = r * (i.isEven ? 1.7 : 0.9);
        ray.strokeWidth = i.isEven ? 0.012 : 0.008;
        canvas.drawLine(Offset(cos(ang), sin(ang)) * r * 0.2,
            Offset(cos(ang), sin(ang)) * len, ray);
      }
    }
  }

  Offset _sparkPos(_Spark sp, double b, double h) {
    final out = Offset.lerp(sp.start, sp.burst, b)!;
    if (h <= 0) return out;
    // Curve slightly on the way to the heart.
    final mid = Offset.lerp(sp.burst, sp.target, 0.5)! * 0.8;
    final p1 = Offset.lerp(out, mid, h)!;
    final p2 = Offset.lerp(mid, sp.target, h)!;
    return Offset.lerp(p1, p2, h)!;
  }

  Path _partial(Path path, double frac) {
    if (frac >= 1) return path;
    final out = Path();
    if (frac <= 0) return out;
    for (final m in path.computeMetrics()) {
      out.addPath(m.extractPath(0, m.length * frac), Offset.zero);
    }
    return out;
  }

  @override
  bool shouldRepaint(_SplashPainter old) => old.t != t;
}
