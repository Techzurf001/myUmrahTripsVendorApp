import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Theme Helper - Makes it easy to get theme-aware colors
/// Usage: ThemeHelper.getColors(context).primary
class ThemeHelper {
  ThemeHelper._();

  /// Get theme-aware colors based on current brightness
  static ThemeColors getColors(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ThemeColors(isDark);
  }

  /// Check if current theme is dark
  static bool isDark(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  /// Get current brightness
  static Brightness getBrightness(BuildContext context) {
    return Theme.of(context).brightness;
  }

  static Color getCategoryBg(
    BuildContext context,
    List<String>? categories,
  ) {
    final colors = getColors(context);

    if (categories == null || categories.isEmpty) {
      return colors.defaultCategoryBg;
    }

    final catString = categories.join(' ').toLowerCase();

    if (catString.contains('hajj')) return colors.hajjBg;
    if (catString.contains('umrah')) return colors.umrahBg;
    if (catString.contains('ziyarah')) return colors.ziyarahBg;

    return colors.defaultCategoryBg;
  }
}

/// Theme Colors - Provides easy access to theme-appropriate colors
class ThemeColors {
  final bool isDark;

  ThemeColors(this.isDark);

  // Category Backgrounds
  Color get hajjBg => HSLColor.fromAHSL(1, 270, 1.0, 0.97).toColor();
  Color get umrahBg => HSLColor.fromAHSL(1, 180, 0.60, 0.95).toColor();
  Color get ziyarahBg => HSLColor.fromAHSL(1, 30, 1.0, 0.95).toColor();
  Color get defaultCategoryBg => isDark ? AppColors.cardBackgroundDark : AppColors.cardBackgroundLight;

  // Primary & Secondary
  Color get primary => isDark ? AppColors.primaryDark : AppColors.primaryLight;
  Color get secondary => isDark ? AppColors.secondaryDark : AppColors.secondaryLight;
  Color get primaryBlue => isDark ? AppColors.primaryLight : AppColors.primaryLight;

  // Backgrounds
  Color get background => isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
  Color get cardBackground => isDark ? AppColors.cardBackgroundDark : AppColors.cardBackgroundLight;

  // Text
  Color get textPrimary => isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
  Color get textSecondary => isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
  Color get textwhite => isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryDark;
  // Accent & Highlight
  Color get accent => isDark ? AppColors.accentDark : AppColors.accentLight;
  Color get highlight => isDark ? AppColors.highlightDark : AppColors.highlightLight;

  // Borders & Dividers
  Color get divider => isDark ? AppColors.dividerDark : AppColors.dividerLight;
  Color get border => isDark ? AppColors.borderDark : AppColors.borderLight;

  // Shadow
  Color get shadow => isDark ? AppColors.shadowDark : AppColors.shadowLight;

  // Gradients
  List<Color> get primaryGradient => isDark
    ? [AppColors.primaryDark, AppColors.secondaryDark]
    : [AppColors.primaryLight, AppColors.secondaryLight];

  LinearGradient get primaryLinearGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: primaryGradient,
  );

  List<Color> get secondaryGradient => isDark
    ? const [Color(0xFF2A2A2A), Color(0xFF1A1A1A)]
    : const [Color(0xFFFFFFFF), Color(0x26BE7F20)];

  LinearGradient get secondaryLinearGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: secondaryGradient,
  );

  // Status Colors (same in both themes)
  Color get success => AppColors.success;
  Color get warning => AppColors.warning;
  Color get error => AppColors.error;
  Color get info => AppColors.info;

  // Rating
  Color get starRating => AppColors.starRating;

  // Gold/Premium
  Color get goldPremium => AppColors.goldPremium;
  Color get goldLight => AppColors.goldLight;
}
