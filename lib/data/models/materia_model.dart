class MateriaModel {
  final String id;
  final String nombre;
  final String grupoId;
  final String docenteId;
  final String? docenteNombre;       // JOIN opcional

  const MateriaModel({
    required this.id,
    required this.nombre,
    required this.grupoId,
    required this.docenteId,
    this.docenteNombre,
  });
  factory MateriaModel.fromJson(Map<String, dynamic> json) {
    return MateriaModel(
      id: json['id'],
      nombre: json['nombre'],
      grupoId: json['grupo_id'],
      docenteId: json['docente_id'],
      docenteNombre: json['docente_nombre'],
    );
  }
}
