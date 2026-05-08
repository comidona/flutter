// ============================================================
// WIDGET 4: CharactersListWidget
//
// Patrón Riverpod: AsyncValue.when(data, loading, error)
//
// El gran reemplazo del `Consumer<T>` del paquete provider.
// En Riverpod, cuando trabajamos con datos async, no necesitamos
// variables booleanas isLoading / error — todo está encapsulado
// en AsyncValue<T>.
//
// .when() nos obliga (a nivel de compilador) a manejar los
// 3 estados posibles: data, loading, error.
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/character.dart';
import '../providers/characters_provider.dart';
import '../providers/filtered_characters_provider.dart';
import '../theme/status_colors.dart';

class CharactersListWidget extends ConsumerWidget {
  final void Function(Character character, String heroTag) onCharacterTap;

  const CharactersListWidget({super.key, required this.onCharacterTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Consumimos el provider derivado (lista filtrada async).
    final filteredAsync = ref.watch(filteredCharactersProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            'Todos los personajes',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                ),
          ),
        ),

        // .when fuerza a manejar los 3 estados:
        filteredAsync.when(
          loading: () => const Center(
            child: Padding(
              padding: EdgeInsets.all(40),
              child: CircularProgressIndicator(),
            ),
          ),

          error: (err, _) => _ErrorView(
            error: err.toString(),
            // ref.invalidate reinicia el provider → vuelve a llamar build()
            onRetry: () => ref.invalidate(charactersProvider),
          ),

          data: (characters) {
            if (characters.isEmpty) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: Text('No hay personajes con ese filtro'),
                ),
              );
            }

            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 160,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),
              itemCount: characters.length,
              itemBuilder: (context, index) {
                final character = characters[index];
                final heroTag = 'list-${character.id}';
                return _CharacterCard(
                  character: character,
                  heroTag: heroTag,
                  onTap: () => onCharacterTap(character, heroTag),
                );
              },
            );
          },
        ),
      ],
    );
  }
}

class _CharacterCard extends StatelessWidget {
  final Character character;
  final String heroTag;
  final VoidCallback onTap;

  const _CharacterCard({
    required this.character,
    required this.heroTag,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Theme-aware: cambia con light/dark via ThemeExtension
    final statusColor = context.statusColors.forStatus(character.status);

    return GestureDetector(
      onTap: onTap,
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Hero(
                tag: heroTag,
                child: Image.network(
                  character.image,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    character.name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: statusColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          character.status,
                          style: TextStyle(fontSize: 10, color: statusColor),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String error;
  final VoidCallback onRetry;

  const _ErrorView({required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 48, color: Colors.grey),
            const SizedBox(height: 16),
            Text(error,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Reintentar'),
            ),
          ],
        ),
      ),
    );
  }
}
