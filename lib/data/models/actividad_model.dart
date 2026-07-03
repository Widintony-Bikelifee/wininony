class ActividadModel {
  final String id;
  final String materiaId;
  final String nombre;               // 'Quiz 1', 'Taller 2'
  final int periodo;                 // 1, 2, 3, 4
  final double? notaEstudiante;      // JOIN opcional con notas

  const ActividadModel({
    required this.id,
    required this.materiaId,
    required this.nombre,
    required this.periodo,
    this.notaEstudiante,
  });
  factory ActividadModel.fromJson(Map<String, dynamic> json) {
    return ActividadModel(
      id: json['id'],
      materiaId: json['materia_id'],
      nombre: json['nombre'],
      periodo: json['periodo'],
      notaEstudiante: json['nota_estudiante'] != null ? double.tryParse(json['nota_estudiante'].toString()) : null,
    );
  }
}
