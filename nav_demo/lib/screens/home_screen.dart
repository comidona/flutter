// ============================================================
// PANTALLA 1: HomeScreen
//
// Con Riverpod, esta pantalla se simplifica muchísimo:
//   - NO necesita initState() para disparar la carga.
//     El AsyncNotifier se ejecuta automáticamente la primera
//     vez que algún widget hace ref.watch(charactersProvider).
//   - NO necesita ser StatefulWidget.
//   - Se convierte en ConsumerWidget (tiene ref en build).
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/character.dart';
import '../providers/characters_provider.dart';
import '../providers/theme_mode_provider.dart';
import '../widgets/app_header_widget.dart';
import '../widgets/status_filter_widget.dart';
import '../widgets/featured_character_widget.dart';
import '../widgets/characters_list_widget.dart';
import 'detail_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  void _goToDetail(BuildContext context, Character character, String heroTag) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailScreen(character: character, heroTag: heroTag),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Escuchamos el modo actual para mostrar el icono apropiado.
    final themeMode = ref.watch(themeModeProvider);
    final themeIcon = switch (themeMode) {
      ThemeMode.light => Icons.light_mode,
      ThemeMode.dark => Icons.dark_mode,
      ThemeMode.system => Icons.brightness_auto,
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riverpod Demo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: Icon(themeIcon),
            tooltip: 'Alternar tema',
            // ref.read porque solo queremos disparar la acción.
            onPressed: () => ref.read(themeModeProvider.notifier).toggle(),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Recargar API',
            // ref.invalidate: fuerza al provider a re-ejecutar build().
            // Es la forma idiomática de refrescar en Riverpod.
            onPressed: () => ref.invalidate(charactersProvider),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ── Widget 1: ref.watch sobre 2 providers ────────────
          const AppHeaderWidget(),

          const SizedBox(height: 20),

          // ── Widget 2: ref.watch + ref.read(.notifier) ────────
          const StatusFilterWidget(),

          const SizedBox(height: 20),

          // ── Widget 3: ref.watch sobre provider DERIVADO ──────
          FeaturedCharacterWidget(
            onTap: (character, heroTag) =>
                _goToDetail(context, character, heroTag),
          ),

          const SizedBox(height: 20),

          // ── Widget 4: AsyncValue.when(data/loading/error) ────
          CharactersListWidget(
            onCharacterTap: (character, heroTag) =>
                _goToDetail(context, character, heroTag),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
