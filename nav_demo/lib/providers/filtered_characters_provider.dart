// ============================================================
// PROVIDER 3: filteredCharactersProvider
//
// Tipo: Provider<T>  (provider derivado / computado)
//
// Este es uno de los patrones más poderosos de Riverpod:
// COMBINAR providers para crear estado derivado.
//
// Este provider NO tiene estado propio. Se recalcula
// automáticamente cuando CUALQUIERA de sus ref.watch cambia.
//
// Si cambia la lista de personajes  → se recalcula.
// Si cambia el filtro seleccionado  → se recalcula.
//
// Así separamos responsabilidades:
//   - charactersProvider    → datos crudos de la API
//   - statusFilterProvider  → qué filtro está activo
//   - filteredCharacters... → combina ambos
// ============================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/character.dart';
import 'characters_provider.dart';
import 'status_filter_provider.dart';

final filteredCharactersProvider =
    Provider<AsyncValue<List<Character>>>((ref) {
  // ref.watch dentro de un Provider: reactividad automática.
  final charactersAsync = ref.watch(charactersProvider);
  final filter = ref.watch(statusFilterProvider);

  // whenData mantiene el estado (loading/error) y transforma
  // solo los datos cuando están disponibles.
  return charactersAsync.whenData((list) {
    if (filter == 'all') return list;
    return list.where((c) => c.status.toLowerCase() == filter).toList();
  });
});
