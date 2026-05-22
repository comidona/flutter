// ============================================================
// HELPERS DE TEST
//
// Pequeñas utilidades compartidas entre todos los tests:
//   - testCharacter(): fábrica para crear Characters fakes
//   - FakeCharactersService: implementación stub del service
//
// Tenerlos en un archivo aparte evita repetir setup en cada test.
// ============================================================

import 'package:nav_demo/models/character.dart';
import 'package:nav_demo/services/characters_service.dart';

/// Crea un Character con valores por defecto.
/// Cualquier campo puede ser override por named arg.
Character testCharacter({
  int id = 1,
  String name = 'Test',
  String status = 'Alive',
  String species = 'Human',
  String gender = 'Male',
  int episodeCount = 1,
}) {
  return Character(
    id: id,
    name: name,
    status: status,
    species: species,
    gender: gender,
    image: 'https://example.com/$id.jpg',
    location: 'Earth',
    origin: 'Earth (C-137)',
    episodeCount: episodeCount,
    color: 0xFF000000,
  );
}

/// Fake del CharactersService.
/// Permite simular éxito (devuelve lista) o error (lanza excepción).
///
/// Esto es lo que hace posible testear el AsyncNotifier
/// sin pegarle a la API real.
class FakeCharactersService extends CharactersService {
  final List<Character>? _data;
  final Object? _error;

  FakeCharactersService.withData(List<Character> data)
      : _data = data,
        _error = null;

  FakeCharactersService.withError(Object error)
      : _data = null,
        _error = error;

  @override
  Future<List<Character>> fetchCharacters() async {
    if (_error != null) throw _error;
    return _data!;
  }
}
