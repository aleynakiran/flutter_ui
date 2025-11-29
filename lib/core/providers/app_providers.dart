import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/analysis/data/models/full_analysis_model.dart';

final onboardingCompletedProvider = StateProvider<bool>((ref) => false);
final isPremiumProvider = StateProvider<bool>((ref) => false);
final userNameProvider = StateProvider<String?>((ref) => null);
final userBirthDateProvider = StateProvider<DateTime?>((ref) => null);
final userSignProvider = StateProvider<String>((ref) => 'Koç');
final partnerSignProvider = StateProvider<String>((ref) => 'Yay');
final selectedConversationTextProvider = StateProvider<String?>((ref) => null);

final recentAnalysesProvider = StateProvider<List<FullAnalysisModel>>(
  (ref) => [],
);

class MockAnalysisNotifier
    extends StateNotifier<AsyncValue<FullAnalysisModel?>> {
  MockAnalysisNotifier() : super(const AsyncData(null));

  void setLoading() {
    state = const AsyncLoading();
  }

  void setResult(FullAnalysisModel model) {
    state = AsyncData(model);
  }
}

final lastAnalysisProvider =
    StateNotifierProvider<MockAnalysisNotifier, AsyncValue<FullAnalysisModel?>>(
      (ref) => MockAnalysisNotifier(),
    );

final notificationToggleProvider = StateProvider<bool>((ref) => true);
final darkThemeToggleProvider = StateProvider<bool>((ref) => true);
