class HorarioModel {
  final String id;
  final String materiaId;
  final String materiaNombre;        // JOIN
  final String docenteNombre;        // JOIN
  final String dia;                  // 'lunes' ... 'viernes'
  final String horaInicio;           // '07:00'
  final String horaFin;              // '08:00'
  final String? salon;

  const HorarioModel({
    required this.id,
    required this.materiaId,
    required this.materiaNombre,
    required this.docenteNombre,
    required this.dia,
    required this.horaInicio,
    required this.horaFin,
    this.salon,
  });
  factory HorarioModel.fromJson(Map<String, dynamic> json) {
    return HorarioModel(
      id: json['id'],
      materiaId: json['materia_id'],
      materiaNombre: json['materia_nombre'],
      docenteNombre: json['docente_nombre'],
      dia: json['dia'],
      horaInicio: json['hora_inicio'],
      horaFin: json['hora_fin'],
      salon: json['salon'],
    );
  }
}
