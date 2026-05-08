// ============================================================
// WIDGET 2: StatusFilterWidget
//
// Patrón Riverpod: ref.watch + ref.read(.notifier)
//
// Regla de oro en Riverpod:
//   ref.watch(miProvider)          → LEER el state y suscribirse
//   ref.read(miProvider.notifier)  → LLAMAR métodos SIN suscribirse
//
// Equivalencias con el paquete `provider`:
//   context.watch<T>()  → ref.watch(miProvider)
//   context.read<T>()   → ref.read(miProvider.notifier)
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/status_filter_provider.dart';

class StatusFilterWidget extends ConsumerWidget {
  const StatusFilterWidget({super.key});

  static final _filters = [
    ('all', 'Todos', Icons.grid_view),
    ('alive', 'Vivos', Icons.favorite),
    ('dead', 'Muertos', Icons.sentiment_very_dissatisfied),
    ('unknown', 'Desconocido', Icons.help_outline),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.watch: el widget se reconstruye cuando cambia el filtro
    final selectedStatus = ref.watch(statusFilterProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            'Filtrar por status',
            style: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(color: Theme.of(context).colorScheme.primary),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _filters.map((filter) {
              final (value, label, icon) = filter;
              final isSelected = selectedStatus == value;

              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  avatar: Icon(icon, size: 16),
                  label: Text(label),
                  selected: isSelected,
                  onSelected: (_) {
                    // ref.read(...notifier) para llamar métodos.
                    // No nos suscribimos porque no necesitamos
                    // reconstruir nada aquí — solo disparar la acción.
                    ref
                        .read(statusFilterProvider.notifier)
                        .setFilter(value);
                  },
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
