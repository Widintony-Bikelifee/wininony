import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class GestionCursosPage extends StatefulWidget {
  const GestionCursosPage({super.key});

  @override
  State<GestionCursosPage> createState() => _GestionCursosPageState();
}

class _GestionCursosPageState extends State<GestionCursosPage> {
  // Datos simulados
  final List<Map<String, dynamic>> _cursos = [
    {'nombre': '801', 'grado': '8°', 'director': 'Prof. Rodríguez', 'estudiantes': 30},
    {'nombre': '901', 'grado': '9°', 'director': 'Prof. Soto', 'estudiantes': 28},
    {'nombre': '1001', 'grado': '10°', 'director': 'Prof. Vera', 'estudiantes': 32},
    {'nombre': '1101', 'grado': '11°', 'director': 'Prof. Díaz', 'estudiantes': 30},
  ];

  final List<String> _directoresSimulados = [
    'Prof. Rodríguez',
    'Prof. Ruiz',
    'Prof. Soto',
    'Prof. Vera',
    'Prof. Díaz',
    'Ninguno'
  ];

  void _crearCurso() {
    final nameCtrl = TextEditingController();
    final gradeCtrl = TextEditingController();
    String chosenDirector = _directoresSimulados[0];

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Nuevo Curso'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'Nombre del Curso (ej: 802)'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: gradeCtrl,
                    decoration: const InputDecoration(labelText: 'Grado (ej: 8°)'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: chosenDirector,
                    decoration: const InputDecoration(labelText: 'Director de Grupo'),
                    items: _directoresSimulados
                        .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setDialogState(() {
                          chosenDirector = val;
                        });
                      }
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final name = nameCtrl.text.trim();
                    final grade = gradeCtrl.text.trim();
                    if (name.isNotEmpty && grade.isNotEmpty) {
                      setState(() {
                        _cursos.add({
                          'nombre': name,
                          'grado': grade,
                          'director': chosenDirector,
                          'estudiantes': 0,
                        });
                      });
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Curso creado correctamente'),
                          backgroundColor: AppColors.primaryGreen,
                        ),
                      );
                    }
                  },
                  child: const Text('Crear'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _editarCurso(Map<String, dynamic> curso) {
    final nameCtrl = TextEditingController(text: curso['nombre']);
    final gradeCtrl = TextEditingController(text: curso['grado']);
    String chosenDirector = curso['director'];

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Editar Curso'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'Nombre del Curso'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: gradeCtrl,
                    decoration: const InputDecoration(labelText: 'Grado'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: chosenDirector,
                    decoration: const InputDecoration(labelText: 'Director de Grupo'),
                    items: _directoresSimulados
                        .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setDialogState(() {
                          chosenDirector = val;
                        });
                      }
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final name = nameCtrl.text.trim();
                    final grade = gradeCtrl.text.trim();
                    if (name.isNotEmpty && grade.isNotEmpty) {
                      setState(() {
                        curso['nombre'] = name;
                        curso['grado'] = grade;
                        curso['director'] = chosenDirector;
                      });
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Curso actualizado correctamente'),
                          backgroundColor: AppColors.primaryGreen,
                        ),
                      );
                    }
                  },
                  child: const Text('Guardar'),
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
        title: const Text('Gestión de Cursos'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _crearCurso,
        backgroundColor: AppColors.primaryRed,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: _cursos.length,
          itemBuilder: (context, index) {
            final curso = _cursos[index];
            return Card(
              elevation: 1,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                title: Text('Grupo ${curso['nombre']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Grado: ${curso['grado']} | Director: ${curso['director']}'),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.lightGrey,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${curso['estudiantes']} Alumnos',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textSecondary),
                  ),
                ),
                onTap: () => _editarCurso(curso),
              ),
            );
          },
        ),
      ),
    );
  }
}
