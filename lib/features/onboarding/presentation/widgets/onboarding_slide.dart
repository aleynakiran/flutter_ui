import 'package:flutter/material.dart';

class OnboardingSlide extends StatelessWidget {
  const OnboardingSlide({
    required this.title,
    required this.caption,
    required this.illustration,
    super.key,
  });

  final String title;
  final String caption;
  final Widget illustration;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        const SizedBox(height: 32),
        Expanded(child: Center(child: illustration)),
        Text(
          title,
          style: textTheme.headlineMedium?.copyWith(letterSpacing: 1.5),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        Text(caption, style: textTheme.bodyLarge, textAlign: TextAlign.center),
        const SizedBox(height: 32),
      ],
    );
  }
}
