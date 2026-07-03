class UsuarioModel {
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
