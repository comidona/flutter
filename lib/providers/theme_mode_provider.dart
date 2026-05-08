// ============================================================
// PROVIDER 5: themeModeProvider
//
// Tipo: NotifierProvider<ThemeModeNotifier, ThemeMode>
//
// Permite cambiar el tema (light / dark / system) en runtime.
// MaterialApp escucha este provider y se reconstruye solo
// cuando el modo cambia.
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.system;

  /// Cicla entre system → light → dark → system.
  void toggle() {
    state = switch (state) {
      ThemeMode.system => ThemeMode.light,
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.system,
    };
  }

  void set(ThemeMode mode) => state = mode;
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);
