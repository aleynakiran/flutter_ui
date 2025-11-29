import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/ui_constants.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/routing/app_router.dart';
import '../../../shared/widgets/pill_chip.dart';
import '../../../shared/widgets/primary_button.dart';
import 'widgets/onboarding_slide.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  DateTime? _birthDate;
  String? _userSign;
  String? _name;
  bool _galleryPermission = false;
  bool _notificationPermission = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final initial = DateTime(now.year - 20);
    final picked = await showDatePicker(
      context: context,
      initialDate: _birthDate ?? initial,
      firstDate: DateTime(1950),
      lastDate: now,
      builder: (context, child) {
        return Theme(data: Theme.of(context), child: child!);
      },
    );
    if (picked != null) {
      setState(() => _birthDate = picked);
    }
  }

  void _completeOnboarding() {
    if (_birthDate == null || _userSign == null) return;
    ref.read(userBirthDateProvider.notifier).state = _birthDate;
    ref.read(userSignProvider.notifier).state = _userSign!;
    ref.read(userNameProvider.notifier).state = _name;
    ref.read(onboardingCompletedProvider.notifier).state = true;
    if (context.mounted) {
      context.go(AppRoute.home.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF06000E), Color(0xFF140024)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: UIConstants.pagePadding,
        child: SafeArea(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Text Aura',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  TextButton(
                    onPressed: () => context.go(AppRoute.home.path),
                    child: const Text('Atla'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: PageView(
                        controller: _pageController,
                        onPageChanged: (index) =>
                            setState(() => _currentPage = index),
                        children: const [
                          OnboardingSlide(
                            title: 'Mesajlarını Çöz',
                            caption:
                                'Mesajların alt metnini, gizli niyetleri ve duyguları çözüyoruz.',
                            illustration: _SlideIllustration(
                              icon: Icons.chat_bubble_outline,
                            ),
                          ),
                          OnboardingSlide(
                            title: 'Burç Uyumuna Bak',
                            caption:
                                'Senin burcun + partnerinin burcu = analize ekstra derinlik.',
                            illustration: _SlideIllustration(
                              icon: Icons.auto_awesome,
                            ),
                          ),
                          OnboardingSlide(
                            title: 'Taktik Al',
                            caption:
                                'Ne yazacağını bilemediğinde, hazır cevaplar yanımda.',
                            illustration: _SlideIllustration(
                              icon: Icons.tips_and_updates_rounded,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(3, (index) {
                        final active = index == _currentPage;
                        return AnimatedContainer(
                          duration: UIConstants.fastAnimation,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          height: 6,
                          width: active ? 32 : 10,
                          decoration: BoxDecoration(
                            color: active
                                ? colors.secondary
                                : colors.outlineVariant,
                            borderRadius: BorderRadius.circular(12),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 24),
                    AnimatedCrossFade(
                      duration: UIConstants.medAnimation,
                      crossFadeState: _currentPage == 2
                          ? CrossFadeState.showSecond
                          : CrossFadeState.showFirst,
                      firstChild: PrimaryButton(
                        label: 'Devam',
                        onPressed: () {
                          _pageController.nextPage(
                            duration: UIConstants.medAnimation,
                            curve: Curves.easeInOut,
                          );
                        },
                      ),
                      secondChild: _buildDetailsForm(colors),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailsForm(ColorScheme colors) {
    final dateText = _birthDate == null
        ? 'Doğum tarihini seç'
        : '${_birthDate!.day}.${_birthDate!.month}.${_birthDate!.year}';
    final ready = _birthDate != null && _userSign != null && _galleryPermission;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Sen kimsin?', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: _pickBirthDate,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: colors.outlineVariant),
            ),
            child: Row(
              children: [
                Icon(Icons.calendar_today_rounded, color: colors.secondary),
                const SizedBox(width: 12),
                Text(dateText),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          decoration: const InputDecoration(labelText: 'Adın (opsiyonel)'),
          onChanged: (value) => _name = value,
        ),
        const SizedBox(height: 16),
        Text('Burcun', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: UIConstants.zodiacSigns
              .map(
                (sign) => PillChip(
                  label: sign,
                  selected: _userSign == sign,
                  onTap: () => setState(() => _userSign = sign),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),
        SwitchListTile.adaptive(
          value: _galleryPermission,
          onChanged: (value) => setState(() => _galleryPermission = value),
          title: const Text('Galeri erişimine izin ver'),
          subtitle: const Text(
            'Ekran görüntülerini yükleyebilmemiz için gerekli',
          ),
        ),
        SwitchListTile.adaptive(
          value: _notificationPermission,
          onChanged: (value) => setState(() => _notificationPermission = value),
          title: const Text('Bildirim gönderebilirim'),
          subtitle: const Text('Analizlerin hazır olunca haber vereyim'),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: 'Başla',
          onPressed: ready ? _completeOnboarding : null,
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

class _SlideIllustration extends StatelessWidget {
  const _SlideIllustration({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      height: 220,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const SweepGradient(
          colors: [
            Color(0xFFFF00FF),
            Color(0xFF4A0072),
            Color(0xFF4A0072),
            Color(0xFFFF00FF),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF00FF).withValues(alpha: 0.3),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Center(child: Icon(icon, size: 72, color: Colors.white)),
    );
  }
}
