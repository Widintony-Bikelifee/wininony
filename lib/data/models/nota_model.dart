class NotaModel {
  final String id;
  final String estudianteId;
  final String actividadId;
  final String actividadNombre;      // JOIN
  final String materiaId;            // JOIN transitivo
  final String materiaNombre;        // JOIN transitivo
  final int periodo;                 // JOIN desde actividades
  final double valor;                // 1.0 - 5.0

  const NotaModel({
    required this.id,
    required this.estudianteId,
    required this.actividadId,
    required this.actividadNombre,
    required this.materiaId,
    required this.materiaNombre,
    required this.periodo,
    required this.valor,
  });
  factory NotaModel.fromJson(Map<String, dynamic> json) {
    return NotaModel(
      id: json['id'],
      estudianteId: json['estudiante_id'],
      actividadId: json['actividad_id'],
      actividadNombre: json['actividad_nombre'],
      materiaId: json['materia_id'],
      materiaNombre: json['materia_nombre'],
      periodo: json['periodo'],
      valor: double.parse(json['valor'].toString()),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'estudiante_id': estudianteId,
      'actividad_id': actividadId,
      'valor': valor,
    };
  }
}
