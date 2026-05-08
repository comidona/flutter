// ============================================================
// WIDGET 3: FeaturedCharacterWidget
//
// Patrón Riverpod: consumir un Provider DERIVADO
//
// Este widget no lee la lista entera de personajes —
// lee featuredCharacterProvider, un provider derivado que
// solo emite cuando el primer personaje cambia.
//
// Beneficio: si el usuario cambia el filtro, la lista
// filtrada se actualiza pero el personaje destacado NO cambia,
// por lo que ESTE widget NO se reconstruye. Performance 🚀
//
// Equivalencia con el paquete `provider`:
//   context.select<T, R>((p) => p.featured)
//     → ref.watch(featuredCharacterProvider)  (más limpio)
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/character.dart';
import '../providers/featured_character_provider.dart';
import '../theme/app_colors.dart';
import '../theme/status_colors.dart';

class FeaturedCharacterWidget extends ConsumerWidget {
  final void Function(Character character, String heroTag) onTap;

  const FeaturedCharacterWidget({super.key, required this.onTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.watch del provider derivado: solo reactiva a cambios
    // en el personaje destacado.
    final featured = ref.watch(featuredCharacterProvider);

    if (featured == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Row(
            children: [
              const Icon(Icons.star, color: AppColors.featuredAccent, size: 18),
              const SizedBox(width: 4),
              Text(
                'Personaje destacado',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => onTap(featured, 'featured-${featured.id}'),
          child: Card(
            clipBehavior: Clip.antiAlias,
            elevation: 4,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Row(
              children: [
                Hero(
                  tag: 'featured-${featured.id}',
                  child: Image.network(
                    featured.image,
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          featured.name,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        _StatusBadge(status: featured.status),
                        const SizedBox(height: 6),
                        Text(
                          featured.species,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${featured.episodeCount} episodios',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.grey),
                const SizedBox(width: 8),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final color = switch (status.toLowerCase()) {
      'alive' => Colors.green,
      'dead' => Colors.red,
      _ => Colors.grey,
    };

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(status, style: TextStyle(color: color, fontSize: 12)),
      ],
    );
  }
}
