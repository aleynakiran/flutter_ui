import 'package:flutter/material.dart';

import '../../../../shared/utils/copy_to_clipboard.dart';
import '../../../../shared/widgets/locked_blur_section.dart';

class SuggestedReplyCard extends StatelessWidget {
  const SuggestedReplyCard({
    super.key,
    required this.style,
    required this.text,
    required this.locked,
  });

  final String style;
  final String text;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    if (locked) {
      return LockedBlurSection(
        title: '$style cevap kilitli',
        subtitle: 'Premiüm açınca tüm cevapları kopyalayabilirsin',
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white.withValues(alpha: 0.04),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Chip(label: Text(style)),
          const SizedBox(height: 12),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: IconButton(
              onPressed: () => copyToClipboard(context, text),
              icon: const Icon(Icons.copy_rounded),
            ),
          ),
        ],
      ),
    );
  }
}
