// ============================================================
// TEST: CharactersService
//
// Qué enseña:
//   - Cómo inyectar un MockClient en lugar de http.Client real.
//   - Por qué es valioso separar el service: lo testeamos SIN red.
//   - Testear casos de éxito Y de error.
//
// MockClient viene en `http/testing.dart` — no necesitamos
// agregar mocktail / mockito.
// ============================================================

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:nav_demo/services/characters_service.dart';

void main() {
  group('CharactersService.fetchCharacters', () {
    test('devuelve la lista cuando la API responde 200', () async {
      // Arrange: armamos un cliente fake que SIEMPRE devuelve
      // este JSON sin importar la request.
      final mockClient = MockClient((request) async {
        return http.Response(_validApiResponse, 200);
      });

      final service = CharactersService(client: mockClient);

      // Act
      final result = await service.fetchCharacters();

      // Assert
      expect(result, hasLength(2));
      expect(result.first.name, 'Rick Sanchez');
      expect(result.last.name, 'Morty Smith');
    });

    test('lanza Exception cuando la API responde con error', () async {
      final mockClient = MockClient((request) async {
        return http.Response('Internal Server Error', 500);
      });

      final service = CharactersService(client: mockClient);

      // expectLater + throwsA es la forma idiomática de
      // verificar excepciones en código async.
      await expectLater(
        service.fetchCharacters(),
        throwsA(isA<Exception>()),
      );
    });

    test('le pega a la URL correcta de la API', () async {
      late Uri requestedUri;

      final mockClient = MockClient((request) async {
        // Capturamos la URI que el service trató de llamar
        requestedUri = request.url;
        return http.Response(_validApiResponse, 200);
      });

      final service = CharactersService(client: mockClient);
      await service.fetchCharacters();

      expect(requestedUri.host, 'rickandmortyapi.com');
      expect(requestedUri.path, '/api/character');
    });
  });
}

const _validApiResponse = '''
{
  "info": {"count": 2},
  "results": [
    {
      "id": 1,
      "name": "Rick Sanchez",
      "status": "Alive",
      "species": "Human",
      "gender": "Male",
      "image": "https://example.com/1.jpg",
      "location": {"name": "Earth"},
      "origin": {"name": "Earth (C-137)"},
      "episode": ["e1", "e2"]
    },
    {
      "id": 2,
      "name": "Morty Smith",
      "status": "Alive",
      "species": "Human",
      "gender": "Male",
      "image": "https://example.com/2.jpg",
      "location": {"name": "Earth"},
      "origin": {"name": "Earth (C-137)"},
      "episode": ["e1"]
    }
  ]
}
''';
