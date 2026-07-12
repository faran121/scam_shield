import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);
final largeTextProvider = StateProvider<bool>((ref) => false);
final highContrastProvider = StateProvider<bool>((ref) => false);

extension ScamShieldColorSchemeX on ColorScheme {
  Color mutedSurface(int lightAlpha) {
    final alpha = brightness == Brightness.dark
        ? (lightAlpha * 1.8).clamp(0, 255).round()
        : lightAlpha;
    return onSurface.withAlpha(alpha);
  }
}

abstract final class AppSpacing {
  static const xs = 6.0;
  static const sm = 10.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;
}

abstract final class AppRadius {
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 18.0;
}

abstract final class ScamShieldTheme {
  static const _seed = Color(0xFF236A68);

  static ThemeData light({bool highContrast = false}) =>
      _theme(Brightness.light, highContrast: highContrast);
  static ThemeData dark({bool highContrast = false}) =>
      _theme(Brightness.dark, highContrast: highContrast);

  static ThemeData _theme(Brightness brightness, {required bool highContrast}) {
    final scheme =
        ColorScheme.fromSeed(seedColor: _seed, brightness: brightness).copyWith(
          primary: brightness == Brightness.light
              ? const Color(0xFF1E6865)
              : const Color(0xFF83D8D1),
          secondary: brightness == Brightness.light
              ? const Color(0xFF8B4D2C)
              : const Color(0xFFFFC0A1),
          tertiary: brightness == Brightness.light
              ? const Color(0xFF5D5FA7)
              : const Color(0xFFC7C8FF),
          surface: brightness == Brightness.light
              ? highContrast
                    ? Colors.white
                    : const Color(0xFFF8FAF8)
              : highContrast
              ? Colors.black
              : const Color(0xFF101615),
          onSurface: brightness == Brightness.light
              ? const Color(0xFF101817)
              : const Color(0xFFEAF2EF),
          outline: brightness == Brightness.light
              ? highContrast
                    ? const Color(0xFF1F3431)
                    : const Color(0xFF667A76)
              : highContrast
              ? const Color(0xFFEAF2EF)
              : const Color(0xFF92A9A5),
          outlineVariant: brightness == Brightness.light
              ? const Color(0xFFCAD8D4)
              : const Color(0xFF3C4B48),
        );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      fontFamily: 'Roboto',
    );

    return base.copyWith(
      textTheme: base.textTheme.apply(
        bodyColor: scheme.onSurface,
        displayColor: scheme.onSurface,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerHighest,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
