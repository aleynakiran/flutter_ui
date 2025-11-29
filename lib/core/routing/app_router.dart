import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/analysis/presentation/free_analysis_loading_screen.dart';
import '../../features/analysis/presentation/free_analysis_result_screen.dart';
import '../../features/analysis/presentation/free_analysis_screen.dart';
import '../../features/analysis/presentation/premium_result_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';

enum AppRoute {
  onboarding('/onboarding'),
  home('/home'),
  freeAnalysis('/analysis/free'),
  analysisLoading('/analysis/loading'),
  freeResult('/analysis/result/free'),
  premiumResult('/analysis/result/premium'),
  profile('/profile');

  const AppRoute(this.path);
  final String path;
}

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoute.onboarding.path,
    routes: [
      GoRoute(
        name: AppRoute.onboarding.name,
        path: AppRoute.onboarding.path,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        name: AppRoute.home.name,
        path: AppRoute.home.path,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        name: AppRoute.freeAnalysis.name,
        path: AppRoute.freeAnalysis.path,
        builder: (context, state) => const FreeAnalysisScreen(),
      ),
      GoRoute(
        name: AppRoute.analysisLoading.name,
        path: AppRoute.analysisLoading.path,
        builder: (context, state) => const FreeAnalysisLoadingScreen(),
      ),
      GoRoute(
        name: AppRoute.freeResult.name,
        path: AppRoute.freeResult.path,
        builder: (context, state) => const FreeAnalysisResultScreen(),
      ),
      GoRoute(
        name: AppRoute.premiumResult.name,
        path: AppRoute.premiumResult.path,
        builder: (context, state) => const PremiumResultScreen(),
      ),
      GoRoute(
        name: AppRoute.profile.name,
        path: AppRoute.profile.path,
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );
});
