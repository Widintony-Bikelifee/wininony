import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';

class ComunicadosPrincipalPage extends StatefulWidget {
  const ComunicadosPrincipalPage({super.key});

  @override
  State<ComunicadosPrincipalPage> createState() => _ComunicadosPrincipalPageState();
}

class _ComunicadosPrincipalPageState extends State<ComunicadosPrincipalPage> {
  // Datos simulados
  final List<Map<String, dynamic>> _comunicados = [
    {
      'titulo': 'Reunión de Padres de Familia',
      'fecha': '12-Jun-2025',
      'contenido': 'Se convoca a todos los acudientes a la entrega de boletines del segundo período en el salón múltiple de la institución.',
      'roles': ['Padres']
    },
    {
      'titulo': 'Inicio de Vacaciones de Mitad de Año',
      'fecha': '18-Jun-2025',
      'contenido': 'Informamos a la comunidad educativa que el receso escolar iniciará el próximo 23 de junio y las clases se retomarán el 14 de julio.',
      'roles': ['Todos']
    }
  ];

  final List<String> _rolesDisponibles = ['Todos', 'Estudiantes', 'Padres', 'Docentes', 'Coordinadores'];

  void _verDetalle(Map<String, dynamic> com) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                com['titulo']!,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                'Fecha: ${com['fecha']} | Dirigido a: ${com['roles'].join(", ")}',
                style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
              const Divider(height: 24),
              Text(
                com['contenido']!,
                style: const TextStyle(fontSize: 15, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  void _crearComunicado() {
    final titleCtrl = TextEditingController();
    final contentCtrl = TextEditingController();
    final List<String> selectedRoles = ['Todos'];

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Nuevo Comunicado'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleCtrl,
                      decoration: const InputDecoration(labelText: 'Título'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: contentCtrl,
                      decoration: const InputDecoration(labelText: 'Contenido'),
                      maxLines: 4,
                    ),
                    const SizedBox(height: 16),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Dirigido a:', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: _rolesDisponibles.map((role) {
                        final isSel = selectedRoles.contains(role);
                        return ChoiceChip(
                          label: Text(role),
                          selected: isSel,
                          onSelected: (val) {
                            setDialogState(() {
                              if (val) {
                                if (role == 'Todos') {
                                  selectedRoles.clear();
                                  selectedRoles.add('Todos');
                                } else {
                                  selectedRoles.remove('Todos');
                                  selectedRoles.add(role);
                                }
                              } else {
                                selectedRoles.remove(role);
                                if (selectedRoles.isEmpty) {
                                  selectedRoles.add('Todos');
                                }
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final title = titleCtrl.text.trim();
                    final content = contentCtrl.text.trim();
                    if (title.isNotEmpty && content.isNotEmpty) {
                      setState(() {
                        _comunicados.add({
                          'titulo': title,
                          'contenido': content,
                          'fecha': DateFormat('dd-MMM-yyyy').format(DateTime.now()),
                          'roles': List<String>.from(selectedRoles),
                        });
                      });
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Comunicado publicado'),
                          backgroundColor: AppColors.primaryGreen,
                        ),
                      );
                    }
                  },
                  child: const Text('Publicar'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Gestión de Comunicados'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _crearComunicado,
        backgroundColor: AppColors.primaryRed,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: _comunicados.length,
          itemBuilder: (context, index) {
            final com = _comunicados[index];
            return Card(
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                title: Text(com['titulo']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    Text('Fecha: ${com['fecha']}', style: const TextStyle(fontSize: 12)),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 4,
                      children: (com['roles'] as List<String>)
                          .map((r) => Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryRed.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  r,
                                  style: const TextStyle(color: AppColors.primaryRed, fontSize: 9, fontWeight: FontWeight.bold),
                                ),
                              ))
                          .toList(),
                    ),
                  ],
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _verDetalle(com),
              ),
            );
          },
        ),
      ),
    );
  }
}
