import '../models/nota_model.dart';
import '../models/actividad_model.dart';
class NotaRepository {
  Future<List<NotaModel>> getNotasEstudiante(String estudianteId, {int? periodo}) async { return []; }
  Future<List<ActividadModel>> getActividadesPorMateria(String materiaId, int periodo) async { return []; }
  Future<void> registrarNota(NotaModel nota) async {}
  Future<void> actualizarNota(String id, double nuevoValor) async {}
  Future<void> crearActividad(ActividadModel actividad) async {}
}
