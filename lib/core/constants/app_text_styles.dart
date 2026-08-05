import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  static TextStyle get headingLarge => GoogleFonts.poppins(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: AppColors.textLight,
      );

  static TextStyle get headingMedium => GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      );

  static TextStyle get sectionTitle => GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w600, // semiBold
        color: AppColors.textPrimary,
        letterSpacing: 1.5,
      );

  static TextStyle get tagline => GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w500, // medium
        color: const Color(0xFFF59E0B),
      );

  static TextStyle get searchHint => GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w400, // regular
        color: AppColors.searchHint,
      );

  static TextStyle get categoryLabel => GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w500, // medium
      );

  static TextStyle get productTitle => GoogleFonts.poppins(
        fontSize: 13,
        fontWeight: FontWeight.w600, // semiBold
        color: AppColors.textPrimary,
      );

  static TextStyle get productCategory => GoogleFonts.poppins(
        fontSize: 11,
        fontWeight: FontWeight.w500, // medium
        color: const Color(0xFF2563EB),
      );

  static TextStyle get productPrice => GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      );

  static TextStyle get productRating => GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w500, // medium
        color: AppColors.textSecondary,
      );

  static TextStyle get bottomNavLabel => GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w500, // medium
      );

  static TextStyle get bodySmall => GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w400, // regular
        color: AppColors.textSecondary,
      );
}
