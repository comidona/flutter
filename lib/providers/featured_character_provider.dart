// ============================================================
// PROVIDER 4: featuredCharacterProvider
//
// Tipo: Provider<T?>  (otro provider derivado)
//
// Expone solo el primer personaje como "destacado".
// El widget que lo use solo se reconstruirá cuando cambie
// ESTE valor específico, no cuando cambie toda la lista.
//
// Esto reemplaza el patrón `context.select` del paquete provider.
// En Riverpod la regla es: crea un provider derivado más pequeño
// en lugar de seleccionar dentro del widget.
// ============================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/character.dart';
import 'characters_provider.dart';

final featuredCharacterProvider = Provider<Character?>((ref) {
  final charactersAsync = ref.watch(charactersProvider);

  // valueOrNull: devuelve el valor si hay, o null si está
  // cargando o hubo error.
  final list = charactersAsync.valueOrNull;
  if (list == null || list.isEmpty) return null;
  return list.first;
});
