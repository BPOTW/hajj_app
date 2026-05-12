import 'package:flutter/material.dart';

class AppColors {
  // Brand Colors
  static const Color primary = Color(0xFF065F46); // Emerald Green
  static const Color secondary = Color(0xFFD4AF37); // Soft Gold
  static const Color tertiary = Color(0xFF10B981); // Bright Green
  
  // Neutral Colors
  static const Color background = Color(0xFFF8F9FF);
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xFF1F2937); // Deep Charcoal
  static const Color textSecondary = Color(0xFF4B5563); // Gray
  static const Color outline = Color(0xFFE5E7EB);
  
  // Functional Colors
  static const Color error = Color(0xFFBA1A1A);
  static const Color success = Color(0xFF059669);
  
  // Custom Gradients (if needed)
  static const Gradient primaryGradient = LinearGradient(
    colors: [primary, Color(0xFF064E3B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
