# Flutter + Riverpod — Rick & Morty Demo

Proyecto educativo para una clase de Flutter. Muestra cómo construir una app
con **Riverpod** consumiendo la [Rick & Morty API](https://rickandmortyapi.com/),
con foco en organización por capas, theming dinámico y patrones modernos.

## Qué se enseña

| Tema | Dónde mirar |
|---|---|
| Estado async con `AsyncNotifierProvider` | `lib/providers/characters_provider.dart` |
| Estado simple con `NotifierProvider` | `lib/providers/status_filter_provider.dart` |
| Providers derivados (`Provider`) | `lib/providers/filtered_characters_provider.dart` |
| Inyección de dependencias por provider | `lib/services/characters_service.dart` |
| `AsyncValue.when(data, loading, error)` | `lib/widgets/characters_list_widget.dart` |
| `ref.watch` vs `ref.read(.notifier)` | `lib/widgets/status_filter_widget.dart` |
| Theme dinámico (light/dark/system) | `lib/providers/theme_mode_provider.dart` |
| `ThemeExtension` para tokens propios | `lib/theme/status_colors.dart` |
| Hero animations entre pantallas | `lib/screens/detail_screen.dart` |
| Composición de widgets en archivos separados | `lib/widgets/*.dart` |

## Estructura

```
lib/
├── main.dart                              # ProviderScope + MaterialApp
├── models/
│   └── character.dart                     # Modelo + fromJson
├── services/
│   └── characters_service.dart            # HTTP + parsing (sin estado)
├── providers/
│   ├── characters_provider.dart           # AsyncNotifierProvider (lista API)
│   ├── status_filter_provider.dart        # NotifierProvider (filtro)
│   ├── filtered_characters_provider.dart  # Provider derivado (lista + filtro)
│   ├── featured_character_provider.dart   # Provider derivado (destacado)
│   └── theme_mode_provider.dart           # NotifierProvider (light/dark)
├── theme/
│   ├── app_colors.dart                    # Tokens de color (paleta)
│   ├── status_colors.dart                 # ThemeExtension custom
│   └── app_theme.dart                     # Builders ThemeData light/dark
├── screens/
│   ├── home_screen.dart                   # Pantalla 1: ensambla los 4 widgets
│   └── detail_screen.dart                 # Pantalla 2: detalle del personaje
└── widgets/
    ├── app_header_widget.dart             # Widget 1: ref.watch sobre 2 providers
    ├── status_filter_widget.dart          # Widget 2: ref.watch + ref.read(.notifier)
    ├── featured_character_widget.dart     # Widget 3: ref.watch sobre derivado
    └── characters_list_widget.dart        # Widget 4: AsyncValue.when
```

## Capas (separación de responsabilidades)

```
┌──────────────────────────────────────────────────────────────┐
│  Widgets (UI)            ← consumen providers con ref.watch  │
└──────────────────────────────────────────────────────────────┘
                                    ↓
┌──────────────────────────────────────────────────────────────┐
│  Providers (estado)      ← AsyncNotifier / Notifier / Provider│
└──────────────────────────────────────────────────────────────┘
                                    ↓
┌──────────────────────────────────────────────────────────────┐
│  Services (datos)        ← HTTP, JSON, sin estado             │
└──────────────────────────────────────────────────────────────┘
                                    ↓
                               Rick & Morty API
```

## Flujo de datos

1. `MaterialApp` arranca con `ProviderScope`.
2. Cualquier widget hace `ref.watch(charactersProvider)` por primera vez.
3. Riverpod ejecuta `CharactersNotifier.build()`.
4. El notifier pide al `CharactersService` (inyectado por `charactersServiceProvider`).
5. El service llama HTTP a la API y parsea el JSON a `List<Character>`.
6. El estado del notifier emite `AsyncValue.data(list)`.
7. Todos los widgets que estén escuchando se reconstruyen automáticamente.

## Patrones por widget

| Widget | Patrón Riverpod | Cuándo usarlo |
|---|---|---|
| `AppHeaderWidget` | `ref.watch` (múltiple) | Suscribirse a varios providers a la vez |
| `StatusFilterWidget` | `ref.watch` + `ref.read(.notifier)` | Leer + disparar acciones |
| `FeaturedCharacterWidget` | `ref.watch` sobre provider derivado | Performance: solo reacciona a un campo |
| `CharactersListWidget` | `AsyncValue.when(data, loading, error)` | Manejar estados async sin booleanos |

## Theme dinámico

Toca el icono en el AppBar para ciclar `system → light → dark`. Toda la app
se anima gracias a `ThemeExtension.lerp`. Los colores semánticos
(`alive`/`dead`/`unknown`) cambian de tono según el modo activo.

Para rebrandear la app, basta con tocar `lib/theme/app_colors.dart`.

## Cómo correr

```bash
flutter pub get
flutter run -d chrome    # web
flutter run              # mobile (requiere device/emulador)
```

## Stack

- Flutter SDK ^3.9
- `flutter_riverpod: ^2.5.1`
- `http: ^1.2.2`

## Comparación didáctica: `provider` vs `riverpod`

| Concepto | Paquete `provider` | `riverpod` |
|---|---|---|
| Registrar | `MultiProvider(providers: […])` | `ProviderScope()` |
| Leer + reconstruir | `context.watch<T>()` | `ref.watch(p)` |
| Llamar método | `context.read<T>()` | `ref.read(p.notifier)` |
| Estado async | `isLoading` + `error` a mano | `AsyncValue<T>` + `.when()` |
| Refrescar | `notifyListeners()` manual | `ref.invalidate(p)` |
| Selección fina | `context.select` | crear provider derivado |
