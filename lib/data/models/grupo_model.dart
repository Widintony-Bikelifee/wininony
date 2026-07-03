class GrupoModel {
  final String id;
  final String nombre;               // '801'
  final String grado;                // '8°'
  final String? directorId;          // ID del docente director
  final String? directorNombre;      // JOIN opcional

  const GrupoModel({
    required this.id,
    required this.nombre,
    required this.grado,
    this.directorId,
    this.directorNombre,
  });
  factory GrupoModel.fromJson(Map<String, dynamic> json) {
    return GrupoModel(
      id: json['id'],
      nombre: json['nombre'],
      grado: json['grado'],
      directorId: json['director_id'],
      directorNombre: json['director_nombre'],
    );
  }
}
