import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/number_formatter.dart';
import '../../../data/models/counter_model.dart';

class CircularProgressCounter extends StatefulWidget {
  const CircularProgressCounter({
    super.key,
    required this.counter,
    required this.onTap,
    required this.languageCode,
  });

  final CounterModel counter;
  final VoidCallback onTap;
  final String languageCode;

  @override
  State<CircularProgressCounter> createState() =>
      _CircularProgressCounterState();
}

class _CircularProgressCounterState extends State<CircularProgressCounter>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 160),
    );
    _scale = Tween<double>(begin: 1.0, end: 1.045).animate(
      CurvedAnimation(parent: _pulse, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant CircularProgressCounter old) {
    super.didUpdateWidget(old);
    if (old.counter.count != widget.counter.count) {
      _pulse.forward(from: 0).then((_) => _pulse.reverse());
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.shortestSide * 0.74;
    final stroke = size * 0.065;
    final c = widget.counter;
    final lang = widget.languageCode;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        _pulse.forward(from: 0).then((_) => _pulse.reverse());
        widget.onTap();
      },
      child: ScaleTransition(
        scale: _scale,
        child: SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: _RingPainter(
              progress: c.progress,
              stroke: stroke,
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Laps badge
                  if (c.hasLimit && c.laps > 0) ...[
                    _LapBadge(laps: c.laps, lang: lang),
                    const SizedBox(height: 6),
                  ],
                  // Arabic text
                  if (c.arabicText.isNotEmpty)
                    Text(
                      c.arabicText,
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: const TextStyle(
                        fontFamily: 'Scheherazade',
                        fontSize: 20,
                        color: AppColors.gold400,
                        height: 1.5,
                      ),
                    ),
                  const SizedBox(height: 4),
                  // Big count
                  Text(
                    localiseNumber(c.lapCount, lang),
                    style: TextStyle(
                      fontSize: size * 0.20,
                      fontWeight: FontWeight.w900,
                      color: AppColors.onDark,
                      height: 1.0,
                    ),
                  ),
                  if (c.hasLimit)
                    Text(
                      '/ ${localiseNumber(c.lapLimit, lang)}',
                      style: TextStyle(
                        fontSize: size * 0.07,
                        color: AppColors.emerald400,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Lap badge ────────────────────────────────────────────────────────────────
class _LapBadge extends StatelessWidget {
  const _LapBadge({required this.laps, required this.lang});
  final int laps;
  final String lang;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
        decoration: BoxDecoration(
          color: AppColors.gold400.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.gold400.withValues(alpha: 0.45),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.repeat_rounded, size: 12, color: AppColors.gold400),
            const SizedBox(width: 4),
            Text(
              localiseNumber(laps, lang),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.gold400,
              ),
            ),
          ],
        ),
      );
}

// ── Ring painter ─────────────────────────────────────────────────────────────
class _RingPainter extends CustomPainter {
  const _RingPainter({required this.progress, required this.stroke});
  final double progress;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - stroke) / 2;
    const start = -math.pi / 2;

    // Track
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = AppColors.surface3
        ..strokeWidth = stroke
        ..style = PaintingStyle.stroke,
    );

    if (progress <= 0) return;

    final sweep = 2 * math.pi * progress.clamp(0.0, 1.0);

    // Glow
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      start,
      sweep,
      false,
      Paint()
        ..color = AppColors.emerald400.withValues(alpha: 0.28)
        ..strokeWidth = stroke + 12
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
    );

    // Gradient arc
    final shader = SweepGradient(
      startAngle: start,
      endAngle: start + 2 * math.pi,
      colors: const [
        AppColors.emerald500,
        AppColors.emerald400,
        AppColors.emerald500,
      ],
    ).createShader(Rect.fromCircle(center: center, radius: radius));

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      start,
      sweep,
      false,
      Paint()
        ..shader = shader
        ..strokeWidth = stroke
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    // Gold tip dot
    final tipAngle = start + sweep;
    canvas.drawCircle(
      Offset(
        center.dx + radius * math.cos(tipAngle),
        center.dy + radius * math.sin(tipAngle),
      ),
      stroke * 0.55,
      Paint()..color = AppColors.gold400,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) => old.progress != progress;
}
