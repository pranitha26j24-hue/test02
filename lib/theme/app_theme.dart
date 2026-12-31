import 'package:material_ui/material_ui.dart';

/// Official NotiLingo brand palette — built strictly around civic Blue,
/// crisp White, and community Green with high-contrast neutral inks.
class AppColors {
  const AppColors._();

  // Brand Core (Blue • White • Green)
  static const Color royalBlue = Color(0xFF145DA0);
  static const Color royalBlueDark = Color(0xFF0E4375);
  static const Color skyBlue = Color(0xFF2E8BC0);
  static const Color skyBlueSoft = Color(0xFFE5F1FA);

  static const Color leafGreen = Color(0xFF1F8A5B);
  static const Color leafGreenDark = Color(0xFF166642);
  static const Color mintSoft = Color(0xFFE5F5EE);

  static const Color pureWhite = Color(0xFFFFFFFF);

  // Semantic aliases mapped to the Blue/White/Green system
  static const Color primaryTeal = royalBlue;
  static const Color primaryTealDark = royalBlueDark;
  static const Color primaryTealSoft = skyBlueSoft;

  static const Color accentTerracotta = leafGreen;
  static const Color accentTerracottaSoft = mintSoft;

  static const Color successSage = leafGreen;
  static const Color successSageSoft = mintSoft;

  static const Color warningAmber = Color(0xFF2B6FA8);
  static const Color warningAmberSoft = Color(0xFFE6F0F8);

  static const Color urgentCrimson = Color(0xFFC0392B);
  static const Color urgentCrimsonSoft = Color(0xFFFDECEB);

  static const Color infoSlate = skyBlue;
  static const Color infoSlateSoft = skyBlueSoft;

  // Light surfaces & ink (crisp White + airy Ice-Blue canvas)
  static const Color lightCanvas = Color(0xFFF3F7FB);
  static const Color lightSurface = pureWhite;
  static const Color lightSurfaceAlt = Color(0xFFEBF2F7);
  static const Color lightBorder = Color(0xFFD6E2EC);
  static const Color lightInk = Color(0xFF102438);
  static const Color lightInkMuted = Color(0xFF536B82);

  // Dark surfaces & ink (deep Civic Navy + Sky Blue + Emerald Green)
  static const Color darkCanvas = Color(0xFF0B1622);
  static const Color darkSurface = Color(0xFF132333);
  static const Color darkSurfaceAlt = Color(0xFF1B3044);
  static const Color darkBorder = Color(0xFF274159);
  static const Color darkInk = Color(0xFFF2F7FB);
  static const Color darkInkMuted = Color(0xFF9EB5CA);
  static const Color darkBlue = Color(0xFF5AA9E6);
  static const Color darkBlueSoft = Color(0xFF163654);
  static const Color darkGreen = Color(0xFF47C48B);
  static const Color darkGreenSoft = Color(0xFF143C2E);

  /// Signature diagonal brand gradient used across hero identity surfaces.
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [royalBlue, skyBlue, leafGreen],
  );

  /// Subtle soft card shadow tuned for light and dark surfaces.
  static List<BoxShadow> softShadow(Brightness brightness) => [
        BoxShadow(
          color: brightness == Brightness.dark
              ? Colors.black.withValues(alpha: 0.24)
              : royalBlue.withValues(alpha: 0.055),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ];
}

class AppTheme {
  const AppTheme._();

