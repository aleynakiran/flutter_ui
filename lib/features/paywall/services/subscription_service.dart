import 'dart:async';

/// Stub service. Later can be wired to RevenueCat / StoreKit.
class SubscriptionService {
  Future<bool> startTrial() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return true; // pretend subscription activated
  }
}
