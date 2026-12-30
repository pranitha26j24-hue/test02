import 'package:material_ui/material_ui.dart';

/// Design tokens for NotiLingo's warm civic-community visual identity.
class AppColors {
  const AppColors._();

  // Brand & semantic accents (Light)
  static const Color primaryTeal = Color(0xFF0F5C5C);
  static const Color primaryTealDark = Color(0xFF0A4040);
  static const Color primaryTealSoft = Color(0xFFE3F0EF);

  static const Color accentTerracotta = Color(0xFFD96B38);
  static const Color accentTerracottaSoft = Color(0xFFFBEDE6);

  static const Color successSage = Color(0xFF2E7D5B);
  static const Color successSageSoft = Color(0xFFE5F2EC);

  static const Color warningAmber = Color(0xFFC27B18);
  static const Color warningAmberSoft = Color(0xFFFAF1DF);

  static const Color urgentCrimson = Color(0xFFB8332E);
  static const Color urgentCrimsonSoft = Color(0xFFFCE9E8);

  static const Color infoSlate = Color(0xFF3A5F8A);
  static const Color infoSlateSoft = Color(0xFFE7EEF6);

  // Light surfaces & ink
  static const Color lightCanvas = Color(0xFFF7F5F0);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceAlt = Color(0xFFF0ECE3);
  static const Color lightBorder = Color(0xFFE4DFD4);
  static const Color lightInk = Color(0xFF1A2322);
  static const Color lightInkMuted = Color(0xFF5A6664);

  // Dark surfaces & ink
  static const Color darkCanvas = Color(0xFF0F1716);
  static const Color darkSurface = Color(0xFF172220);
  static const Color darkSurfaceAlt = Color(0xFF1F2D2B);
  static const Color darkBorder = Color(0xFF2A3B38);
  static const Color darkInk = Color(0xFFF2F5F4);
  static const Color darkInkMuted = Color(0xFFA2B3B0);
  static const Color darkTeal = Color(0xFF4FB3AE);
  static const Color darkTealSoft = Color(0xFF1A3A38);
  static const Color darkTerracotta = Color(0xFFEE8A5C);
}

class AppTheme {
  const AppTheme._();

  static ThemeData light() {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primaryTeal,
      onPrimary: Colors.white,
      primaryContainer: AppColors.primaryTealSoft,
      onPrimaryContainer: AppColors.primaryTealDark,
      secondary: AppColors.accentTerracotta,
      onSecondary: Colors.white,
      secondaryContainer: AppColors.accentTerracottaSoft,
      onSecondaryContainer: Color(0xFF7D3413),
      tertiary: AppColors.successSage,
      onTertiary: Colors.white,
      tertiaryContainer: AppColors.successSageSoft,
      onTertiaryContainer: Color(0xFF194A35),
      error: AppColors.urgentCrimson,
      onError: Colors.white,
      errorContainer: AppColors.urgentCrimsonSoft,
      onErrorContainer: Color(0xFF731B18),
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightInk,
      onSurfaceVariant: AppColors.lightInkMuted,
      outline: AppColors.lightBorder,
      outlineVariant: Color(0xFFECE8DF),
      surfaceContainerHighest: AppColors.lightSurfaceAlt,
    );

    return _buildTheme(
      colorScheme: colorScheme,
      scaffoldBg: AppColors.lightCanvas,
      cardBorder: AppColors.lightBorder,
      navBg: AppColors.lightSurface,
    );
  }

  static ThemeData dark() {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.darkTeal,
      onPrimary: Color(0xFF062624),
      primaryContainer: AppColors.darkTealSoft,
      onPrimaryContainer: Color(0xFFB5E6E3),
      secondary: AppColors.darkTerracotta,
      onSecondary: Color(0xFF3E1907),
      secondaryContainer: Color(0xFF4B2818),
      onSecondaryContainer: Color(0xFFFFD8C6),
      tertiary: Color(0xFF68BD96),
      onTertiary: Color(0xFF082D1D),
      tertiaryContainer: Color(0xFF193C2D),
      onTertiaryContainer: Color(0xFFC1EBDA),
      error: Color(0xFFEF7A74),
      onError: Color(0xFF410D0A),
      errorContainer: Color(0xFF4F1D1B),
      onErrorContainer: Color(0xFFFFD2CF),
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkInk,
      onSurfaceVariant: AppColors.darkInkMuted,
      outline: AppColors.darkBorder,
      outlineVariant: Color(0xFF23322F),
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
        fontSize: 24,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.4,
        color: colorScheme.onSurface,
        height: 1.2,
      ),
      titleLarge: TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        color: colorScheme.onSurface,
        height: 1.25,
      ),
      titleMedium: TextStyle(
        fontSize: 15.5,
        fontWeight: FontWeight.w700,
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
        height: 1.48,
      ),
      bodyMedium: TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurfaceVariant,
        height: 1.45,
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
        letterSpacing: 0.2,
        color: colorScheme.onSurfaceVariant,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      textTheme: textTheme,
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
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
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
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: cardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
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
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: isDark ? 2 : 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: navBg,
        elevation: 0,
        indicatorColor: colorScheme.primaryContainer,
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
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isDark ? AppColors.darkSurfaceAlt : AppColors.lightInk,
        contentTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
