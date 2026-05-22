// ============================================================
// TEST: filteredCharactersProvider (Provider derivado)
//
// Qué enseña:
//   - Cómo testear la COMPOSICIÓN de providers.
//   - Cambiar un provider y verificar que otro reacciona.
//   - Demuestra que el provider derivado se recalcula
//     automáticamente cuando cambian sus dependencias.
// ============================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nav_demo/providers/characters_provider.dart';
import 'package:nav_demo/providers/filtered_characters_provider.dart';
import 'package:nav_demo/providers/status_filter_provider.dart';
import 'package:nav_demo/services/characters_service.dart';

import '../_helpers.dart';

void main() {
  group('filteredCharactersProvider', () {
    late ProviderContainer container;

    setUp(() async {
      // Fake data con los 3 status diferentes
      final fakeData = [
        testCharacter(id: 1, name: 'Rick', status: 'Alive'),
        testCharacter(id: 2, name: 'Birdperson', status: 'Dead'),
        testCharacter(id: 3, name: 'Mystery', status: 'unknown'),
      ];

      container = ProviderContainer(
        overrides: [
          charactersServiceProvider
              .overrideWithValue(FakeCharactersService.withData(fakeData)),
        ],
      );
      addTearDown(container.dispose);

      // Esperamos a que la lista esté cargada antes de testear filtros
      await container.read(charactersProvider.future);
    });

    test('con filtro "all" devuelve todos los personajes', () {
      final result = container.read(filteredCharactersProvider).value!;
      expect(result, hasLength(3));
    });

    test('con filtro "alive" devuelve solo los vivos', () {
      container.read(statusFilterProvider.notifier).setFilter('alive');

      final result = container.read(filteredCharactersProvider).value!;
      expect(result, hasLength(1));
      expect(result.first.name, 'Rick');
    });

    test('con filtro "dead" devuelve solo los muertos', () {
      container.read(statusFilterProvider.notifier).setFilter('dead');

      final result = container.read(filteredCharactersProvider).value!;
      expect(result, hasLength(1));
      expect(result.first.name, 'Birdperson');
    });

    test('filtro es case-insensitive', () {
      // Los Characters tienen status 'Alive' (con A mayúscula).
      // El filtro guarda 'alive' (lowercase). Debe funcionar igual.
      container.read(statusFilterProvider.notifier).setFilter('alive');

      final result = container.read(filteredCharactersProvider).value!;
      expect(result, isNotEmpty);
    });

    test('cambiar el filtro hace que el derivado se recalcule', () {
      // Filtro inicial: all → 3
      expect(container.read(filteredCharactersProvider).value, hasLength(3));

      // Cambia a alive → 1
      container.read(statusFilterProvider.notifier).setFilter('alive');
      expect(container.read(filteredCharactersProvider).value, hasLength(1));

      // Cambia a dead → 1
      container.read(statusFilterProvider.notifier).setFilter('dead');
      expect(container.read(filteredCharactersProvider).value, hasLength(1));

      // Vuelve a all → 3
      container.read(statusFilterProvider.notifier).setFilter('all');
      expect(container.read(filteredCharactersProvider).value, hasLength(3));
    });
  });
}
