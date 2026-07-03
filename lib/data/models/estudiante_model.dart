import 'usuario_model.dart';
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
