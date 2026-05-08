// ============================================================
// APP COLORS — Tokens de color de la app
//
// Modificá ESTE archivo para cambiar la paleta global.
// Es la "fuente de verdad" de los colores.
//
// Por qué un archivo aparte:
//   - Un solo lugar para tocar al rebrandear.
//   - Designers pueden mapear estos nombres a tokens.
//   - Evita Magic Numbers (Color(0xFF...)) regados por la app.
// ============================================================

import 'package:flutter/material.dart';

class AppColors {
  AppColors._(); // constructor privado: no se instancia

  // ── Brand ────────────────────────────────────────────────
  /// Semilla del ColorScheme. Cambiando esto cambia toda la app.
  static const Color seed = Color.fromARGB(255, 161, 54, 194);

  // ── Status del personaje (light) ─────────────────────────
  static const Color aliveLight = Color(0xFF2E7D32);
  static const Color deadLight = Color(0xFFC62828);
  static const Color unknownLight = Color(0xFF757575);

  // ── Status del personaje (dark) ──────────────────────────
  // Más claros para que contrasten contra fondo oscuro.
  static const Color aliveDark = Color(0xFF81C784);
  static const Color deadDark = Color(0xFFE57373);
  static const Color unknownDark = Color(0xFFBDBDBD);

  // ── Acentos ──────────────────────────────────────────────
  static const Color featuredAccent = Color(0xFFFFA000);
}
