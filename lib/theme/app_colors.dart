import 'package:flutter/painting.dart';

/// "Midnight + Sky + Amber" palette — see the design spec.
abstract final class AppColors {
  static const background = Color(0xFF061732);
  static const surface = Color(0xFF0B2447);
  static const surfaceHigh = Color(0xFF12305C);
  static const border = Color(0xFF1E3A5F);
  static const textPrimary = Color(0xFFF1F5F9);
  static const textMuted = Color(0xFF94A3B8);
  static const accent = Color(0xFF38BDF8);
  static const accentStrong = Color(0xFF0EA5E9);
  static const onAccent = Color(0xFF061732);
  static const highlight = Color(0xFFFBBF24);
  static const heroGradient = LinearGradient(
    colors: [Color(0xFF38BDF8), Color(0xFF818CF8)],
  );
}
