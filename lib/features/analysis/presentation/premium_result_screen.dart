import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/ui_constants.dart';
import '../../../core/providers/app_providers.dart';
import '../../../shared/widgets/blurred_card.dart';
import 'widgets/behavior_chart.dart';
import 'widgets/relationship_trend_chart.dart';
import 'widgets/score_gauge.dart';
import 'widgets/suggested_reply_card.dart';

class PremiumResultScreen extends ConsumerWidget {
  const PremiumResultScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final model = ref.watch(lastAnalysisProvider).value;
    if (model == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Premium Analiz')),
      body: SingleChildScrollView(
        padding: UIConstants.pagePadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: RelationshipScoreGauge(score: model.relationshipScore),
            ),
            const SizedBox(height: 16),
            Text(
              model.header,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            Text(model.summary, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 24),
            BehaviorChart(
              interest: model.interestLevel,
              toxicity: model.toxicityLevel,
              trust: model.trustLevel,
            ),
            const SizedBox(height: 24),
            Text(
              'Psikolojik Analiz',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            BlurredCard(child: Text(model.analysisText)),
            const SizedBox(height: 16),
            Text(
              'Gelecek Tahmini',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            BlurredCard(
              child: const Text(
                'Enerji dalgalı ama doğru iletişimle 2 hafta içinde dengelenebilir.',
              ),
            ),
            const SizedBox(height: 24),
            if (model.behaviorChange != null)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: Colors.orangeAccent.withValues(alpha: 0.15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Davranış Değişimi Tespit Edildi',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(model.behaviorComment ?? ''),
                  ],
                ),
              )
            else
              Text(
                'Son mesajlarında belirgin bir davranış değişimi görülmedi.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            const SizedBox(height: 24),
            Text(
              'Karakter Aurası',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: const [
                _AuraChip(label: 'Kıskançlık', value: 'Orta'),
                _AuraChip(label: 'Empati', value: 'Yüksek'),
                _AuraChip(label: 'Dominance', value: 'Düşük'),
                _AuraChip(label: 'Romantizm', value: 'Dalgalı'),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'İlişki Trendin',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            RelationshipTrendChart(points: const [65, 60, 70, 57]),
            const SizedBox(height: 24),
            Text(
              'Hazır Cevaplar',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Column(
              children: [
                for (final reply in model.suggestedReplies) ...[
                  SizedBox(
                    height: 140,
                    child: SuggestedReplyCard(
                      style: reply.style,
                      text: reply.text,
                      locked: false,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _AuraChip extends StatelessWidget {
  const _AuraChip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(width: 8),
          Text(value, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
