import 'package:flutter/material.dart';

class ResponsiveUtils {
  static late MediaQueryData _mediaQueryData;

  static void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
  }

  // Screen Dimensions
  static double screenWidth = _mediaQueryData.size.width;
  static double screenHeight = _mediaQueryData.size.height;

  // Dynamic Height and Width (e.g., 10% of screen height)
  static double height(double percentage) => screenHeight * percentage;
  static double width(double percentage) => screenWidth * percentage;

  // Font Sizes
  static double titleFontSize = screenWidth * 0.06; // 6% of screen width
  static double subtitleFontSize = screenWidth * 0.045;
  static double bodyFontSize = screenWidth * 0.04;
  static double statusFontSize = screenWidth * 0.03;

  // Spacing and Padding
  static double horizontalPadding = screenWidth * 0.05; // 5%
  static double verticalPadding = screenHeight * 0.03;  // 3%

  // Card Dimensions
  static double cardAspectRatio = 16 / 9;
  static double cardHeight = height(0.25); // 30% of screen height
  static double cardWidth = width(1);  // 80% of screen width
}
