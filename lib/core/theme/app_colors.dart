import 'package:flutter/material.dart';

class AppColors {
  // Primary - Warm Brown
  static const Color primary = Color(0xFF502916);
  static const Color primaryLight = Color(0xFF6B3F2A);
  static const Color primaryDark = Color(0xFF331203);
  static const Color primaryContainer = Color(0xFF6B3F2A);
  static const Color onPrimaryContainer = Color(0xFFE9AC91);
  
  // Secondary - Amber Gold
  static const Color secondary = Color(0xFF805600);
  static const Color secondaryLight = Color(0xFFFDBA49);
  static const Color secondaryContainer = Color(0xFFFDBA49);
  static const Color onSecondaryContainer = Color(0xFF704B00);
  
  // Surface Colors
  static const Color background = Color(0xFFFBF9F6);
  static const Color surface = Color(0xFFFBF9F6);
  static const Color surfaceBright = Color(0xFFFFFFFF);
  static const Color surfaceDim = Color(0xFFDBDAD7);
  static const Color surfaceContainer = Color(0xFFEFEEEB);
  static const Color surfaceContainerLow = Color(0xFFF5F3F0);
  static const Color surfaceContainerHigh = Color(0xFFEAE8E5);
  static const Color surfaceContainerHighest = Color(0xFFE4E2DF);
  
  // On Colors
  static const Color onSurface = Color(0xFF1B1C1A);
  static const Color onSurfaceVariant = Color(0xFF51443E);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onSecondary = Color(0xFFFFFFFF);
  
  // Status
  static const Color error = Color(0xFFBA1A1A);
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  
  // Outline
  static const Color outline = Color(0xFF84746D);
  static const Color outlineVariant = Color(0xFFD6C2BB);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryLight],
  );
}