  static ThemeData light() {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.royalBlue,
      onPrimary: AppColors.pureWhite,
      primaryContainer: AppColors.skyBlueSoft,
      onPrimaryContainer: AppColors.royalBlueDark,
      secondary: AppColors.leafGreen,
      onSecondary: AppColors.pureWhite,
      secondaryContainer: AppColors.mintSoft,
      onSecondaryContainer: AppColors.leafGreenDark,
      tertiary: AppColors.leafGreen,
      onTertiary: AppColors.pureWhite,
      tertiaryContainer: AppColors.mintSoft,
      onTertiaryContainer: AppColors.leafGreenDark,
      error: AppColors.urgentCrimson,
      onError: AppColors.pureWhite,
      errorContainer: AppColors.urgentCrimsonSoft,
      onErrorContainer: Color(0xFF781F17),
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightInk,
      onSurfaceVariant: AppColors.lightInkMuted,
      outline: AppColors.lightBorder,
      outlineVariant: Color(0xFFE3ECF3),
      surfaceContainerHighest: AppColors.lightSurfaceAlt,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      scaffoldBg: AppColors.lightCanvas,
      cardBorder: AppColors.lightBorder,
      navBg: AppColors.pureWhite,
    );
  }

  static ThemeData dark() {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.darkBlue,
      onPrimary: Color(0xFF061E33),
      primaryContainer: AppColors.darkBlueSoft,
      onPrimaryContainer: Color(0xFFC9E5FA),
      secondary: AppColors.darkGreen,
      onSecondary: Color(0xFF06291B),
      secondaryContainer: AppColors.darkGreenSoft,
      onSecondaryContainer: Color(0xFFC0F0DA),
      tertiary: AppColors.darkGreen,
      onTertiary: Color(0xFF06291B),
      tertiaryContainer: AppColors.darkGreenSoft,
      onTertiaryContainer: Color(0xFFC0F0DA),
      error: Color(0xFFEF7A74),
      onError: Color(0xFF410D0A),
      errorContainer: Color(0xFF4F1D1B),
      onErrorContainer: Color(0xFFFFD2CF),
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkInk,
      onSurfaceVariant: AppColors.darkInkMuted,
      outline: AppColors.darkBorder,
      outlineVariant: Color(0xFF21374C),
      surfaceContainerHighest: AppColors.darkSurfaceAlt,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      scaffoldBg: AppColors.darkCanvas,
      cardBorder: AppColors.darkBorder,
      navBg: AppColors.darkSurface,
    );
  }

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required Color scaffoldBg,
    required Color cardBorder,
    required Color navBg,
  }) {
    final isDark = colorScheme.brightness == Brightness.dark;
    final textTheme = TextTheme(
      headlineMedium: TextStyle(
        fontSize: 25,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5,
        color: colorScheme.onSurface,
        height: 1.18,
      ),
      titleLarge: TextStyle(
        fontSize: 19.5,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.25,
        color: colorScheme.onSurface,
        height: 1.24,
      ),
      titleMedium: TextStyle(
        fontSize: 15.5,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.1,
        color: colorScheme.onSurface,
        height: 1.3,
      ),
      titleSmall: TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
      ),
      bodyLarge: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurface,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurfaceVariant,
        height: 1.46,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: colorScheme.onSurfaceVariant,
        height: 1.35,
      ),
      labelLarge: TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.1,
        color: colorScheme.onSurface,
      ),
      labelMedium: TextStyle(
        fontSize: 11.5,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.25,
        color: colorScheme.onSurfaceVariant,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      textTheme: textTheme,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.macOS: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldBg,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: isDark ? 0 : 0.6,
        shadowColor: AppColors.royalBlue.withValues(alpha: 0.08),
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: cardBorder),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surface,
        selectedColor: colorScheme.primary,
        checkmarkColor: colorScheme.onPrimary,
        side: BorderSide(color: cardBorder),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
        labelStyle: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface,
        ),
        secondaryLabelStyle: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: colorScheme.onPrimary,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        hintStyle: TextStyle(
          color: colorScheme.onSurfaceVariant.withValues(alpha: 0.78),
          fontSize: 14,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: cardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.6),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.primary,
          side: BorderSide(color: cardBorder),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          textStyle: const WidgetStatePropertyAll(
            TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
          ),
          side: WidgetStatePropertyAll(BorderSide(color: cardBorder)),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return colorScheme.primaryContainer;
            }
            return colorScheme.surface;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return colorScheme.primary;
            }
            return colorScheme.onSurfaceVariant;
          }),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: isDark ? 2 : 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: navBg,
        elevation: 0,
        indicatorColor: colorScheme.primaryContainer,
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected
                ? colorScheme.primary
                : colorScheme.onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 23,
            color: selected
                ? colorScheme.primary
                : colorScheme.onSurfaceVariant,
          );
        }),
      ),
      dividerTheme: DividerThemeData(
        color: cardBorder,
        thickness: 1,
        space: 1,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isDark ? AppColors.darkSurfaceAlt : AppColors.lightInk,
        contentTextStyle: const TextStyle(
          color: AppColors.pureWhite,
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }
}
