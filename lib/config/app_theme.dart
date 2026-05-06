import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vendorapp/config/theme_hepler.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  // ========== SPACING SYSTEM ==========
  static const double pagePadding = 20.0;
  static const double cardRadius = 24.0;
  static const double cardRadiusSmall = 20.0;
  static const double cardPadding = 18.0;
  static const double cardPaddingSmall = 14.0;
  static const double spaceBetweenCards = 12.0;
  static const double spaceBetweenSections = 24.0;
  static const double buttonHeight = 44.0;
  static const double iconSize = 20.0;
  static const double iconSizeSmall = 18.0;
  static const double iconSizeLarge = 22.0;

  // ========== TYPOGRAPHY SYSTEM ==========

  /// Greeting Text - Poppins 22-24px, 700
  static TextStyle greetingText(BuildContext context) {
    final colors = ThemeHelper.getColors(context);
    return GoogleFonts.poppins(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      color: colors.textPrimary,
      letterSpacing: 0.3,
    );
  }

  /// Subtext - Inter 14px, 400
  static TextStyle subtext(BuildContext context) {
    final colors = ThemeHelper.getColors(context);
    return GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: colors.textSecondary,
      letterSpacing: 0.2,
    );
  }

  /// Section Title - Poppins 18px, 700
  static TextStyle sectionTitle(BuildContext context) {
    final colors = ThemeHelper.getColors(context);
    return GoogleFonts.poppins(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: colors.textPrimary,
      letterSpacing: 0.3,
    );
  }

  /// Card Title - Poppins 16-18px, 600
  static TextStyle cardTitle(BuildContext context, {double fontSize = 16}) {
    final colors = ThemeHelper.getColors(context);
    return GoogleFonts.poppins(
      fontSize: fontSize,
      fontWeight: FontWeight.w600,
      color: colors.textPrimary,
      letterSpacing: 0.2,
    );
  }

  /// Small Label - Inter 12-13px, 400
  static TextStyle smallLabel(BuildContext context, {double fontSize = 13}) {
    final colors = ThemeHelper.getColors(context);
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: FontWeight.w400,
      color: colors.textSecondary,
      letterSpacing: 0.2,
    );
  }

  /// Button Text - Poppins 14px, 600
  static TextStyle buttonText(BuildContext context, {Color? color}) {
    return GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: color ?? Colors.white,
      letterSpacing: 0.3,
    );
  }

  /// View All Text - Inter 13px, 500
  static TextStyle viewAllText(BuildContext context) {
    final colors = ThemeHelper.getColors(context);
    return GoogleFonts.inter(
      fontSize: 13,
      fontWeight: FontWeight.w500,
      color: colors.textSecondary,
      letterSpacing: 0.2,
    );
  }

  // ========== SHADOW SYSTEM ==========

  /// Card Shadow
  static List<BoxShadow> cardShadow(BuildContext context) {
    final colors = ThemeHelper.getColors(context);
    return [
      BoxShadow(
        color: colors.shadow,
        blurRadius: 12,
        offset: const Offset(0, 6),
      ),
    ];
  }

  /// Elevated Shadow
  static List<BoxShadow> elevatedShadow(BuildContext context) {
    final colors = ThemeHelper.getColors(context);
    return [
      BoxShadow(
        color: colors.shadow,
        blurRadius: 20,
        offset: const Offset(0, 10),
      ),
    ];
  }

  /// Glow Shadow (for buttons)
  static List<BoxShadow> glowShadow(Color color) {
    return [
      BoxShadow(
        color: color.withOpacity(0.3),
        blurRadius: 8,
        offset: const Offset(0, 4),
      ),
    ];
  }

  // ========== LIGHT THEME ==========
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: AppColors.primaryLight,
    scaffoldBackgroundColor: AppColors.backgroundLight,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryLight,
      secondary: AppColors.secondaryLight,
      surface: AppColors.cardBackgroundLight,
      error: AppColors.error,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: AppColors.textPrimaryLight,
      onError: Colors.white,
    ),
    cardTheme: CardThemeData(
      color: AppColors.cardBackgroundLight,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(cardRadius),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.secondaryLight,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.accentLight,
        textStyle: GoogleFonts.inter(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.2,
        ),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimaryLight,
        letterSpacing: 0.3,
      ),
      iconTheme: const IconThemeData(
        color: AppColors.textPrimaryLight,
      ),
    ),
    iconTheme: const IconThemeData(
      color: AppColors.textPrimaryLight,
      size: iconSize,
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.dividerLight,
      thickness: 1,
    ),
  );

  // ========== DARK THEME ==========
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: AppColors.primaryDark,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primaryDark,
      secondary: AppColors.secondaryDark,
      surface: AppColors.cardBackgroundDark,
      error: AppColors.error,
      onPrimary: AppColors.textPrimaryDark,
      onSecondary: AppColors.textPrimaryDark,
      onSurface: AppColors.textPrimaryDark,
      onError: Colors.white,
    ),
    cardTheme: CardThemeData(
      color: AppColors.cardBackgroundDark,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(cardRadius),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.secondaryDark,
        foregroundColor: AppColors.textPrimaryDark,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.accentDark,
        textStyle: GoogleFonts.inter(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.2,
        ),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimaryDark,
        letterSpacing: 0.3,
      ),
      iconTheme: const IconThemeData(
        color: AppColors.textPrimaryDark,
      ),
    ),
    iconTheme: const IconThemeData(
      color: AppColors.textPrimaryDark,
      size: iconSize,
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.dividerDark,
      thickness: 1,
    ),
  );

  // ========== GRADIENT HELPERS ==========

  /// Primary Gradient
  static LinearGradient primaryGradient(BuildContext context) {
    final colors = ThemeHelper.getColors(context);
    return colors.primaryLinearGradient;
  }

  /// Gold Gradient
  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: AppColors.goldGradient,
  );

  /// Image Overlay Gradient (for text visibility)
  static const LinearGradient imageOverlayGradient = LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: [
      Color(0x99000000), // 60% opacity
      Color(0x00000000), // transparent
    ],
  );

  // ========== DECORATION HELPERS ==========

  /// Glassmorphism decoration
  static BoxDecoration glassmorphismDecoration(BuildContext context) {
    final colors = ThemeHelper.getColors(context);
    return BoxDecoration(
      color: colors.cardBackground,
      borderRadius: BorderRadius.circular(cardRadius),
      boxShadow: cardShadow(context),
    );
  }
}
