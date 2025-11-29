import 'package:flutter/material.dart';

class TextAuraColors {
  static const Color nearBlack = Color(0xFF05010A);
  static const Color deepPurple = Color(0xFF4A0072);
  static const Color neonPink = Color(0xFFFF00FF);
  static const Color softCyan = Color(0xFF35F5FF);
  static const Color lavender = Color(0xFFB388FF);
  static const Color dangerRed = Color(0xFFFF5470);
}

final ColorScheme textAuraDarkScheme =
    ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: TextAuraColors.deepPurple,
    ).copyWith(
      primary: TextAuraColors.deepPurple,
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFF6D0AA8),
      onPrimaryContainer: Colors.white,
      secondary: TextAuraColors.neonPink,
      onSecondary: Colors.white,
      secondaryContainer: const Color(0xFF550050),
      onSecondaryContainer: Colors.white,
      tertiary: TextAuraColors.softCyan,
      onTertiary: Colors.black,
      tertiaryContainer: const Color(0xFF0E3A45),
      onTertiaryContainer: Colors.white,
      error: TextAuraColors.dangerRed,
      onError: Colors.white,
      errorContainer: const Color(0xFF7A1B2E),
      onErrorContainer: Colors.white,
      surface: TextAuraColors.nearBlack,
      onSurface: Colors.white,
      surfaceTint: TextAuraColors.deepPurple,
      surfaceDim: const Color(0xFF030106),
      surfaceBright: const Color(0xFF1B1024),
      surfaceContainerHighest: const Color(0xFF1C0827),
      surfaceContainerHigh: const Color(0xFF14061E),
      surfaceContainer: const Color(0xFF0D0414),
      surfaceContainerLow: const Color(0xFF08010F),
      surfaceContainerLowest: const Color(0xFF000000),
      outline: const Color(0xFF774F91),
      outlineVariant: const Color(0xFF2F1C3A),
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: const Color(0xFFE5C5FF),
      onInverseSurface: Colors.black,
      inversePrimary: TextAuraColors.neonPink,
    );
