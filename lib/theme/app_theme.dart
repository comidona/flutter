// ============================================================
// APP THEME — Constructor de ThemeData
//
// Centraliza la configuración del tema (light/dark).
// MaterialApp recibe los dos themes y un themeMode dinámico.
//
// Para modificar tipografías, formas de Card, AppBar, etc.,
// editá ESTE archivo. No toques widgets sueltos.
// ============================================================

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'status_colors.dart';

class AppTheme {
  AppTheme._();

  // ── Tema claro ───────────────────────────────────────────
  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.seed,
      brightness: Brightness.light,
    );
    return _baseTheme(colorScheme).copyWith(
      extensions: const [
        StatusColors(
          alive: AppColors.aliveLight,
          dead: AppColors.deadLight,
          unknown: AppColors.unknownLight,
        ),
      ],
    );
  }

  // ── Tema oscuro ──────────────────────────────────────────
  static ThemeData dark() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.seed,
      brightness: Brightness.dark,
    );
    return _baseTheme(colorScheme).copyWith(
      extensions: const [
        StatusColors(
          alive: AppColors.aliveDark,
          dead: AppColors.deadDark,
          unknown: AppColors.unknownDark,
        ),
      ],
    );
  }

  // ── Base compartida (light + dark heredan de acá) ────────
  static ThemeData _baseTheme(ColorScheme scheme) {
    return ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      // Acá podríamos definir cardTheme, appBarTheme, textTheme...
      cardTheme: CardThemeData(
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
