import 'package:flutter/material.dart';

/// 🔑 App-wide constants
class AppConstants {
  static const String appName = 'Habit Heat Map';
  static const int heatMapDays = 30;
}

/// ☕ Coffee Theme Colors
class CoffeeColors {
  static const Color background = Color(0xFFF5EFEA); // Latte
  static const Color primary = Color(0xFF6F4E37); // Coffee brown
  static const Color secondary = Color(0xFFB08968); // Cappuccino
  static const Color accent = Color(0xFFDDB892); // Cream

  /// Success / completion
  static const Color success = Color(0xFF4CAF50);

  /// Neutral / disabled
  static const Color neutral = Color(0xFFE0E0E0);
}

/// 📏 Spacing constants (UI consistency)
class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
}

/// 🔤 Text styles (optional but recommended)
class AppTextStyles {
  static const TextStyle heading = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: CoffeeColors.primary,
  );

  static const TextStyle body = TextStyle(fontSize: 14, color: Colors.black87);
}
