// ============================================================
// STATUS COLORS — ThemeExtension personalizado
//
// ThemeExtension es la forma idiomática de Material 3 para
// agregar colores/tokens propios al ThemeData, manteniendo:
//   - Cambio automático light/dark
//   - Animación suave entre temas (lerp)
//   - Acceso tipado: Theme.of(context).extension<StatusColors>()
//
// Sin esto, tendríamos switch en cada widget. Con esto,
// los colores cambian solos al cambiar el tema.
// ============================================================

import 'package:flutter/material.dart';

@immutable
class StatusColors extends ThemeExtension<StatusColors> {
  final Color alive;
  final Color dead;
  final Color unknown;

  const StatusColors({
    required this.alive,
    required this.dead,
    required this.unknown,
  });

  /// Helper: devuelve el color correspondiente a un string de status.
  Color forStatus(String status) => switch (status.toLowerCase()) {
        'alive' => alive,
        'dead' => dead,
        _ => unknown,
      };

  // ── Métodos requeridos por ThemeExtension ────────────────

  @override
  StatusColors copyWith({Color? alive, Color? dead, Color? unknown}) {
    return StatusColors(
      alive: alive ?? this.alive,
      dead: dead ?? this.dead,
      unknown: unknown ?? this.unknown,
    );
  }

  /// lerp permite a Flutter animar la transición entre temas.
  @override
  StatusColors lerp(ThemeExtension<StatusColors>? other, double t) {
    if (other is! StatusColors) return this;
    return StatusColors(
      alive: Color.lerp(alive, other.alive, t)!,
      dead: Color.lerp(dead, other.dead, t)!,
      unknown: Color.lerp(unknown, other.unknown, t)!,
    );
  }
}

// ── Extensión para acceso corto desde widgets ────────────────
//
// En lugar de:
//   Theme.of(context).extension<StatusColors>()!.forStatus(s)
// podemos hacer:
//   context.statusColors.forStatus(s)
// ─────────────────────────────────────────────────────────────
extension StatusColorsContext on BuildContext {
  StatusColors get statusColors =>
      Theme.of(this).extension<StatusColors>()!;
}
