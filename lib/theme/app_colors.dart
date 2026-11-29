import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static bool useDarkMode = false;

  static const Color sageGreen = Color(0xFF58B5FF);
  static const Color forestGreen = Color(0xFF1877F2);
  static const Color softCream = Color(0xFFF4F8FF);
  static const Color warmBeige = Color(0xFFD9E6F8);
  static const Color darkText = Color(0xFF142640);
  static const Color softWhite = Color(0xFFFFFFFF);
  static const Color peach = Color(0xFFFF8757);
  static const Color butterYellow = Color(0xFFFFC92F);
  static const Color dustyRose = Color(0xFFF06F93);
  static const Color dustyBlue = Color(0xFF4C8FF2);
  static const Color softLilac = Color(0xFF9B72F2);
  static const Color skyBlue = Color(0xFF36B7F7);
  static const Color deepBlue = Color(0xFF1559C7);

  static const List<Color> learningAccents = [
    dustyBlue,
    peach,
    butterYellow,
    dustyRose,
    softLilac,
    sageGreen,
  ];

  // Deep blue keeps success states distinct from the colorful lesson accents.
  static const Color sageForest = Color(0xFF244E86);

  static const Color primary = forestGreen;
  static Color get primaryLight =>
      useDarkMode ? const Color(0xFF28466C) : warmBeige;
  static Color get primaryDark =>
      useDarkMode ? const Color(0xFF246FE0) : const Color(0xFF123366);

  static Color get background =>
      useDarkMode ? const Color(0xFF101B30) : softCream;
  static Color get surface => useDarkMode ? const Color(0xFF1A2B46) : softWhite;

  static Color get textPrimary =>
      useDarkMode ? const Color(0xFFF4F7FF) : darkText;
  static Color get textSecondary =>
      useDarkMode ? const Color(0xFFBDCAE0) : const Color(0xFF5A6E8C);

  static const Color success = Color(0xFF278FE3);
  static const Color warning = Color(0xFFE08A1E);
  static const Color error = Color(0xFFB23E45);

  static Color get border => useDarkMode ? const Color(0xFF354D6D) : warmBeige;

  static Color learningAccentFor(String materialNumber) {
    final number = int.tryParse(materialNumber);
    if (number == null || number < 1) {
      return sageGreen;
    }
    return learningAccents[(number - 1) % learningAccents.length];
  }

  static Color softTint(Color color, {double opacity = 0.12}) {
    return Color.alphaBlend(color.withValues(alpha: opacity), surface);
  }
}
