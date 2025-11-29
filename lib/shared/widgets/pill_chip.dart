import 'package:flutter/material.dart';

class PillChip extends StatelessWidget {
  const PillChip({
    required this.label,
    this.selected = false,
    this.onTap,
    this.icon,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final decoration = BoxDecoration(
      borderRadius: BorderRadius.circular(30),
      border: Border.all(
        color: selected ? colors.secondary : colors.outlineVariant,
      ),
      gradient: selected
          ? LinearGradient(
              colors: [
                colors.secondary.withValues(alpha: 0.22),
                colors.primary.withValues(alpha: 0.12),
              ],
            )
          : null,
    );

    final child = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16, color: colors.onSurface),
            const SizedBox(width: 8),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: colors.onSurface,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );

    if (onTap == null) {
      return DecoratedBox(decoration: decoration, child: child);
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: DecoratedBox(decoration: decoration, child: child),
    );
  }
}
