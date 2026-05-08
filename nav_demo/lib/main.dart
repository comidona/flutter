// ============================================================
// PUNTO DE ENTRADA: main.dart
//
// MyApp ahora es ConsumerWidget porque escucha el theme mode.
// Cuando el usuario alterna el tema, MaterialApp se reconstruye
// con el nuevo themeMode automáticamente.
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers/theme_mode_provider.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Escuchamos el theme mode → si cambia, MaterialApp se rebuildea.
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      title: 'Riverpod Demo - Rick & Morty',
      debugShowCheckedModeBanner: false,
      // Los themes se construyen UNA vez desde el módulo theme/.
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      home: const HomeScreen(),
    );
  }
}
