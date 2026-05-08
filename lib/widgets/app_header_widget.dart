// ============================================================
// WIDGET 1: AppHeaderWidget
//
// Patrón Riverpod: ConsumerWidget + ref.watch
//
// ConsumerWidget es un StatelessWidget con un parámetro extra
// `ref` en el método build. Ese ref es lo que nos permite
// interactuar con los providers.
//
// Equivalencias con el paquete `provider`:
//   provider:  context.watch<T>()
//   riverpod:  ref.watch(miProvider)
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/characters_provider.dart';
import '../providers/filtered_characters_provider.dart';

class AppHeaderWidget extends ConsumerWidget {
  const AppHeaderWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Leemos dos providers distintos desde el mismo widget.
    // Cuando cualquiera de los dos emita un nuevo valor,
    // este widget se reconstruye automáticamente.
    final charactersAsync = ref.watch(charactersProvider);
    final filteredAsync = ref.watch(filteredCharactersProvider);

    // AsyncValue.when es la forma idiomática de manejar
    // los 3 estados: data, loading, error.
    final totalText = charactersAsync.when(
      data: (list) => '${list.length} cargados',
      loading: () => 'Cargando...',
      error: (_, __) => 'Error',
    );

    final shownText = filteredAsync.when(
      data: (list) => 'Mostrando: ${list.length}',
      loading: () => '...',
      error: (_, __) => '—',
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary,
            Theme.of(context).colorScheme.secondary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome, color: Colors.white, size: 28),
              const SizedBox(width: 8),
              Text(
                'Rick & Morty',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Explorador de personajes (con Riverpod)',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white70,
                ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _StatChip(icon: Icons.people, label: totalText),
              const SizedBox(width: 8),
              _StatChip(icon: Icons.filter_list, label: shownText),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _StatChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 14),
          const SizedBox(width: 4),
          Text(label,
              style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }
}
