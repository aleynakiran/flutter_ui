import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_providers.dart';
import '../../../shared/widgets/primary_button.dart';
import '../services/subscription_service.dart';

class PaywallBottomSheet extends ConsumerStatefulWidget {
  const PaywallBottomSheet({super.key});

  @override
  ConsumerState<PaywallBottomSheet> createState() => _PaywallBottomSheetState();
}

class _PaywallBottomSheetState extends ConsumerState<PaywallBottomSheet> {
  final SubscriptionService _service = SubscriptionService();
  bool _loading = false;

  Future<void> _startTrial() async {
    setState(() => _loading = true);
    final activated = await _service.startTrial();
    if (!mounted) return;
    setState(() => _loading = false);
    if (activated) {
      ref.read(isPremiumProvider.notifier).state = true;
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              height: 4,
              width: 44,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Text(
            'Gerçekleri Görmek İçin Kilidi Aç',
            style: textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            '3 Gün Ücretsiz Dene, Sonra Haftalık 59,99 TL',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          const _BenefitBullet(
            text: 'Tüm psikolojik analiz metinlerine sınırsız erişim',
          ),
          const _BenefitBullet(text: 'Detaylı burç & karakter profili'),
          const _BenefitBullet(text: 'İlişki nabzı grafikleri ve trendler'),
          const _BenefitBullet(text: 'Tüm cevap önerilerini eksiksiz gör'),
          const SizedBox(height: 24),
          PrimaryButton(
            label: _loading ? 'Aktifleştiriliyor…' : 'ÜCRETSİZ DENE',
            onPressed: _loading ? null : _startTrial,
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'İstediğin zaman iptal edebilirsin.',
              style: textTheme.bodySmall,
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

class _BenefitBullet extends StatelessWidget {
  const _BenefitBullet({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.pinkAccent),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
