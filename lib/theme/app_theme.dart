import 'package:material_ui/material_ui.dart';

class AppColors {
  AppColors._();

  static const Color navy950 = Color(0xFF060D1F);
  static const Color navy900 = Color(0xFF0A1631);
  static const Color navy800 = Color(0xFF0E1D40);
  static const Color navy700 = Color(0xFF142857);
  static const Color navy600 = Color(0xFF1C3578);
  static const Color navy300 = Color(0xFF7F98D6);
  static const Color navy100 = Color(0xFFD9E1F5);

  static const Color gold50 = Color(0xFFFDF9EC);
  static const Color gold200 = Color(0xFFF3E2A5);
  static const Color gold300 = Color(0xFFE8CF8A);
  static const Color gold400 = Color(0xFFD9B563);
  static const Color gold500 = Color(0xFFC9A24B);
  static const Color gold600 = Color(0xFFA8812F);
  static const Color gold700 = Color(0xFF86641F);

  static const Color background = navy950;
  static const Color surface = navy900;
  static const Color card = navy800;

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = navy100;
  static const Color textMuted = navy300;

  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);
}

class AppTheme {
  AppTheme._();

  static ThemeData get darkLuxuryTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.gold500,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.gold500,
        secondary: AppColors.gold300,
        surface: AppColors.surface,
        error: AppColors.error,
        onPrimary: AppColors.navy950,
        onSecondary: AppColors.navy950,
        onSurface: AppColors.textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.navy950,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: AppColors.card,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: AppColors.gold500.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.gold500,
          foregroundColor: AppColors.navy950,
          textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.navy900,
        hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.gold500.withValues(alpha: 0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.navy100.withValues(alpha: 0.2)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.gold500, width: 1.5),
        ),
      ),
    );
  }
}
