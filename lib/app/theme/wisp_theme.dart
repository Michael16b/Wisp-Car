import 'package:flutter/material.dart';

class WispColors {
  static const background = Color(0xFF0B1220);
  static const surface = Color(0xFF151F30);
  static const surfaceLight = Color(0xFFF5F7FA);
  static const accent = Color(0xFF36D399);
  static const cyan = Color(0xFF55C8E8);
  static const textDark = Color(0xFFF5F7FA);
  static const textSecondaryDark = Color(0xFFA7B2C4);
  static const textLight = Color(0xFF152033);
  static const textSecondaryLight = Color(0xFF64748B);
  static const danger = Color(0xFFF87171);
  static const warning = Color(0xFFFBBF24);
}

class WispTheme {
  static ThemeData dark() {
    final colorScheme = const ColorScheme.dark(
      surface: WispColors.surface,
      primary: WispColors.accent,
      secondary: WispColors.cyan,
      error: WispColors.danger,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: WispColors.background,
      canvasColor: WispColors.surface,
      dividerTheme: const DividerThemeData(color: Color(0xFF273449)),
      popupMenuTheme: PopupMenuThemeData(
        color: const Color(0xFF1A2638),
        surfaceTintColor: Colors.transparent,
        elevation: 18,
        shadowColor: Colors.black.withValues(alpha: .28),
        menuPadding: const EdgeInsets.symmetric(vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: Color(0xFF314158)),
        ),
        textStyle: const TextStyle(
          color: WispColors.textDark,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        iconColor: WispColors.textSecondaryDark,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: WispColors.background,
        foregroundColor: WispColors.textDark,
        elevation: 0,
        centerTitle: false,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: WispColors.surface,
        indicatorColor: WispColors.accent.withValues(alpha: 0.14),
        height: 72,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            color: selected ? WispColors.accent : WispColors.textSecondaryDark,
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? WispColors.accent : WispColors.textSecondaryDark,
            size: 24,
          );
        }),
      ),
      cardTheme: CardThemeData(
        color: WispColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: Color(0xFF273449)),
        ),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: WispColors.textDark,
          fontSize: 28,
          fontWeight: FontWeight.w700,
        ),
        titleLarge: TextStyle(
          color: WispColors.textDark,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
        bodyLarge: TextStyle(color: WispColors.textDark),
        bodyMedium: TextStyle(color: WispColors.textSecondaryDark),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: WispColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        labelStyle: const TextStyle(color: WispColors.textSecondaryDark),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFF273449)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFF273449)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: WispColors.accent, width: 1.5),
        ),
      ),
    );
  }

  static ThemeData light() {
    final colorScheme = const ColorScheme.light(
      surface: WispColors.surfaceLight,
      primary: Color(0xFF168F64),
      secondary: Color(0xFF1684A5),
      error: WispColors.danger,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: WispColors.surfaceLight,
      popupMenuTheme: PopupMenuThemeData(
        color: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 14,
        shadowColor: const Color(0xFF152033).withValues(alpha: .14),
        menuPadding: const EdgeInsets.symmetric(vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        textStyle: const TextStyle(
          color: WispColors.textLight,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        iconColor: WispColors.textSecondaryLight,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: WispColors.surfaceLight,
        foregroundColor: WispColors.textLight,
        elevation: 0,
        centerTitle: false,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFF168F64), width: 1.5),
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: WispColors.textLight,
          fontSize: 28,
          fontWeight: FontWeight.w700,
        ),
        titleLarge: TextStyle(
          color: WispColors.textLight,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
        bodyLarge: TextStyle(color: WispColors.textLight),
        bodyMedium: TextStyle(color: WispColors.textSecondaryLight),
      ),
    );
  }
}
