import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_providers.dart';
import '../../paywall/presentation/paywall_bottom_sheet.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(userNameProvider) ?? 'Text Aura Kullanıcısı';
    final sign = ref.watch(userSignProvider);
    final dob = ref.watch(userBirthDateProvider);
    final isPremium = ref.watch(isPremiumProvider);
    final notificationEnabled = ref.watch(notificationToggleProvider);
    final darkThemeEnabled = ref.watch(darkThemeToggleProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Profil & Ayarlar')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const CircleAvatar(radius: 28, child: Icon(Icons.person)),
            title: Text(name, style: Theme.of(context).textTheme.titleLarge),
            subtitle: Text(
              'Burcun: $sign\nDoğum tarihi: ${dob != null ? '${dob.day}.${dob.month}.${dob.year}' : 'Belirtilmedi'}',
            ),
          ),
          const Divider(height: 32),
          SwitchListTile.adaptive(
            title: const Text('Karanlık Tema'),
            subtitle: const Text('Text Aura deneyiminin temel modu'),
            value: darkThemeEnabled,
            onChanged: (value) =>
                ref.read(darkThemeToggleProvider.notifier).state = value,
          ),
          SwitchListTile.adaptive(
            title: const Text('Bildirimler'),
            subtitle: const Text('Analizlerin hazır olunca haber ver'),
            value: notificationEnabled,
            onChanged: (value) =>
                ref.read(notificationToggleProvider.notifier).state = value,
          ),
          const Divider(height: 32),
          ListTile(
            title: const Text('Abonelik Durumu'),
            subtitle: Text(
              isPremium ? 'Text Aura Premium – Aktif' : 'Text Aura Free',
            ),
            trailing: isPremium
                ? const Icon(Icons.verified, color: Colors.amber)
                : ElevatedButton(
                    onPressed: () => _openPaywall(context),
                    child: const Text('Premium’a Geç'),
                  ),
          ),
          if (isPremium)
            ListTile(
              title: const Text('Plan'),
              subtitle: const Text('Haftalık – 3 gün deneme'),
            ),
        ],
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
}
