// ============================================================
// TEST: charactersProvider (AsyncNotifierProvider) — EL JOYITA
//
// Qué enseña:
//   - Cómo SOBRESCRIBIR un provider con override en tests.
//   - Por qué la inyección de dependencias del service paga:
//     reemplazamos el service real por un fake sin tocar el
//     notifier — su código no cambia para nada.
//   - Cómo manejar AsyncValue en tests (.future, .hasValue, .hasError).
// ============================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nav_demo/providers/characters_provider.dart';
import 'package:nav_demo/services/characters_service.dart';

import '../_helpers.dart';

void main() {
  group('charactersProvider', () {
    test('emite AsyncData con la lista que devuelve el service', () async {
      // Arrange: armamos un fake con 2 personajes
      final fakeData = [
        testCharacter(id: 1, name: 'Rick', status: 'Alive'),
        testCharacter(id: 2, name: 'Morty', status: 'Alive'),
      ];

      // Override: cuando el notifier pida charactersServiceProvider,
      // Riverpod le entrega NUESTRO fake en vez del real.
      final container = ProviderContainer(
        overrides: [
          charactersServiceProvider
              .overrideWithValue(FakeCharactersService.withData(fakeData)),
        ],
      );
      addTearDown(container.dispose);

      // Act: esperamos a que el AsyncNotifier termine.
      // .future devuelve un Future con el valor cuando llega data.
      final result = await container.read(charactersProvider.future);

      // Assert
      expect(result, hasLength(2));
      expect(result.first.name, 'Rick');
      expect(container.read(charactersProvider).hasValue, isTrue);
    });

    test('emite AsyncError cuando el service lanza excepción', () async {
      final container = ProviderContainer(
        overrides: [
          charactersServiceProvider.overrideWithValue(
            FakeCharactersService.withError(Exception('network down')),
          ),
        ],
      );
      addTearDown(container.dispose);

      // Esperamos a que termine la primera ejecución (con error).
      // try/catch porque .future relanza la excepción.
      try {
        await container.read(charactersProvider.future);
      } catch (_) {
        // esperado
      }

      final state = container.read(charactersProvider);
      expect(state.hasError, isTrue);
      expect(state.hasValue, isFalse);
    });

    test('estado inicial es AsyncLoading', () {
      final container = ProviderContainer(
        overrides: [
          charactersServiceProvider
              .overrideWithValue(FakeCharactersService.withData([])),
        ],
      );
      addTearDown(container.dispose);

      // Justo después del primer read, todavía no terminó el build()
      expect(container.read(charactersProvider).isLoading, isTrue);
    });
  });
}
