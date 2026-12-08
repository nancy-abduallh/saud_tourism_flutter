import 'package:material_ui/material_ui.dart';

class AppColors {
  AppColors._();

  static const Color navy950 = Color(0xFF060D1F);
  static const Color navy900 = Color(0xFF0A1631);
  static const Color navy800 = Color(0xFF0E1D40);
  static const Color navy700 = Color(0xFF142857);
  static const Color navy600 = Color(0xFF1C3578);
  static const Color navy500 = Color(0xFF2C4A98);
  static const Color navy400 = Color(0xFF4D6EBD);
  static const Color navy300 = Color(0xFF7F98D6);
  static const Color navy200 = Color(0xFFB3C3EA);
  static const Color navy100 = Color(0xFFD9E1F5);
  static const Color navy50 = Color(0xFFEEF2FB);

  static const Color gold50 = Color(0xFFFDF9EC);
  static const Color gold100 = Color(0xFFF9EFC9);
  static const Color gold200 = Color(0xFFF3E2A5);
  static const Color gold300 = Color(0xFFE8CF8A);
  static const Color gold400 = Color(0xFFD9B563);
  static const Color gold500 = Color(0xFFC9A24B);
  static const Color gold600 = Color(0xFFA8812F);
  static const Color gold700 = Color(0xFF86641F);

  static const Color slate50 = Color(0xFFF8FAFC);
  static const Color slate100 = Color(0xFFF1F5F9);
  static const Color slate200 = Color(0xFFE2E8F0);
  static const Color slate400 = Color(0xFF94A3B8);
  static const Color slate500 = Color(0xFF64748B);
  static const Color slate600 = Color(0xFF475569);
  static const Color slate700 = Color(0xFF334155);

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

  // Extra tones used by the live banner / nav on the web
  static const Color emerald400 = Color(0xFF34D399);
  static const Color emerald500 = Color(0xFF10B981);
  static const Color emerald600 = Color(0xFF059669);
  static const Color amber400 = Color(0xFFFBBF24);
  static const Color amber500 = Color(0xFFF59E0B);
  static const Color amber950 = Color(0xFF451A03);
  static const Color red200 = Color(0xFFFECACA);
  static const Color red400 = Color(0xFFF87171);
  static const Color red500 = Color(0xFFEF4444);
  static const Color red600 = Color(0xFFDC2626);
  static const Color red950 = Color(0xFF450A0A);
  static const Color rose600 = Color(0xFFE11D48);
  static const Color blue200 = Color(0xFFBFDBFE);
  static const Color blue400 = Color(0xFF60A5FA);
  static const Color blue600 = Color(0xFF2563EB);
  static const Color blue950 = Color(0xFF172554);
}

class AppFonts {
  AppFonts._();
  static const String body = 'Tajawal';
  static const String display = 'Cairo';
}

class AppMotion {
  AppMotion._();
  /// Same easing as the web (cubic-bezier .22, 1, .36, 1)
  static const Curve ease = Cubic(0.22, 1, 0.36, 1);
}

class AppGradients {
  AppGradients._();

  static const LinearGradient gold = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFF0B8),
      Color(0xFFF3D37A),
      Color(0xFFDFB34F),
      Color(0xFFF9E59D),
    ],
    stops: [0, 0.3, 0.65, 1],
  );

  static const LinearGradient navy = LinearGradient(
    begin: Alignment(-0.36, -1),
    end: Alignment(0.36, 1),
    colors: [Color(0xFF0E1D40), Color(0xFF0A1631), Color(0xFF060D1F)],
    stops: [0, 0.55, 1],
  );
}

class AppShadows {
  AppShadows._();

  static final List<BoxShadow> gold = [
    BoxShadow(
      color: AppColors.gold500.withValues(alpha: 0.55),
      blurRadius: 30,
      spreadRadius: -10,
      offset: const Offset(0, 10),
    ),
  ];

  static final List<BoxShadow> goldLg = [
    BoxShadow(
      color: AppColors.gold500.withValues(alpha: 0.65),
      blurRadius: 40,
      spreadRadius: -10,
      offset: const Offset(0, 18),
    ),
  ];
}

class AppTheme {
  AppTheme._();

  static ThemeData get darkLuxuryTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: AppFonts.body,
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