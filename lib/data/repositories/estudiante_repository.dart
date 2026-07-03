import '../models/estudiante_model.dart';
class EstudianteRepository {
  Future<EstudianteModel?> getEstudiantePorUsuarioId(String usuarioId) async { return null; }
  Future<List<EstudianteModel>> getEstudiantesPorGrupo(String grupoId) async { return []; }
  Future<List<EstudianteModel>> getHijosPorPadreId(String padreUsuarioId) async { return []; }
}
