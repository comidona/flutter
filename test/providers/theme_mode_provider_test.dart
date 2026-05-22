// ============================================================
// TEST: themeModeProvider
//
// Qué enseña:
//   - Testear un Notifier con lógica de ciclo (toggle).
//   - Cómo verificar varias transiciones de estado en un test.
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nav_demo/providers/theme_mode_provider.dart';

void main() {
  group('themeModeProvider', () {
    test('estado inicial es ThemeMode.system', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(themeModeProvider), ThemeMode.system);
    });

    test('toggle cicla system → light → dark → system', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final notifier = container.read(themeModeProvider.notifier);

      notifier.toggle();
      expect(container.read(themeModeProvider), ThemeMode.light);

      notifier.toggle();
      expect(container.read(themeModeProvider), ThemeMode.dark);

      notifier.toggle();
      expect(container.read(themeModeProvider), ThemeMode.system);
    });

    test('set() asigna directamente un modo', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.read(themeModeProvider.notifier).set(ThemeMode.dark);

      expect(container.read(themeModeProvider), ThemeMode.dark);
    });
  });
}
