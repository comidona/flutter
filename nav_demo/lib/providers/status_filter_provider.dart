// ============================================================
// PROVIDER 2: statusFilterProvider
//
// Tipo: NotifierProvider<T, State>
//
// Un Notifier es la forma moderna de manejar estado SIMPLE
// (síncrono) en Riverpod. El state es un valor mutable que
// dispara rebuilds automáticamente cuando cambia.
//
// Cuándo usar Notifier vs AsyncNotifier:
//   - Notifier       → estado síncrono (filtros, counters, toggles)
//   - AsyncNotifier  → estado que viene de una API/DB/Future
// ============================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';

class StatusFilterNotifier extends Notifier<String> {
  // build() retorna el estado inicial (no es async acá).
  @override
  String build() => 'all';

  // Mutaciones: simplemente asignamos a state.
  // NO hace falta notifyListeners() — Riverpod lo detecta.
  void setFilter(String status) {
    state = status;
  }
}

final statusFilterProvider =
    NotifierProvider<StatusFilterNotifier, String>(
  StatusFilterNotifier.new,
);
