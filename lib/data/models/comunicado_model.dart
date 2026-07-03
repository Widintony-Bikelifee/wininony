class ComunicadoModel {
  final String id;
  final String titulo;
  final String contenido;
  
  const ComunicadoModel({required this.id, required this.titulo, required this.contenido});
  factory ComunicadoModel.fromJson(Map<String, dynamic> json) => ComunicadoModel(id: json['id'], titulo: json['titulo'], contenido: json['contenido']);
}
