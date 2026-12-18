import 'package:material_ui/material_ui.dart';

import 'app_config.dart';

/// Ledger pine: Fraunces for the few display lines, Almarai for everything
/// that has to be read at arm's length, and one persimmon accent that only
/// ever marks a number or an action.
ThemeData buildTheme(String locale) {
  final isAr = locale == 'ar';
  final display = isAr ? 'Almarai' : 'Fraunces';
  final scheme = ColorScheme.fromSeed(
    seedColor: AppConfig.seed,
    brightness: Brightness.light,
  ).copyWith(
    primary: AppConfig.seed,
    secondary: AppConfig.accent,
    surface: AppConfig.paper,
    onSurface: AppConfig.ink,
    surfaceContainerHighest: AppConfig.mint,
  );
  final base = ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    fontFamily: 'Almarai',
    scaffoldBackgroundColor: AppConfig.paper,
  );
  final text = base.textTheme;
  TextStyle display_(TextStyle? from, {required double size, double height = 1.08}) =>
      (from ?? const TextStyle()).copyWith(
        fontFamily: display,
        fontSize: size,
        height: height,
        fontWeight: isAr ? FontWeight.w800 : FontWeight.w600,
        letterSpacing: isAr ? 0 : -0.6,
        color: AppConfig.ink,
      );
  return base.copyWith(
    textTheme: text.copyWith(
      displayLarge: display_(text.displayLarge, size: 40, height: 1.02),
      displayMedium: display_(text.displayMedium, size: 34),
      displaySmall: display_(text.displaySmall, size: 28),
      headlineMedium: display_(text.headlineMedium, size: 24),
      headlineSmall: display_(text.headlineSmall, size: 21, height: 1.18),
      titleLarge: text.titleLarge?.copyWith(
        fontWeight: FontWeight.w800,
        fontSize: 18,
        color: AppConfig.ink,
      ),
      titleMedium: text.titleMedium?.copyWith(
        fontWeight: FontWeight.w700,
        fontSize: 16,
        color: AppConfig.ink,
      ),
      titleSmall: text.titleSmall?.copyWith(
        fontWeight: FontWeight.w700,
        fontSize: 14,
        color: AppConfig.ink,
      ),
      bodyLarge: text.bodyLarge?.copyWith(
        height: 1.62,
        fontSize: 16,
        color: AppConfig.ink,
      ),
      bodyMedium: text.bodyMedium?.copyWith(
        height: 1.6,
        fontSize: 15,
        color: AppConfig.ink,
      ),
      bodySmall: text.bodySmall?.copyWith(
        height: 1.5,
        fontSize: 13,
        color: AppConfig.muted,
      ),
      labelLarge: text.labelLarge?.copyWith(
        fontWeight: FontWeight.w700,
        fontSize: 14,
      ),
      labelSmall: text.labelSmall?.copyWith(
        fontWeight: FontWeight.w800,
        fontSize: 11,
        letterSpacing: 0.8,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppConfig.paper,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      iconTheme: const IconThemeData(color: AppConfig.ink),
      titleTextStyle: TextStyle(
        fontFamily: 'Almarai',
        fontSize: 16,
        fontWeight: FontWeight.w800,
        color: AppConfig.ink,
      ),
    ),
    cardTheme: CardThemeData(
      color: AppConfig.card,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: AppConfig.hair),
      ),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: AppConfig.card,
      selectedColor: AppConfig.seed,
      labelStyle: base.textTheme.labelLarge,
      // The selected chip is the seed colour, so its label has to leave it:
      // without this the chosen business type reads as dark-on-dark and the
      // checklist looks broken at a glance.
      secondaryLabelStyle:
          base.textTheme.labelLarge?.copyWith(color: Colors.white),
      checkmarkColor: Colors.white,
      side: const BorderSide(color: AppConfig.hair),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppConfig.accent,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(54),
        textStyle: base.textTheme.titleMedium?.copyWith(color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppConfig.seed,
        minimumSize: const Size.fromHeight(54),
        side: const BorderSide(color: AppConfig.hair, width: 1.4),
        textStyle: base.textTheme.titleMedium,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppConfig.card,
      hintStyle: base.textTheme.bodyMedium?.copyWith(color: AppConfig.muted),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppConfig.hair),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppConfig.hair),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppConfig.seed, width: 1.6),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppConfig.card,
      indicatorColor: AppConfig.mint,
      height: 62,
      elevation: 0,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      labelTextStyle: WidgetStateProperty.all(
        base.textTheme.labelSmall?.copyWith(fontSize: 10.5, letterSpacing: 0.2),
      ),
    ),
    dividerTheme: const DividerThemeData(color: AppConfig.hair, thickness: 1),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppConfig.ink,
      contentTextStyle: base.textTheme.bodyMedium?.copyWith(color: Colors.white),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppConfig.accent,
      linearTrackColor: AppConfig.hair,
    ),
  );
}
