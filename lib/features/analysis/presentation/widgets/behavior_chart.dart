import 'package:flutter/material.dart';

class BehaviorChart extends StatelessWidget {
  const BehaviorChart({
    super.key,
    required this.interest,
    required this.toxicity,
    required this.trust,
  });

  final int interest;
  final int toxicity;
  final int trust;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _MetricBar(label: 'İlgi', value: interest, color: Colors.pinkAccent),
        const SizedBox(height: 12),
        _MetricBar(
          label: 'Toksisite',
          value: toxicity,
          color: Colors.redAccent,
        ),
        const SizedBox(height: 12),
        _MetricBar(label: 'Güven', value: trust, color: Colors.tealAccent),
      ],
    );
  }
}

class _MetricBar extends StatelessWidget {
  const _MetricBar({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: Theme.of(context).textTheme.labelLarge),
            Text('$value/100', style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: LinearProgressIndicator(
            value: value / 100,
            minHeight: 10,
            backgroundColor: Colors.white.withValues(alpha: 0.1),
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
      ],
    );
  }
}
