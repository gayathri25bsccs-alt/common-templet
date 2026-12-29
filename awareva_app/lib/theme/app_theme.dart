import 'package:material_ui/material_ui.dart';

/// AwareVA visual identity: a legal navy base with teal and gold accents.
abstract final class AppColors {
  // Core legal navy palette.
  static const navy = Color(0xFF0B1F3A);
  static const navyDeep = Color(0xFF071426);
  static const navySoft = Color(0xFF16325C);
  static const navySurface = Color(0xFF102A4C);

  // Accents.
  static const teal = Color(0xFF14B8A6);
  static const tealBright = Color(0xFF2DD4BF);
  static const gold = Color(0xFFD4AF37);
  static const goldSoft = Color(0xFFF0D98A);

  // Status colors.
  static const success = Color(0xFF2E9E6B);
  static const warning = Color(0xFFE0A100);
  static const danger = Color(0xFFD64545);
  static const info = Color(0xFF3B82F6);

  // Neutral surfaces for light mode.
  static const lightBackground = Color(0xFFF6F8FB);
  static const lightSurface = Color(0xFFFFFFFF);
  static const ink = Color(0xFF0F1B2D);
}

abstract final class AppTheme {
  static const seed = AppColors.navy;

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.navy,
          onPrimary: Colors.white,
          secondary: AppColors.teal,
          onSecondary: Colors.white,
          tertiary: AppColors.gold,
          onTertiary: AppColors.navyDeep,
          surface: AppColors.lightSurface,
          onSurface: AppColors.ink,
          error: AppColors.danger,
        ),
        scaffoldBackgroundColor: AppColors.lightBackground,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.navy,
          foregroundColor: Colors.white,
          centerTitle: false,
          elevation: 0,
        ),
        cardTheme: const CardThemeData(
          elevation: 0,
          color: AppColors.lightSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
        dividerTheme: DividerThemeData(
          color: AppColors.navy.withValues(alpha: 0.12),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: AppColors.lightSurface,
          indicatorColor: AppColors.teal.withValues(alpha: 0.18),
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
        ).copyWith(
          primary: AppColors.tealBright,
          onPrimary: AppColors.navyDeep,
          secondary: AppColors.teal,
          onSecondary: AppColors.navyDeep,
          tertiary: AppColors.goldSoft,
          onTertiary: AppColors.navyDeep,
          surface: AppColors.navySurface,
          onSurface: const Color(0xFFE6EDF7),
          error: AppColors.danger,
        ),
        scaffoldBackgroundColor: AppColors.navyDeep,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.navyDeep,
          foregroundColor: Colors.white,
          centerTitle: false,
          elevation: 0,
        ),
        cardTheme: const CardThemeData(
          elevation: 0,
          color: AppColors.navySurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
        dividerTheme: DividerThemeData(
          color: Colors.white.withValues(alpha: 0.12),
        ),
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: AppColors.navy,
          indicatorColor: AppColors.tealBright,
        ),
      );
}
