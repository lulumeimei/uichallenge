import 'package:flutter/material.dart';

/// Centralized padding management for consistent spacing
class AppPadding {
  AppPadding._();

  // Base padding values
  static const double xs = 4.0;
  static const double small = 8.0;
  static const double medium = 16.0;
  static const double large = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
  static const double xxxl = 64.0;

  // Page padding
  static const double pagePadding = medium;
  static const double pagePaddingLarge = 50.0;
  static const double pagePaddingExtraLarge = 66.0; // 16 + 50 = 66

  // Card padding
  static const double cardPaddingHorizontal = 42.0;
  static const double cardPaddingVertical = 55.0;

  // Common EdgeInsets
  static const EdgeInsets allXs = EdgeInsets.all(xs);
  static const EdgeInsets allSmall = EdgeInsets.all(small);
  static const EdgeInsets allMedium = EdgeInsets.all(medium);
  static const EdgeInsets allLarge = EdgeInsets.all(large);
  static const EdgeInsets allXl = EdgeInsets.all(xl);

  // Page EdgeInsets
  static const EdgeInsets page = EdgeInsets.all(pagePadding);
  static const EdgeInsets pageLarge = EdgeInsets.symmetric(horizontal: pagePaddingLarge);
  static const EdgeInsets pageExtraLarge = EdgeInsets.fromLTRB(
    pagePaddingExtraLarge,
    pagePadding,
    pagePaddingExtraLarge,
    pagePadding,
  );

  // Card EdgeInsets
  static const EdgeInsets card = EdgeInsets.symmetric(
    horizontal: cardPaddingHorizontal,
    vertical: cardPaddingVertical,
  );

  // Horizontal EdgeInsets
  static const EdgeInsets horizontalSmall = EdgeInsets.symmetric(horizontal: small);
  static const EdgeInsets horizontalMedium = EdgeInsets.symmetric(horizontal: medium);
  static const EdgeInsets horizontalLarge = EdgeInsets.symmetric(horizontal: large);
  static const EdgeInsets horizontalXl = EdgeInsets.symmetric(horizontal: xl);

  // Vertical EdgeInsets
  static const EdgeInsets verticalSmall = EdgeInsets.symmetric(vertical: small);
  static const EdgeInsets verticalMedium = EdgeInsets.symmetric(vertical: medium);
  static const EdgeInsets verticalLarge = EdgeInsets.symmetric(vertical: large);
  static const EdgeInsets verticalXl = EdgeInsets.symmetric(vertical: xl);

  // Responsive padding helper
  static EdgeInsets responsive(BuildContext context, {
    EdgeInsets? mobile,
    EdgeInsets? tablet,
    EdgeInsets? desktop,
  }) {
    final width = MediaQuery.of(context).size.width;
    
    if (width >= 1200 && desktop != null) {
      return desktop;
    } else if (width >= 600) {
      return tablet ?? desktop ?? mobile ?? EdgeInsets.zero;
    } else {
      return mobile ?? EdgeInsets.zero;
    }
  }

  // Get padding based on screen size
  static EdgeInsets pageResponsive(BuildContext context) {
    return responsive(
      context,
      mobile: page,
      tablet: pageLarge,
      desktop: pageLarge,
    );
  }
}