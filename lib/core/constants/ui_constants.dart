import 'package:flutter/material.dart';

/// Central place for paddings, radii, durations and breakpoints.
class UIConstants {
  static const EdgeInsets pagePadding = EdgeInsets.symmetric(
    horizontal: 24,
    vertical: 16,
  );
  static const EdgeInsets sectionPadding = EdgeInsets.all(16);

  static const BorderRadius cardRadius = BorderRadius.all(Radius.circular(20));
  static const BorderRadius chipRadius = BorderRadius.all(Radius.circular(18));

  static const double glassBlurSigma = 18;
  static const double neonGlowBlur = 32;

  static const Duration fastAnimation = Duration(milliseconds: 250);
  static const Duration medAnimation = Duration(milliseconds: 500);

  static const List<String> zodiacSigns = [
    'Koç',
    'Boğa',
    'İkizler',
    'Yengeç',
    'Aslan',
    'Başak',
    'Terazi',
    'Akrep',
    'Yay',
    'Oğlak',
    'Kova',
    'Balık',
  ];
}
