class AsistenciaModel {
  final String id;
  final String estudianteId;
  final String materiaId;
  final String materiaNombre;        // JOIN
  final DateTime fecha;
  final String estado;               // 'presente' | 'ausente' | 'tardanza' | 'excusado'
  final String? observacion;

  const AsistenciaModel({
    required this.id,
    required this.estudianteId,
    required this.materiaId,
    required this.materiaNombre,
    required this.fecha,
    required this.estado,
    this.observacion,
  });
  factory AsistenciaModel.fromJson(Map<String, dynamic> json) {
    return AsistenciaModel(
      id: json['id'],
      estudianteId: json['estudiante_id'],
      materiaId: json['materia_id'],
      materiaNombre: json['materia_nombre'],
      fecha: DateTime.parse(json['fecha']),
      estado: json['estado'],
      observacion: json['observacion'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'estudiante_id': estudianteId,
      'materia_id': materiaId,
      'fecha': fecha.toIso8601String(),
      'estado': estado,
      'observacion': observacion,
    };
  }
}
