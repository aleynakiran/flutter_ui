import 'package:flutter/material.dart';

import '../../../analysis/data/models/full_analysis_model.dart';

class RecentAnalysisCard extends StatelessWidget {
  const RecentAnalysisCard({
    super.key,
    required this.model,
    required this.onTap,
  });

  final FullAnalysisModel model;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    IconData moodIcon;
    Color iconColor;
    if (model.relationshipScore >= 70) {
      moodIcon = Icons.sentiment_satisfied_alt;
      iconColor = Colors.greenAccent;
    } else if (model.relationshipScore >= 40) {
      moodIcon = Icons.sentiment_neutral;
      iconColor = Colors.amberAccent;
    } else {
      moodIcon = Icons.sentiment_dissatisfied;
      iconColor = Colors.redAccent;
    }

    return InkWell(
      onTap: onTap,
      child: Container(
        width: 220,
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            colors: [
              Colors.white.withValues(alpha: 0.08),
              Colors.white.withValues(alpha: 0.02),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    model.header,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                Icon(moodIcon, color: iconColor),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '${model.relationshipScore}/100',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const Spacer(),
            Text(
              model.summary,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
