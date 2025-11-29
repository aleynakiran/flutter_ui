import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/ui_constants.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/routing/app_router.dart';
import '../../../shared/widgets/blurred_card.dart';
import '../../../shared/widgets/pill_chip.dart';
import '../../../shared/widgets/primary_button.dart';

class FreeAnalysisScreen extends ConsumerWidget {
  const FreeAnalysisScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final conversation = ref.watch(selectedConversationTextProvider);
    final userSign = ref.watch(userSignProvider);
    final partnerSign = ref.watch(partnerSignProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Mesaj Analizi')),
      body: SingleChildScrollView(
        padding: UIConstants.pagePadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Gönderim', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            BlurredCard(
              child: conversation == null
                  ? Row(
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.white.withValues(alpha: 0.05),
                          ),
                          child: const Icon(Icons.image_outlined),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            'Seçilen görüntü hazır.\\nDetayları premium analize taşıyacağım.',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    )
                  : SizedBox(
                      width: double.infinity,
                      child: Text(
                        conversation,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
            ),
            const SizedBox(height: 24),
            Text(
              'Burç ayarların',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: UIConstants.zodiacSigns
                  .map(
                    (sign) => PillChip(
                      label: sign,
                      selected: partnerSign == sign,
                      onTap: () =>
                          ref.read(partnerSignProvider.notifier).state = sign,
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 24),
            BlurredCard(
              child: Row(
                children: [
                  Chip(label: Text('Sen: $userSign')),
                  const SizedBox(width: 12),
                  Chip(label: Text('Partner: $partnerSign')),
                ],
              ),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'Analiz Et',
              onPressed: () => context.push(AppRoute.analysisLoading.path),
              leading: const Icon(Icons.auto_graph_rounded),
            ),
          ],
        ),
      ),
    );
  }
}
