import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/ui_constants.dart';
import '../../../core/providers/app_providers.dart';
import '../../../shared/widgets/locked_blur_section.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../paywall/presentation/paywall_bottom_sheet.dart';
import 'widgets/behavior_chart.dart';
import 'widgets/red_flag_badge.dart';
import 'widgets/score_gauge.dart';
import 'widgets/suggested_reply_card.dart';

class FreeAnalysisResultScreen extends ConsumerWidget {
  const FreeAnalysisResultScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final analysisAsync = ref.watch(lastAnalysisProvider);
    final model = analysisAsync.value;

    if (model == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Analiz Sonucu'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: RedFlagBadge(
              count: model.redFlags.length,
              onTap: () => _showFlags(context, 'Red Flags', model.redFlags),
            ),
          ),
        ],
      ),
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
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(model.summary, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 24),
            BehaviorChart(
              interest: model.interestLevel,
              toxicity: model.toxicityLevel,
              trust: model.trustLevel,
            ),
            const SizedBox(height: 24),
            if (model.funFact != null)
              Text(
                'Astro Notu: ${model.funFact}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            const SizedBox(height: 24),
            LockedBlurSection(
              title: 'Psikolojik Analiz',
              subtitle: 'Kilidi aç, satır aralarını detaylıca oku.',
              onTap: () => _openPaywall(context),
            ),
            const SizedBox(height: 16),
            LockedBlurSection(
              title: 'Gelecek Tahmini',
              subtitle:
                  'Konuşmanın nereye gideceğini görmek için Text Aura Pro',
              onTap: () => _openPaywall(context),
            ),
            const SizedBox(height: 24),
            Text(
              'Hazır Cevaplar',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 1,
              childAspectRatio: 1.8,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: List.generate(model.suggestedReplies.length, (index) {
                final reply = model.suggestedReplies[index];
                final locked = index > 0; // free users only see one fully
                return SuggestedReplyCard(
                  style: reply.style,
                  text: reply.text,
                  locked: locked,
                );
              }),
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: 'Kilidi Aç ve Daha Fazlasını Gör',
              onPressed: () => _openPaywall(context),
              leading: const Icon(Icons.lock_open_rounded),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  void _openPaywall(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const PaywallBottomSheet(),
    );
  }

  void _showFlags(BuildContext context, String title, List<String> flags) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            for (final flag in flags) ...[
              ListTile(leading: const Text('🚩'), title: Text(flag)),
            ],
          ],
        ),
      ),
    );
  }
}
