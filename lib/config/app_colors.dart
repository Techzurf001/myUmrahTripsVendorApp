import 'package:flutter/material.dart';

/// Futuristic Dashboard Color System
/// Inspired by Smart Home UI with Spiritual & Premium feel
class AppColors {
  AppColors._();

  // ========== LIGHT MODE ==========

  // Primary Colors
  static const Color primaryLight = Color(0xFF0B3355);
  static const Color secondaryLight = Color(0xFFBE7F20);

  // Backgrounds
  static const Color backgroundLight = Color(0xFFF9FAFB);
  static const Color cardBackgroundLight = Color(0xF2FFFFFF); // 95% opacity
  static const Color lightCard = Color(0xFFFFFFFF); // Light card color

  // Text Colors
  static const Color textPrimaryLight = Color(0xFF0B0B0D);
  static const Color textSecondaryLight = Color(0xFF707A88);

  // Accent & Highlight
  static const Color accentLight = Color(0xFF0096C7);
  static const Color highlightLight = Color(0xFF4FC3F7);

  // Borders & Dividers
  static const Color dividerLight = Color(0xFFE5E7EB);
  static const Color borderLight = Color(0xFFE5E7EB);

  // Shadow
  static const Color shadowLight = Color(0x14000000); // rgba(0,0,0,0.08)

  // ========== DARK MODE ==========

  // Primary Colors
  static const Color primaryDark = Color(0xFFA0C2E3);
  static const Color secondaryDark = Color(0xFFE0A64A);

  // Backgrounds
  static const Color backgroundDark = Color(0xFF0E0E10);
  static const Color cardBackgroundDark = Color(0xF21A1C1F); // 95% opacity
  static const Color darkCard = Color(0xFF1A1C1F); // Dark card color

  // Text Colors
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFC5C9CF);

  // Accent & Highlight
  static const Color accentDark = Color(0xFF4FC3F7);
  static const Color highlightDark = Color(0xFF0096C7);

  // Borders & Dividers
  static const Color dividerDark = Color(0xFF2B2C2F);
  static const Color borderDark = Color(0xFF2B2C2F);

  // Shadow
  static const Color shadowDark = Color(0x4D000000); // rgba(0,0,0,0.3)

  // ========== SPECIAL COLORS ==========

  // Gold/Premium
  static const Color goldPremium = Color(0xFFBE7F20);
  static const Color goldLight = Color(0xFFE0A64A);

  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Rating
  static const Color starRating = Color(0xFFFBBF24);

  // Gradient Colors
  static const List<Color> primaryGradientLight = [
    Color(0xFF0B3355),
    Color(0xFF0096C7),
  ];

  static const List<Color> primaryGradientDark = [
    Color(0xFF0E0E10),
    Color(0xFF1A1C1F),
  ];

  static const List<Color> goldGradient = [
    Color(0xFFBE7F20),
    Color(0xFFE0A64A),
  ];

  // ========== HELPER METHODS ==========

  /// Get primary color based on brightness
  static Color getPrimary(Brightness brightness) {
    return brightness == Brightness.light ? primaryLight : primaryDark;
  }

  static Color gettitle(Brightness brightness) {
    return brightness == Brightness.light ? primaryLight : primaryLight;
  }

  /// Get secondary color based on brightness
  static Color getSecondary(Brightness brightness) {
    return brightness == Brightness.light ? secondaryLight : secondaryDark;
  }

  /// Get background color based on brightness
  static Color getBackground(Brightness brightness) {
    return brightness == Brightness.light ? backgroundLight : backgroundDark;
  }

  /// Get card background color based on brightness
  static Color getCardBackground(Brightness brightness) {
    return brightness == Brightness.light ? cardBackgroundLight : cardBackgroundDark;
  }

  /// Get text primary color based on brightness
  static Color getTextPrimary(Brightness brightness) {
    return brightness == Brightness.light ? textPrimaryLight : textPrimaryDark;
  }

  /// Get text secondary color based on brightness
  static Color getTextSecondary(Brightness brightness) {
    return brightness == Brightness.light ? textSecondaryLight : textSecondaryDark;
  }

  /// Get accent color based on brightness
  static Color getAccent(Brightness brightness) {
    return brightness == Brightness.light ? accentLight : accentDark;
  }

  /// Get divider color based on brightness
  static Color getDivider(Brightness brightness) {
    return brightness == Brightness.light ? dividerLight : dividerDark;
  }

  /// Get shadow color based on brightness
  static Color getShadow(Brightness brightness) {
    return brightness == Brightness.light ? shadowLight : shadowDark;
  }

  /// Get card color based on brightness (alternative to getCardBackground)
  static Color getCard(Brightness brightness) {
    return brightness == Brightness.light ? lightCard : darkCard;
  }
}