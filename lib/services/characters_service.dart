// ============================================================
// SERVICE: CharactersService
//
// Esta capa se encarga de UNA sola cosa: hablar con la API.
//   - Arma la URL
//   - Hace la request HTTP
//   - Parsea el JSON
//   - Devuelve objetos Dart (modelos)
//
// NO maneja estado, NO maneja loading, NO maneja errores de UI.
// Si algo falla, lanza una excepción — el Notifier la captura.
//
// Ventajas de esta separación:
//   1. Testeable: se puede mockear el servicio en tests.
//   2. Reutilizable: cualquier provider o widget puede usarlo.
//   3. Intercambiable: si mañana cambiamos REST por GraphQL,
//      solo tocamos este archivo.
// ============================================================

import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../models/character.dart';

class CharactersService {
  static const _baseUrl = 'https://rickandmortyapi.com/api';

  // El client http se inyecta opcionalmente — así en tests
  // podemos pasar un MockClient sin tocar esta clase.
  final http.Client _client;
  CharactersService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<Character>> fetchCharacters() async {
    final uri = Uri.parse('$_baseUrl/character');
    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Error ${response.statusCode} al cargar personajes');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final results = data['results'] as List<dynamic>;
    return results.map((json) => Character.fromJson(json)).toList();
  }
}

// ── Provider del servicio (inyección de dependencias) ────────
//
// En Riverpod, la forma idiomática de inyectar dependencias
// es exponerlas como providers. Así cualquier notifier puede
// hacer ref.read(charactersServiceProvider) para obtenerlo.
//
// Beneficio: en tests podemos sobrescribirlo con override:
//   ProviderScope(
//     overrides: [
//       charactersServiceProvider.overrideWithValue(FakeService()),
//     ],
//   )
// ─────────────────────────────────────────────────────────────
final charactersServiceProvider = Provider<CharactersService>((ref) {
  return CharactersService();
});
