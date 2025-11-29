import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/routing/app_router.dart';
import '../../../shared/widgets/loading_overlay.dart';
import '../data/services/analysis_api_service.dart';

class FreeAnalysisLoadingScreen extends ConsumerStatefulWidget {
  const FreeAnalysisLoadingScreen({super.key});

  @override
  ConsumerState<FreeAnalysisLoadingScreen> createState() =>
      _FreeAnalysisLoadingScreenState();
}

class _FreeAnalysisLoadingScreenState
    extends ConsumerState<FreeAnalysisLoadingScreen> {
  final AnalysisApiService _service = AnalysisApiService();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startAnalysis());
  }

  Future<void> _startAnalysis() async {
    ref.read(lastAnalysisProvider.notifier).setLoading();
    final userSign = ref.read(userSignProvider);
    final partnerSign = ref.read(partnerSignProvider);
    final text = ref.read(selectedConversationTextProvider) ?? 'Screenshot';
    final result = await _service.analyzeFree(
      conversationSnippet: text,
      userSign: userSign,
      partnerSign: partnerSign,
      deviceId: 'mock-device',
    );
    ref.read(lastAnalysisProvider.notifier).setResult(result);
    if (!mounted) return;
    final isPremium = ref.read(isPremiumProvider);
    context.go(
      isPremium ? AppRoute.premiumResult.path : AppRoute.freeResult.path,
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: LoadingOverlay(
        messages: [
          'Yıldızlar hizalanıyor…',
          'Toksiklik taranıyor…',
          'Satır araları okunuyor…',
          'Auralar okunuyor…',
        ],
      ),
    );
  }
}
