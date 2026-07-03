import '../models/usuario_model.dart';
class UsuarioRepository {
  Future<UsuarioModel?> getUsuarioPorId(String id) async { return null; }
  Future<void> actualizarContacto(String id, {String? telefono, String? direccion}) async {}
  Future<String> generarCodigoInstitucional(String rol) async { return ''; }
}
