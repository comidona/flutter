// ============================================================
// PANTALLA 2: DetailScreen
//
// Muestra el detalle de un personaje seleccionado.
// Recibe el Character directamente por navegación.
//
// También puede leer del provider si necesitáramos datos
// adicionales — aquí mostramos ambas formas como ejemplo.
// ============================================================

import 'package:flutter/material.dart';
import '../models/character.dart';
import '../theme/status_colors.dart';

class DetailScreen extends StatelessWidget {
  final Character character;
  final String heroTag;

  const DetailScreen({
    super.key,
    required this.character,
    required this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    // Theme-aware: cambia con light/dark via ThemeExtension
    final statusColor = context.statusColors.forStatus(character.status);

    return Scaffold(
      body: CustomScrollView(
        
        slivers: [
          // SliverAppBar con la imagen del personaje
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                character.name,
                style: const TextStyle(
                  color: Colors.white,
                  shadows: [Shadow(color: Colors.black54, blurRadius: 4)],
                ),
              ),
              background: Hero(
                tag: heroTag,
                child: Image.network(
                  character.image,
                  fit: BoxFit.cover,
                ),
              ),
              centerTitle: true,
            ),
          ),

          // Contenido
          SliverToBoxAdapter(
            child: 
            Column(
              children: [
          
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status badge
                  Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: statusColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        character.status,
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
     
              ],
            ),
                  const SizedBox(height: 24),

                  // Datos del personaje en cards
                  _InfoCard(
                    title: 'Información general',
                    rows: [
                      ('Especie', character.species),
                      ('Género', character.gender),
                      ('Episodios', '${character.episodeCount} apariciones'),
                    ],
                  ),

                  const SizedBox(height: 16),

                  _InfoCard(
                    title: 'Ubicación',
                    rows: [
                      ('Última ubicación', character.location),
                      ('Origen', character.origin),
                    ],
                  ),

                  const SizedBox(height: 32),

                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Volver a la lista'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final List<(String, String)> rows;

  const _InfoCard({required this.title, required this.rows});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const Divider(height: 16),
            ...rows.map((row) {
              final (label, value) = row;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 130,
                      child: Text(
                        label,
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        value,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
