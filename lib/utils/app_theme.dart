import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static TextStyle get titleLarge => GoogleFonts.bubblegumSans(
        fontSize: 48,
        fontWeight: FontWeight.bold,
        color: AppColors.textDark,
      );

  static TextStyle get titleMedium => GoogleFonts.bubblegumSans(
        fontSize: 36,
        fontWeight: FontWeight.bold,
        color: AppColors.textDark,
      );

  static TextStyle get titleSmall => GoogleFonts.bubblegumSans(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.textDark,
      );

  static TextStyle get bodyLarge => GoogleFonts.bubblegumSans(
        fontSize: 20,
        color: AppColors.textDark,
      );

  static TextStyle get bodyMedium => GoogleFonts.bubblegumSans(
        fontSize: 16,
        color: AppColors.textDark,
      );

  static TextStyle get buttonText => GoogleFonts.bubblegumSans(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: AppColors.textLight,
      );

  static BoxDecoration get cardDecoration => BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      );

  static ButtonStyle get primaryButton => ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textLight,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        elevation: 6,
      );
}
