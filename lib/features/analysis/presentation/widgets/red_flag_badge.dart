import 'package:flutter/material.dart';

class RedFlagBadge extends StatelessWidget {
  const RedFlagBadge({super.key, required this.count, this.onTap});

  final int count;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: colors.error.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: colors.error),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🚩', style: TextStyle(fontSize: 18)),
            const SizedBox(width: 6),
            Text('$count'),
          ],
        ),
      ),
    );
  }
}
