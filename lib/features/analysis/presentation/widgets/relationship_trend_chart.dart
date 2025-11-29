import 'package:flutter/material.dart';

class RelationshipTrendChart extends StatelessWidget {
  const RelationshipTrendChart({super.key, required this.points});

  final List<int> points;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white.withValues(alpha: 0.04),
      ),
      height: 160,
      child: CustomPaint(painter: _TrendPainter(points: points)),
    );
  }
}

class _TrendPainter extends CustomPainter {
  _TrendPainter({required this.points});

  final List<int> points;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty) return;
    final stepX = size.width / (points.length - 1);
    final minY = points.reduce((a, b) => a < b ? a : b).toDouble();
    final maxY = points.reduce((a, b) => a > b ? a : b).toDouble();
    final range = (maxY - minY).clamp(1, double.infinity);

    Offset pointAt(int index) {
      final x = stepX * index;
      final normalized = (points[index] - minY) / range;
      final y = size.height - normalized * size.height;
      return Offset(x, y);
    }

    final path = Path()..moveTo(0, pointAt(0).dy);
    final fillPath = Path()..moveTo(0, size.height);
    for (var i = 0; i < points.length; i++) {
      final offset = pointAt(i);
      path.lineTo(offset.dx, offset.dy);
      fillPath.lineTo(offset.dx, offset.dy);
    }
    fillPath.lineTo(size.width, size.height);

    final strokePaint = Paint()
      ..color = const Color(0xFFFF00FF)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;
    canvas.drawPath(path, strokePaint);

    final fillPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0x33FF00FF), Color(0x00000000)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;
    canvas.drawPath(fillPath, fillPaint);
  }

  @override
  bool shouldRepaint(covariant _TrendPainter oldDelegate) =>
      oldDelegate.points != points;
}
