import 'package:flutter/material.dart';

class AppTextStyles {
  AppTextStyles._();

  // Headline
  static const TextStyle headlineLG = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 36 / 28,
    letterSpacing: -0.3,
  );

  static const TextStyle headlineSM = TextStyle(
    fontFamily: 'Plus Jakarta Sans',
    fontSize: 18,
    fontWeight: FontWeight.w700,
    height: 24 / 18,
    letterSpacing: -0.1,
  );

  // Title
  static const TextStyle titleMD = TextStyle(
    fontFamily: 'Be Vietnam Pro',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 22 / 16,
    letterSpacing: 0,
  );

  // Body
  static const TextStyle bodyLG = TextStyle(
    fontFamily: 'Be Vietnam Pro',
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 22 / 15,
    letterSpacing: 0,
  );

  static const TextStyle bodyMD = TextStyle(
    fontFamily: 'Be Vietnam Pro',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    letterSpacing: 0,
  );

  static const TextStyle bodySM = TextStyle(
    fontFamily: 'Be Vietnam Pro',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
    letterSpacing: 0.1,
  );

  // Label
  static const TextStyle labelLG = TextStyle(
    fontFamily: 'Be Vietnam Pro',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 20 / 14,
    letterSpacing: 0.1,
  );

  static const TextStyle labelMD = TextStyle(
    fontFamily: 'Be Vietnam Pro',
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    letterSpacing: 0.2,
  );

  static const TextStyle labelSM = TextStyle(
    fontFamily: 'Be Vietnam Pro',
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 14 / 12,
    letterSpacing: 0.2,
  );

  // Monospace
  static const TextStyle monoSM = TextStyle(
    fontFamily: 'Spline Sans Mono',
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 16 / 12,
    letterSpacing: 0,
  );
}
