import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class IslamicBackground extends StatelessWidget {
  const IslamicBackground({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Stack(
        fit: StackFit.expand,
        children: [
          RepaintBoundary(child: CustomPaint(painter: _GeoPainter())),
          child,
        ],
      );
}

class _GeoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.emerald800.withValues(alpha: 0.08)
      ..strokeWidth = 0.7
      ..style = PaintingStyle.stroke;
    const step = 90.0;
    for (var x = 0.0; x < size.width + step; x += step) {
      for (var y = 0.0; y < size.height + step; y += step) {
        _star(canvas, Offset(x, y), 32, paint);
      }
    }
  }

  void _star(Canvas canvas, Offset c, double r, Paint p) {
    final path = Path();
    final inner = r * 0.42;
    for (var i = 0; i < 8; i++) {
      final o = math.pi / 4 * i - math.pi / 2;
      final iv = o + math.pi / 8;
      final ox = c.dx + r * math.cos(o);
      final oy = c.dy + r * math.sin(o);
      final ix = c.dx + inner * math.cos(iv);
      final iy = c.dy + inner * math.sin(iv);
      if (i == 0) {
        path.moveTo(ox, oy);
      } else {
        path.lineTo(ox, oy);
      }
      path.lineTo(ix, iy);
    }
    path.close();
    canvas.drawPath(path, p);
  }

  @override
  bool shouldRepaint(_) => false;
}
