import 'package:flutter/material.dart';

class AppColors {
  // Primary palette - bright & child-friendly
  static const Color primary = Color(0xFFFF6B6B);
  static const Color primaryLight = Color(0xFFFF8E8E);
  static const Color secondary = Color(0xFF4ECDC4);
  static const Color secondaryLight = Color(0xFF7EDDD6);
  static const Color accent = Color(0xFFFFE66D);
  static const Color accentDark = Color(0xFFFFD93D);

  // Background colors
  static const Color bgPrimary = Color(0xFFFFF5E4);
  static const Color bgCard = Color(0xFFFFFFFF);

  // Animal theme colors
  static const Color catColor = Color(0xFFFFBE76);
  static const Color dogColor = Color(0xFF82CCDD);
  static const Color fishColor = Color(0xFFB8E994);
  static const Color birdColor = Color(0xFFDDA0DD);

  // Button colors
  static const Color buttonGreen = Color(0xFF2ECC71);
  static const Color buttonBlue = Color(0xFF3498DB);
  static const Color buttonPurple = Color(0xFF9B59B6);
  static const Color buttonOrange = Color(0xFFE67E22);

  // Text
  static const Color textDark = Color(0xFF2C3E50);
  static const Color textLight = Color(0xFFFFFFFF);

  // Effects
  static const Color success = Color(0xFF27AE60);
  static const Color error = Color(0xFFE74C3C);
  static const Color shadow = Color(0x40000000);

  // Gradients
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFF5E4), Color(0xFFFFE4D6)],
  );

  static const LinearGradient playButtonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
  );

  static const LinearGradient celebrationGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFE66D), Color(0xFFFF6B6B)],
  );
}
