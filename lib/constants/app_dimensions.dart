import 'package:flutter/material.dart';

class AppDimensions {
  // Padding & Margins
  static const double paddingXS = 4.0;
  static const double paddingS = 8.0;
  static const double paddingM = 12.0;
  static const double padding = 16.0;
  static const double paddingL = 24.0;
  static const double paddingXL = 32.0;
  
  // Border Radius
  static const double radiusS = 8.0;
  static const double radius = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 20.0;
  static const double radiusRound = 30.0;
  
  // Icon Sizes
  static const double iconS = 16.0;
  static const double icon = 24.0;
  static const double iconL = 32.0;
  static const double iconXL = 48.0;
  
  // Button Heights
  static const double buttonHeight = 56.0;
  static const double buttonHeightS = 44.0;
  
  // App Bar
  static const double appBarHeight = 56.0;
  
  // Bottom Nav Bar
  static const double bottomNavHeight = 60.0;
  
  // Card Elevation
  static const double elevationS = 2.0;
  static const double elevation = 4.0;
  static const double elevationL = 8.0;
}

class AppTextStyles {
  // Helper method to get responsive font size
  static double getResponsiveFontSize(BuildContext context, double size) {
    final width = MediaQuery.of(context).size.width;
    if (width < 360) {
      return size * 0.9;
    } else if (width > 600) {
      return size * 1.1;
    }
    return size;
  }
  
  // Helper method to get responsive padding
  static double getResponsivePadding(BuildContext context, double padding) {
    final width = MediaQuery.of(context).size.width;
    if (width < 360) {
      return padding * 0.8;
    } else if (width > 600) {
      return padding * 1.2;
    }
    return padding;
  }
}
