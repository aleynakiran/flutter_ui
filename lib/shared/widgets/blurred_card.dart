import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/constants/ui_constants.dart';

class BlurredCard extends StatelessWidget {
  const BlurredCard({
    super.key,
    required this.child,
    this.padding = UIConstants.sectionPadding,
    this.onTap,
  });

  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      decoration: BoxDecoration(
        borderRadius: UIConstants.cardRadius,
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        gradient: LinearGradient(
          colors: [
            Colors.white.withValues(alpha: 0.04),
            Colors.white.withValues(alpha: 0.02),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.45),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: UIConstants.cardRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: UIConstants.glassBlurSigma,
            sigmaY: UIConstants.glassBlurSigma,
          ),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );

    if (onTap == null) return card;
    return InkWell(
      borderRadius: UIConstants.cardRadius,
      onTap: onTap,
      child: card,
    );
  }
}
