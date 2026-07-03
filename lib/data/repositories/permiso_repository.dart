import '../models/permiso_model.dart';
class PermisoRepository {
  Future<List<PermisoModel>> getPermisosPorEstudiante(String estudianteId) async { return []; }
  Future<List<PermisoModel>> getPermisosPendientes() async { return []; }
  Future<void> solicitarPermiso(PermisoModel permiso) async {}
  Future<void> actualizarEstadoPermiso(String id, String estado, {String? observacion, String? revisadoPorId}) async {}
}
