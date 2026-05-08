// ============================================================
// MODELO: Character
// Representa un personaje de la Rick & Morty API.
// Un modelo simple con un factory constructor para parsear JSON.
// ============================================================

class Character {
  final int id;
  final String name;
  final String status; // "Alive", "Dead", "unknown"
  final String species;
  final String gender;
  final String image;
  final String location;
  final String origin;
  final int episodeCount;
  final int color; // Nuevo campo para el color asociado al personaje

  const Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.gender,
    required this.image,
    required this.location,
    required this.origin,
    required this.episodeCount,
    required this.color,
  });

  // Factory constructor: convierte el JSON de la API en un objeto Character
  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'] as int,
      name: json['name'] as String,
      status: json['status'] as String,
      species: json['species'] as String,
      gender: json['gender'] as String,
      image: json['image'] as String,
      location: (json['location'] as Map<String, dynamic>)['name'] as String,
      origin: (json['origin'] as Map<String, dynamic>)['name'] as String,
      episodeCount: (json['episode'] as List).length,
      color: _generateColor(
        json['id'] as int,
      ), // Genera un color basado en el ID
    );
  }
}

int _generateColor(int id) {
  // Genera un color basado en el ID del personaje
  final colors = [
    0xFFE57373, // Rojo
    0xFF81C784, // Verde
    0xFF64B5F6, // Azul
    0xFFFFB74D, // Naranja
    0xFFBA68C8, // Morado
  ];
  return colors[id % colors.length];
}
