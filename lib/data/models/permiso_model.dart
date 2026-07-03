class PermisoModel {
  final String id;
  final String estudianteId;
  final String estudianteNombre;     // JOIN
  final String solicitanteId;
  final DateTime fechaAusencia;
  final String motivo;
  final String? observaciones;
  final String? evidenciaUrl;
  // Verificación identidad
  final String cedulaSolicitante;
  final String nombreSolicitante;
  final String telefonoSolicitante;
  // Gestión
  final String estado;               // 'pendiente' | 'aprobado' | 'rechazado'
  final String? revisadoPorId;
  final DateTime? fechaRevision;
  final String? observacionRevision;

  const PermisoModel({
    required this.id,
    required this.estudianteId,
    required this.estudianteNombre,
    required this.solicitanteId,
    required this.fechaAusencia,
    required this.motivo,
    this.observaciones,
    this.evidenciaUrl,
    required this.cedulaSolicitante,
    required this.nombreSolicitante,
    required this.telefonoSolicitante,
    required this.estado,
    this.revisadoPorId,
    this.fechaRevision,
    this.observacionRevision,
  });
  factory PermisoModel.fromJson(Map<String, dynamic> json) {
    return PermisoModel(
      id: json['id'],
      estudianteId: json['estudiante_id'],
      estudianteNombre: json['estudiante_nombre'],
      solicitanteId: json['solicitante_id'],
      fechaAusencia: DateTime.parse(json['fecha_ausencia']),
      motivo: json['motivo'],
      observaciones: json['observaciones'],
      evidenciaUrl: json['evidencia_url'],
      cedulaSolicitante: json['cedula_solicitante'],
      nombreSolicitante: json['nombre_solicitante'],
      telefonoSolicitante: json['telefono_solicitante'],
      estado: json['estado'] ?? 'pendiente',
      revisadoPorId: json['revisado_por_id'],
      fechaRevision: json['fecha_revision'] != null ? DateTime.parse(json['fecha_revision']) : null,
      observacionRevision: json['observacion_revision'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'estudiante_id': estudianteId,
      'solicitante_id': solicitanteId,
      'fecha_ausencia': fechaAusencia.toIso8601String().split('T')[0],
      'motivo': motivo,
      'observaciones': observaciones,
      'evidencia_url': evidenciaUrl,
      'cedula_solicitante': cedulaSolicitante,
      'nombre_solicitante': nombreSolicitante,
      'telefono_solicitante': telefonoSolicitante,
      'estado': estado,
      'revisado_por_id': revisadoPorId,
      'fecha_revision': fechaRevision?.toIso8601String(),
      'observacion_revision': observacionRevision,
    };
  }
}
