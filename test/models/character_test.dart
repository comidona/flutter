// ============================================================
// TEST: Character model
//
// Qué enseña:
//   - Unit test puro de un modelo de datos.
//   - Cómo verificar un factory constructor (.fromJson).
//   - group() para agrupar tests relacionados.
// ============================================================

import 'package:flutter_test/flutter_test.dart';
import 'package:nav_demo/models/character.dart';

void main() {
  group('Character.fromJson', () {
    test('parsea correctamente un JSON válido de la API', () {
      // Arrange: armamos un JSON como el que devuelve Rick & Morty API
      final json = {
        'id': 1,
        'name': 'Rick Sanchez',
        'status': 'Alive',
        'species': 'Human',
        'gender': 'Male',
        'image': 'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
        'location': {'name': 'Citadel of Ricks'},
        'origin': {'name': 'Earth (C-137)'},
        'episode': ['ep1', 'ep2', 'ep3'],
      };

      // Act
      final character = Character.fromJson(json);

      // Assert
      expect(character.id, 1);
      expect(character.name, 'Rick Sanchez');
      expect(character.status, 'Alive');
      expect(character.species, 'Human');
      expect(character.gender, 'Male');
      expect(character.location, 'Citadel of Ricks');
      expect(character.origin, 'Earth (C-137)');
      expect(character.episodeCount, 3);
    });

    test('episodeCount es 0 si la lista de episodios está vacía', () {
      final json = _baseJson()..['episode'] = <String>[];
      expect(Character.fromJson(json).episodeCount, 0);
    });

    test('extrae location.name y origin.name (no el objeto entero)', () {
      final json = _baseJson()
        ..['location'] = {'name': 'Earth', 'url': 'http://...'}
        ..['origin'] = {'name': 'Mars', 'url': 'http://...'};

      final character = Character.fromJson(json);

      // El modelo guarda solo el nombre, descarta la URL
      expect(character.location, 'Earth');
      expect(character.origin, 'Mars');
    });

    test('asigna un color basado en el ID', () {
      // El mismo ID siempre debe dar el mismo color (determinístico)
      final a = Character.fromJson(_baseJson()..['id'] = 5);
      final b = Character.fromJson(_baseJson()..['id'] = 5);
      expect(a.color, b.color);
    });
  });
}

/// JSON mínimo válido para reutilizar en varios tests
Map<String, dynamic> _baseJson() => {
      'id': 1,
      'name': 'Test',
      'status': 'unknown',
      'species': 'Human',
      'gender': 'Female',
      'image': 'x',
      'location': {'name': 'x'},
      'origin': {'name': 'x'},
      'episode': ['e1'],
    };
