// ============================================================
// PROVIDER 1: charactersProvider
//
// Tipo: AsyncNotifierProvider<T, Data>
//
// Responsabilidad ÚNICA: manejar el ESTADO de la lista.
// La llamada HTTP está delegada a CharactersService.
//
// Este notifier:
//   - NO sabe de URLs ni JSON.
//   - NO sabe de http.Client.
//   - Solo sabe: "pedirle al servicio y exponerlo como estado".
//
// Este es el patrón Service + Notifier (similar a
// Repository + ViewModel en otras arquitecturas).
// ============================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/character.dart';
import '../services/characters_service.dart';

class CharactersNotifier extends AsyncNotifier<List<Character>> {
  // build() se ejecuta automáticamente la primera vez que
  // alguien hace ref.watch(charactersProvider).
  @override
  Future<List<Character>> build() async {
    // ref.read(otroProvider) → obtenemos el servicio inyectado.
    // Esto es dependency injection a la Riverpod.
    final service = ref.read(charactersServiceProvider);
    return service.fetchCharacters();
  }

  // Refrescar manualmente. Alternativa desde la UI:
  //   ref.invalidate(charactersProvider)
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() {
      final service = ref.read(charactersServiceProvider);
      return service.fetchCharacters();
    });
  }
}

final charactersProvider =
    AsyncNotifierProvider<CharactersNotifier, List<Character>>(
  CharactersNotifier.new,
);
