import '../models/asistencia_model.dart';
class AsistenciaRepository {
  Future<List<AsistenciaModel>> getAsistenciaEstudiante(String estudianteId, {int? periodo}) async { return []; }
  Future<List<AsistenciaModel>> getAsistenciaPorFechaYMateria(String materiaId, DateTime fecha) async { return []; }
  Future<void> registrarAsistencia(AsistenciaModel asistencia) async {}
  Future<void> actualizarAsistencia(String id, String nuevoEstado) async {}
}
