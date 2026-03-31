import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const background = Color(0xFF090909);
  static const backgroundElevated = Color(0xFF101010);
  static const surface = Color(0xFF161616);
  static const surfaceStrong = Color(0xFF1C1C1C);
  static const surfaceMuted = Color(0xFF252525);
  static const surfaceSoft = Color(0xFF2C2C2C);
  static const border = Color(0x1FFFFFFF);
  static const text = Color(0xFFF7F7F7);
  static const textMuted = Color(0xFF929292);
  static const accent = Color(0xFF22E4B8);
  static const accentSoft = Color(0x1F22E4B8);
  static const emerald = Color(0xFF19D1FF);
  static const gold = Color(0xFFFFC766);
  static const mint = Color(0xFF66F5FF);
  static const danger = Color(0xFFFF5E69);
  static const shadow = Color(0x66000000);
}

class AppGradients {
  static const backdrop = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF101010), AppColors.background, Color(0xFF060606)],
  );

  static const hero = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF242424), Color(0xFF171717), Color(0xFF101010)],
  );

  static const neon = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [AppColors.accent, AppColors.emerald],
  );

  static const warmPhoto = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x33FFB347), Color(0x221A1A1A), Color(0xEE060606)],
    stops: [0, 0.35, 1],
  );

  static const coolPhoto = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x2210C3FF), Color(0x221A1A1A), Color(0xEE050505)],
    stops: [0, 0.35, 1],
  );
}

ThemeData buildAppTheme() {
  final base = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accent,
      secondary: AppColors.emerald,
      surface: AppColors.surfaceStrong,
      error: AppColors.danger,
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
      },
    ),
  );

  final textTheme = GoogleFonts.manropeTextTheme(base.textTheme).copyWith(
    displayMedium: GoogleFonts.sora(
      fontSize: 42,
      fontWeight: FontWeight.w700,
      color: AppColors.text,
      height: 0.96,
      letterSpacing: -1.8,
    ),
    displaySmall: GoogleFonts.sora(
      fontSize: 32,
      fontWeight: FontWeight.w700,
      color: AppColors.text,
      height: 1,
      letterSpacing: -1.4,
    ),
    headlineMedium: GoogleFonts.sora(
      fontSize: 22,
      fontWeight: FontWeight.w700,
      color: AppColors.text,
      height: 1.12,
      letterSpacing: -0.7,
    ),
    titleLarge: GoogleFonts.sora(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: AppColors.text,
      height: 1.18,
      letterSpacing: -0.45,
    ),
    titleMedium: GoogleFonts.sora(
      fontSize: 15,
      fontWeight: FontWeight.w600,
      color: AppColors.text,
      height: 1.18,
      letterSpacing: -0.2,
    ),
    bodyLarge: GoogleFonts.manrope(
      fontSize: 15,
      fontWeight: FontWeight.w600,
      color: AppColors.text,
      height: 1.35,
    ),
    bodyMedium: GoogleFonts.manrope(
      fontSize: 13,
      fontWeight: FontWeight.w600,
      color: AppColors.textMuted,
      height: 1.42,
    ),
    labelLarge: GoogleFonts.manrope(
      fontSize: 14,
      fontWeight: FontWeight.w800,
      color: AppColors.text,
      letterSpacing: 0,
    ),
  );

  return base.copyWith(
    textTheme: textTheme,
    appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent),
    dividerColor: AppColors.border,
    splashColor: AppColors.accentSoft,
    highlightColor: Colors.transparent,
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.surfaceStrong,
      contentTextStyle: GoogleFonts.manrope(
        color: AppColors.text,
        fontWeight: FontWeight.w700,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      behavior: SnackBarBehavior.floating,
      elevation: 0,
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.accent,
      linearTrackColor: AppColors.surfaceMuted,
      circularTrackColor: AppColors.surfaceMuted,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceStrong,
      hintStyle: textTheme.bodyMedium,
      prefixIconColor: AppColors.textMuted,
      suffixIconColor: AppColors.textMuted,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: AppColors.accent),
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? Colors.white
            : AppColors.surfaceStrong,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? AppColors.accent
            : AppColors.surfaceSoft,
      ),
      trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.background,
        minimumSize: const Size(0, 56),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        textStyle: GoogleFonts.manrope(
          fontSize: 15,
          fontWeight: FontWeight.w800,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.text,
        side: const BorderSide(color: AppColors.border),
        minimumSize: const Size(0, 56),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        textStyle: GoogleFonts.manrope(
          fontSize: 14,
          fontWeight: FontWeight.w800,
        ),
      ),
    ),
    chipTheme: ChipThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      side: BorderSide.none,
      backgroundColor: AppColors.surfaceStrong,
      selectedColor: AppColors.accent,
      labelStyle: GoogleFonts.manrope(
        color: AppColors.text,
        fontWeight: FontWeight.w700,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
    ),
  );
}
