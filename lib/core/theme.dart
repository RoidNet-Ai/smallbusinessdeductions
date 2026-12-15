import 'package:material_ui/material_ui.dart';

import 'app_config.dart';

/// Aubergine ink, warm paper, gold for the one number that matters.
ThemeData buildTheme(String locale) {
  final isAr = locale == 'ar';
  final scheme = ColorScheme.fromSeed(
    seedColor: AppConfig.seed,
    brightness: Brightness.light,
  ).copyWith(
    primary: AppConfig.seed,
    secondary: AppConfig.accent,
    surface: AppConfig.paper,
    onSurface: const Color(0xFF201A24),
    surfaceContainerHighest: const Color(0xFFEFE6DA),
  );
  final base = ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    fontFamily: 'Almarai',
    scaffoldBackgroundColor: AppConfig.paper,
  );
  final text = base.textTheme;
  return base.copyWith(
    textTheme: text.copyWith(
      displaySmall: text.displaySmall?.copyWith(
        fontWeight: FontWeight.w800,
        height: 1.12,
        letterSpacing: isAr ? 0 : -0.4,
      ),
      headlineSmall: text.headlineSmall?.copyWith(
        fontWeight: FontWeight.w800,
        height: 1.2,
      ),
      titleLarge: text.titleLarge?.copyWith(fontWeight: FontWeight.w800),
      titleMedium: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
      bodyMedium: text.bodyMedium?.copyWith(height: 1.55, fontSize: 15),
      bodyLarge: text.bodyLarge?.copyWith(height: 1.6, fontSize: 16),
      labelLarge: text.labelLarge?.copyWith(fontWeight: FontWeight.w700),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppConfig.paper,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: base.textTheme.titleLarge?.copyWith(
        color: AppConfig.seed,
        fontWeight: FontWeight.w800,
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFE7DDCE)),
      ),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: const Color(0xFFF2EADD),
      selectedColor: AppConfig.seed,
      labelStyle: base.textTheme.labelLarge,
      side: BorderSide.none,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppConfig.seed,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(52),
        textStyle: base.textTheme.titleMedium,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppConfig.seed,
        minimumSize: const Size.fromHeight(52),
        side: const BorderSide(color: Color(0xFFD3C7B4)),
        textStyle: base.textTheme.titleMedium,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE2D8C8)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE2D8C8)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppConfig.seed, width: 1.6),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: const Color(0xFFEDE3D3),
      height: 68,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      labelTextStyle: WidgetStateProperty.all(
        base.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w700),
      ),
    ),
    dividerTheme: const DividerThemeData(color: Color(0xFFEBE2D3), thickness: 1),
  );
}
