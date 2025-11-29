import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/ui_constants.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/routing/app_router.dart';
import '../../../shared/widgets/blurred_card.dart';
import '../../../shared/widgets/pill_chip.dart';
import '../../../shared/widgets/primary_button.dart';
import '../home_mocks.dart';
import 'widgets/glowing_cta_button.dart';
import 'widgets/recent_analysis_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final partnerSign = ref.watch(partnerSignProvider);
    final recent = ref.watch(recentAnalysesProvider);
    final data = recent.isEmpty ? HomeMocks.recentAnalyses : recent;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF05010A), Color(0xFF140026)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: UIConstants.pagePadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Text Aura',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Mesajlarının Aurasını Oku',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () => context.push(AppRoute.profile.path),
                      icon: const Icon(Icons.person_outline_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Hero(
                  tag: 'analysis_cta',
                  child: GlowingCtaButton(
                    label: 'Ekran Görüntüsü Yükle',
                    subtitle:
                        'Whatsapp, Instagram veya iMessage ekran görüntüsü seç',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Örnek ekran görüntüsü seçildi.'),
                        ),
                      );
                      ref
                              .read(selectedConversationTextProvider.notifier)
                              .state =
                          null;
                      context.push(AppRoute.freeAnalysis.path);
                    },
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => _openPasteSheet(context, ref),
                    child: const Text('Metni Yapıştır'),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Partnerin Burcu Ne?',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: UIConstants.zodiacSigns
                      .map(
                        (sign) => PillChip(
                          label: sign,
                          selected: partnerSign == sign,
                          onTap: () =>
                              ref.read(partnerSignProvider.notifier).state =
                                  sign,
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 16),
                BlurredCard(
                  child: Row(
                    children: [
                      const Icon(Icons.favorite, color: Colors.pinkAccent),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Son analizlerine göre ilişki nabzın: ${data.first.relationshipScore}/100',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Son Analizler',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Tümünü gör'),
                    ),
                  ],
                ),
                SizedBox(
                  height: 220,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: data.length,
                    separatorBuilder: (context, _) => const SizedBox(width: 16),
                    itemBuilder: (context, index) {
                      final model = data[index];
                      return RecentAnalysisCard(
                        model: model,
                        onTap: () {
                          ref
                              .read(lastAnalysisProvider.notifier)
                              .setResult(model);
                          context.push(AppRoute.freeResult.path);
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(height: 32),
                PrimaryButton(
                  label: 'Premium Analizi Keşfet',
                  onPressed: () => context.push(AppRoute.premiumResult.path),
                  leading: const Icon(Icons.stars_rounded),
                ),
                const SizedBox(height: 24),
                Text(
                  'Text Aura Pro ile',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  'Psikolojik analizler, astro yorumlar, kilitli cevaplar ve daha fazlası.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openPasteSheet(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController(
      text: ref.read(selectedConversationTextProvider),
    );
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
            top: 24,
            left: 24,
            right: 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Metni Yapıştır',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                maxLines: 6,
                decoration: const InputDecoration(
                  hintText: 'Konuşma metnini buraya yapıştır',
                ),
              ),
              const SizedBox(height: 16),
              PrimaryButton(
                label: 'Analize Gönder',
                onPressed: () => Navigator.of(context).pop(controller.text),
              ),
            ],
          ),
        );
      },
    );

    if (result != null && result.trim().isNotEmpty) {
      ref.read(selectedConversationTextProvider.notifier).state = result.trim();
      if (context.mounted) {
        context.push(AppRoute.freeAnalysis.path);
      }
    }
  }
}
