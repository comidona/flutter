// ============================================================
// TEST: statusFilterProvider (NotifierProvider simple)
//
// Qué enseña:
//   - Cómo testear un Notifier usando ProviderContainer.
//   - Patrón: container.read(provider.notifier).metodo() →
//             container.read(provider) para verificar.
//   - addTearDown(container.dispose) para no leakear recursos.
//
// ProviderContainer es el equivalente a ProviderScope pero
// para tests — manejamos el ciclo de vida nosotros.
// ============================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nav_demo/providers/status_filter_provider.dart';

void main() {
  group('statusFilterProvider', () {
    test('estado inicial es "all"', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(statusFilterProvider), 'all');
    });

    test('setFilter("alive") actualiza el estado', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.read(statusFilterProvider.notifier).setFilter('alive');

      expect(container.read(statusFilterProvider), 'alive');
    });

    test('múltiples cambios sucesivos quedan reflejados', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final notifier = container.read(statusFilterProvider.notifier);

      notifier.setFilter('alive');
      notifier.setFilter('dead');
      notifier.setFilter('unknown');

      expect(container.read(statusFilterProvider), 'unknown');
    });
  });
}
