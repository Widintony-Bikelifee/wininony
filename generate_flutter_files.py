import os

files_to_create = {
    "lib/core/router/app_router.dart": """import 'package:flutter/material.dart';

class AppRouter {
  static Widget getDashboardPorRol(String rol) {
    switch (rol) {
      case 'student':                return const Placeholder(); // StudentDashboard()
      case 'parent':                 return const Placeholder(); // ParentDashboard()
      case 'teacher':                return const Placeholder(); // TeacherDashboard()
      case 'academic_coordinator':   return const Placeholder(); // AcademicCoordinatorDashboard()
      case 'discipline_coordinator': return const Placeholder(); // DisciplineCoordinatorDashboard()
      case 'principal':              return const Placeholder(); // PrincipalDashboard()
      case 'secretary':              return const Placeholder(); // SecretaryDashboard()
      default:                       return const Placeholder(); // WelcomeScreen()
    }
  }
}
""",
    "lib/data/models/usuario_model.dart": """class UsuarioModel {
  final String id;
  final String cedula;
  final String nombreCompleto;
  final String email;
  final String rol;                  // Corresponde al ENUM user_role
  final String codigoInstitucional;
  final String? fotoUrl;
  final String? telefono;
  final String? direccion;
  final bool activo;
  final String anioLectivo;

  const UsuarioModel({
    required this.id,
    required this.cedula,
    required this.nombreCompleto,
    required this.email,
    required this.rol,
    required this.codigoInstitucional,
    this.fotoUrl,
    this.telefono,
    this.direccion,
    required this.activo,
    required this.anioLectivo,
  });

  factory UsuarioModel.fromJson(Map<String, dynamic> json) {
    return UsuarioModel(
      id: json['id'],
      cedula: json['cedula'],
      nombreCompleto: json['nombre_completo'],
      email: json['email'],
      rol: json['rol'],
      codigoInstitucional: json['codigo_institucional'],
      fotoUrl: json['foto_url'],
      telefono: json['telefono'],
      direccion: json['direccion'],
      activo: json['activo'] ?? true,
      anioLectivo: json['anio_lectivo'] ?? '2025-2026',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cedula': cedula,
      'nombre_completo': nombreCompleto,
      'email': email,
      'rol': rol,
      'codigo_institucional': codigoInstitucional,
      'foto_url': fotoUrl,
      'telefono': telefono,
      'direccion': direccion,
      'activo': activo,
      'anio_lectivo': anioLectivo,
    };
  }
}
""",
    "lib/data/models/estudiante_model.dart": """import 'usuario_model.dart';
import 'grupo_model.dart';

class EstudianteModel {
  final String id;
  final UsuarioModel usuario;        // JOIN con usuarios
  final GrupoModel? grupo;           // JOIN con grupos

  const EstudianteModel({
    required this.id,
    required this.usuario,
    this.grupo,
  });
  factory EstudianteModel.fromJson(Map<String, dynamic> json) {
    return EstudianteModel(
      id: json['id'],
      usuario: UsuarioModel.fromJson(json['usuario']),
      grupo: json['grupo'] != null ? GrupoModel.fromJson(json['grupo']) : null,
    );
  }
}
""",
    "lib/data/models/grupo_model.dart": """class GrupoModel {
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
""",
    "lib/data/models/materia_model.dart": """class MateriaModel {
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
""",
    "lib/data/models/horario_model.dart": """class HorarioModel {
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
""",
    "lib/data/models/asistencia_model.dart": """class AsistenciaModel {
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
""",
    "lib/data/models/actividad_model.dart": """class ActividadModel {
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
""",
    "lib/data/models/nota_model.dart": """class NotaModel {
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
""",
    "lib/data/models/permiso_model.dart": """class PermisoModel {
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
""",
    "lib/data/models/comunicado_model.dart": """class ComunicadoModel {
  final String id;
  final String titulo;
  final String contenido;
  
  const ComunicadoModel({required this.id, required this.titulo, required this.contenido});
  factory ComunicadoModel.fromJson(Map<String, dynamic> json) => ComunicadoModel(id: json['id'], titulo: json['titulo'], contenido: json['contenido']);
}
""",
    "lib/data/models/convivencia_model.dart": """class ConvivenciaModel {
  final String id;
  const ConvivenciaModel({required this.id});
}
""",
    "lib/data/models/compromiso_model.dart": """class CompromisoModel {
  final String id;
  const CompromisoModel({required this.id});
}
""",
    "lib/data/models/seguimiento_model.dart": """class SeguimientoModel {
  final String id;
  const SeguimientoModel({required this.id});
}
""",
    "lib/data/models/citacion_model.dart": """class CitacionModel {
  final String id;
  const CitacionModel({required this.id});
}
""",
    "lib/data/repositories/auth_repository.dart": """import '../models/usuario_model.dart';
class AuthRepository {
  Future<UsuarioModel?> loginConCedula(String cedula, String password) async { return null; }
  Future<void> logout() async {}
  Future<UsuarioModel?> getUsuarioActual() async { return null; }
}
""",
    "lib/data/repositories/usuario_repository.dart": """import '../models/usuario_model.dart';
class UsuarioRepository {
  Future<UsuarioModel?> getUsuarioPorId(String id) async { return null; }
  Future<void> actualizarContacto(String id, {String? telefono, String? direccion}) async {}
  Future<String> generarCodigoInstitucional(String rol) async { return ''; }
}
""",
    "lib/data/repositories/estudiante_repository.dart": """import '../models/estudiante_model.dart';
class EstudianteRepository {
  Future<EstudianteModel?> getEstudiantePorUsuarioId(String usuarioId) async { return null; }
  Future<List<EstudianteModel>> getEstudiantesPorGrupo(String grupoId) async { return []; }
  Future<List<EstudianteModel>> getHijosPorPadreId(String padreUsuarioId) async { return []; }
}
""",
    "lib/data/repositories/asistencia_repository.dart": """import '../models/asistencia_model.dart';
class AsistenciaRepository {
  Future<List<AsistenciaModel>> getAsistenciaEstudiante(String estudianteId, {int? periodo}) async { return []; }
  Future<List<AsistenciaModel>> getAsistenciaPorFechaYMateria(String materiaId, DateTime fecha) async { return []; }
  Future<void> registrarAsistencia(AsistenciaModel asistencia) async {}
  Future<void> actualizarAsistencia(String id, String nuevoEstado) async {}
}
""",
    "lib/data/repositories/nota_repository.dart": """import '../models/nota_model.dart';
import '../models/actividad_model.dart';
class NotaRepository {
  Future<List<NotaModel>> getNotasEstudiante(String estudianteId, {int? periodo}) async { return []; }
  Future<List<ActividadModel>> getActividadesPorMateria(String materiaId, int periodo) async { return []; }
  Future<void> registrarNota(NotaModel nota) async {}
  Future<void> actualizarNota(String id, double nuevoValor) async {}
  Future<void> crearActividad(ActividadModel actividad) async {}
}
""",
    "lib/data/repositories/comunicado_repository.dart": """import '../models/comunicado_model.dart';
class ComunicadoRepository {
  Future<List<ComunicadoModel>> getComunicados({String? rolFiltro}) async { return []; }
  Future<void> crearComunicado(ComunicadoModel comunicado) async {}
}
""",
    "lib/data/repositories/permiso_repository.dart": """import '../models/permiso_model.dart';
class PermisoRepository {
  Future<List<PermisoModel>> getPermisosPorEstudiante(String estudianteId) async { return []; }
  Future<List<PermisoModel>> getPermisosPendientes() async { return []; }
  Future<void> solicitarPermiso(PermisoModel permiso) async {}
  Future<void> actualizarEstadoPermiso(String id, String estado, {String? observacion, String? revisadoPorId}) async {}
}
""",
    "lib/shared/widgets/credencial_widget.dart": """import 'package:flutter/material.dart';

class CredencialWidget extends StatelessWidget {
  final String nombreCompleto;
  final String codigoInstitucional;
  final String rol;                  // Texto visible: 'Estudiante', 'Docente', etc.
  final String anioLectivo;
  final String? fotoUrl;

  const CredencialWidget({
    super.key,
    required this.nombreCompleto,
    required this.codigoInstitucional,
    required this.rol,
    required this.anioLectivo,
    this.fotoUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(rol, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text(nombreCompleto),
            Text(codigoInstitucional),
            Text(anioLectivo),
          ],
        ),
      ),
    );
  }
}
""",
    "lib/presentation/student/pages/horario_student.dart": """import 'package:flutter/material.dart';
class HorarioStudent extends StatelessWidget { const HorarioStudent({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/student/pages/credencial_student.dart": """import 'package:flutter/material.dart';
class CredencialStudent extends StatelessWidget { const CredencialStudent({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/parent/pages/credencial_parent.dart": """import 'package:flutter/material.dart';
class CredencialParent extends StatelessWidget { const CredencialParent({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/teacher/teacher_dashboard.dart": """import 'package:flutter/material.dart';
class TeacherDashboard extends StatelessWidget { const TeacherDashboard({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/teacher/pages/home_teacher.dart": """import 'package:flutter/material.dart';
class HomeTeacher extends StatelessWidget { const HomeTeacher({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/teacher/pages/mis_materias_teacher.dart": """import 'package:flutter/material.dart';
class MisMateriasTeacher extends StatelessWidget { const MisMateriasTeacher({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/teacher/pages/registrar_asistencia_teacher.dart": """import 'package:flutter/material.dart';
class RegistrarAsistenciaTeacher extends StatelessWidget { const RegistrarAsistenciaTeacher({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/teacher/pages/registrar_notas_teacher.dart": """import 'package:flutter/material.dart';
class RegistrarNotasTeacher extends StatelessWidget { const RegistrarNotasTeacher({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/teacher/pages/seguimientos_teacher.dart": """import 'package:flutter/material.dart';
class SeguimientosTeacher extends StatelessWidget { const SeguimientosTeacher({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/teacher/pages/perfil_teacher.dart": """import 'package:flutter/material.dart';
class PerfilTeacher extends StatelessWidget { const PerfilTeacher({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/teacher/pages/credencial_teacher.dart": """import 'package:flutter/material.dart';
class CredencialTeacher extends StatelessWidget { const CredencialTeacher({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/academic_coordinator/academic_coordinator_dashboard.dart": """import 'package:flutter/material.dart';
class AcademicCoordinatorDashboard extends StatelessWidget { const AcademicCoordinatorDashboard({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/academic_coordinator/pages/home_academic_coordinator.dart": """import 'package:flutter/material.dart';
class HomeAcademicCoordinator extends StatelessWidget { const HomeAcademicCoordinator({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/academic_coordinator/pages/gestion_docentes.dart": """import 'package:flutter/material.dart';
class GestionDocentes extends StatelessWidget { const GestionDocentes({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/academic_coordinator/pages/gestion_estudiantes.dart": """import 'package:flutter/material.dart';
class GestionEstudiantes extends StatelessWidget { const GestionEstudiantes({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/academic_coordinator/pages/gestion_materias.dart": """import 'package:flutter/material.dart';
class GestionMaterias extends StatelessWidget { const GestionMaterias({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/academic_coordinator/pages/gestion_cursos.dart": """import 'package:flutter/material.dart';
class GestionCursos extends StatelessWidget { const GestionCursos({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/academic_coordinator/pages/gestion_horarios.dart": """import 'package:flutter/material.dart';
class GestionHorarios extends StatelessWidget { const GestionHorarios({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/academic_coordinator/pages/reportes_academicos.dart": """import 'package:flutter/material.dart';
class ReportesAcademicos extends StatelessWidget { const ReportesAcademicos({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/academic_coordinator/pages/control_asistencia.dart": """import 'package:flutter/material.dart';
class ControlAsistencia extends StatelessWidget { const ControlAsistencia({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/academic_coordinator/pages/control_notas.dart": """import 'package:flutter/material.dart';
class ControlNotas extends StatelessWidget { const ControlNotas({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/academic_coordinator/pages/perfil_academic_coordinator.dart": """import 'package:flutter/material.dart';
class PerfilAcademicCoordinator extends StatelessWidget { const PerfilAcademicCoordinator({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/academic_coordinator/pages/credencial_academic_coordinator.dart": """import 'package:flutter/material.dart';
class CredencialAcademicCoordinator extends StatelessWidget { const CredencialAcademicCoordinator({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/discipline_coordinator/discipline_coordinator_dashboard.dart": """import 'package:flutter/material.dart';
class DisciplineCoordinatorDashboard extends StatelessWidget { const DisciplineCoordinatorDashboard({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/discipline_coordinator/pages/home_discipline_coordinator.dart": """import 'package:flutter/material.dart';
class HomeDisciplineCoordinator extends StatelessWidget { const HomeDisciplineCoordinator({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/discipline_coordinator/pages/gestion_permisos.dart": """import 'package:flutter/material.dart';
class GestionPermisos extends StatelessWidget { const GestionPermisos({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/discipline_coordinator/pages/gestion_convivencia.dart": """import 'package:flutter/material.dart';
class GestionConvivencia extends StatelessWidget { const GestionConvivencia({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/discipline_coordinator/pages/seguimientos.dart": """import 'package:flutter/material.dart';
class Seguimientos extends StatelessWidget { const Seguimientos({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/discipline_coordinator/pages/citaciones.dart": """import 'package:flutter/material.dart';
class Citaciones extends StatelessWidget { const Citaciones({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/discipline_coordinator/pages/reportes_convivencia.dart": """import 'package:flutter/material.dart';
class ReportesConvivencia extends StatelessWidget { const ReportesConvivencia({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/discipline_coordinator/pages/perfil_discipline_coordinator.dart": """import 'package:flutter/material.dart';
class PerfilDisciplineCoordinator extends StatelessWidget { const PerfilDisciplineCoordinator({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/discipline_coordinator/pages/credencial_discipline_coordinator.dart": """import 'package:flutter/material.dart';
class CredencialDisciplineCoordinator extends StatelessWidget { const CredencialDisciplineCoordinator({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/principal/principal_dashboard.dart": """import 'package:flutter/material.dart';
class PrincipalDashboard extends StatelessWidget { const PrincipalDashboard({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/principal/pages/home_principal.dart": """import 'package:flutter/material.dart';
class HomePrincipal extends StatelessWidget { const HomePrincipal({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/principal/pages/reportes_institucionales.dart": """import 'package:flutter/material.dart';
class ReportesInstitucionales extends StatelessWidget { const ReportesInstitucionales({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/principal/pages/comunicados_principal.dart": """import 'package:flutter/material.dart';
class ComunicadosPrincipal extends StatelessWidget { const ComunicadosPrincipal({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/principal/pages/perfil_principal.dart": """import 'package:flutter/material.dart';
class PerfilPrincipal extends StatelessWidget { const PerfilPrincipal({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/principal/pages/credencial_principal.dart": """import 'package:flutter/material.dart';
class CredencialPrincipal extends StatelessWidget { const CredencialPrincipal({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/secretary/secretary_dashboard.dart": """import 'package:flutter/material.dart';
class SecretaryDashboard extends StatelessWidget { const SecretaryDashboard({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/secretary/pages/home_secretary.dart": """import 'package:flutter/material.dart';
class HomeSecretary extends StatelessWidget { const HomeSecretary({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/secretary/pages/matriculas.dart": """import 'package:flutter/material.dart';
class Matriculas extends StatelessWidget { const Matriculas({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/secretary/pages/gestion_usuarios.dart": """import 'package:flutter/material.dart';
class GestionUsuarios extends StatelessWidget { const GestionUsuarios({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/secretary/pages/gestion_documental.dart": """import 'package:flutter/material.dart';
class GestionDocumental extends StatelessWidget { const GestionDocumental({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/secretary/pages/perfil_secretary.dart": """import 'package:flutter/material.dart';
class PerfilSecretary extends StatelessWidget { const PerfilSecretary({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
""",
    "lib/presentation/secretary/pages/credencial_secretary.dart": """import 'package:flutter/material.dart';
class CredencialSecretary extends StatelessWidget { const CredencialSecretary({super.key}); @override Widget build(BuildContext context) => const Scaffold(); }
"""
}

for path, content in files_to_create.items():
    full_path = os.path.join(".", path)
    os.makedirs(os.path.dirname(full_path), exist_ok=True)
    with open(full_path, "w", encoding="utf-8") as f:
        f.write(content)
print("Archivos generados exitosamente.")
