import 'dart:math' as math;

import 'package:flutter/material.dart';

class RelationshipScoreGauge extends StatelessWidget {
  const RelationshipScoreGauge({super.key, required this.score});

  final int score;

  Color _scoreColor(ColorScheme scheme) {
    if (score >= 70) return Colors.greenAccent;
    if (score >= 40) return Colors.amberAccent;
    return scheme.error;
  }

  String _scoreLabel() {
    if (score >= 70) return 'Umut Var';
    if (score >= 40) return 'Karışık';
    return 'Riskli';
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      children: [
        SizedBox(
          height: 220,
          width: 220,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: score / 100),
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOutCubic,
            builder: (context, value, child) {
              return CustomPaint(
                painter: _GaugePainter(
                  progress: value,
                  color: _scoreColor(colors),
                  background: colors.surfaceContainerHigh,
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$score',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _scoreLabel(),
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Relationship Score',
          style: Theme.of(context).textTheme.labelLarge,
        ),
      ],
    );
  }
}

class _GaugePainter extends CustomPainter {
  _GaugePainter({
    required this.progress,
    required this.color,
    required this.background,
  });

  final double progress;
  final Color color;
  final Color background;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 12;
    final startAngle = -math.pi * 0.75;
    final sweepAngle = math.pi * 1.5;

    final bgPaint = Paint()
      ..color = background
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      bgPaint,
    );

    final gradient = SweepGradient(
      colors: [color, const Color(0xFFFF00FF), color],
      startAngle: startAngle,
      endAngle: startAngle + sweepAngle,
    );
    final fgPaint = Paint()
      ..shader = gradient.createShader(
        Rect.fromCircle(center: center, radius: radius),
      )
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle * progress,
      false,
      fgPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _GaugePainter oldDelegate) =>
      oldDelegate.progress != progress;
}
