import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static final TextStyle _baseTextStyle = GoogleFonts.lato(
    color: AppColors.textPrimary,
    letterSpacing: 0,
  );

  // Headline styles
  static final TextStyle headline1 = _baseTextStyle.copyWith(
    fontSize: 96,
    fontWeight: FontWeight.w300,
    height: 1.167,
  );

  static final TextStyle headline2 = _baseTextStyle.copyWith(
    fontSize: 60,
    fontWeight: FontWeight.w300,
    height: 1.2,
  );

  static final TextStyle headline3 = _baseTextStyle.copyWith(
    fontSize: 48,
    fontWeight: FontWeight.w400,
    height: 1.167,
  );

  static final TextStyle headline4 = _baseTextStyle.copyWith(
    fontSize: 34,
    fontWeight: FontWeight.w400,
    height: 1.235,
  );

  static final TextStyle headline5 = _baseTextStyle.copyWith(
    fontSize: 24,
    fontWeight: FontWeight.w400,
    height: 1.334,
  );

  static final TextStyle headline6 = _baseTextStyle.copyWith(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    height: 1.6,
  );

  // Body styles
  static final TextStyle bodyLarge = _baseTextStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: Colors.black,
  );

  static final TextStyle bodyMedium = _baseTextStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.43,
  );

  static TextStyle bodySmall = _baseTextStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: Colors.black.withValues(alpha: 0.64),
  );

  // Button style
  static final TextStyle button = _baseTextStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.75,
    letterSpacing: 1.25,
  );

  // Caption style
  static final TextStyle caption = _baseTextStyle.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.66,
  );

  // Overline style
  static final TextStyle overline = _baseTextStyle.copyWith(
    fontSize: 10,
    fontWeight: FontWeight.w400,
    height: 1.66,
    letterSpacing: 1.5,
  );
}
