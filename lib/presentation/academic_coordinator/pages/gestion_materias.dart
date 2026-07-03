import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class GestionMateriasPage extends StatefulWidget {
  const GestionMateriasPage({super.key});

  @override
  State<GestionMateriasPage> createState() => _GestionMateriasPageState();
}

class _GestionMateriasPageState extends State<GestionMateriasPage> {
  // Datos simulados
  final List<Map<String, String>> _materias = [
    {'nombre': 'Matemáticas', 'grupo': '801', 'docente': 'Prof. Rodríguez'},
    {'nombre': 'Español', 'grupo': '801', 'docente': 'Prof. Soto'},
    {'nombre': 'Ciencias Naturales', 'grupo': '801', 'docente': 'Prof. Vera'},
    {'nombre': 'Matemáticas', 'grupo': '901', 'docente': 'Prof. Rodríguez'},
    {'nombre': 'Español', 'grupo': '901', 'docente': 'Prof. Soto'},
  ];

  final List<String> _docentesSimulados = [
    'Prof. Rodríguez',
    'Prof. Ruiz',
    'Prof. Soto',
    'Prof. Vera',
    'Prof. Díaz',
  ];

  final List<String> _grupos = ['801', '901', '1001', '1101'];
  String _selectedGroup = '801';

  void _crearMateria() {
    final nameCtrl = TextEditingController();
    String chosenTeacher = _docentesSimulados[0];
    String chosenGroup = _grupos[0];

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Nueva Materia'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'Nombre de la materia'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: chosenTeacher,
                    decoration: const InputDecoration(labelText: 'Docente Asignado'),
                    items: _docentesSimulados
                        .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setDialogState(() {
                          chosenTeacher = val;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: chosenGroup,
                    decoration: const InputDecoration(labelText: 'Grupo'),
                    items: _grupos
                        .map((g) => DropdownMenuItem(value: g, child: Text('Grupo $g')))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setDialogState(() {
                          chosenGroup = val;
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
                    if (name.isNotEmpty) {
                      setState(() {
                        _materias.add({
                          'nombre': name,
                          'grupo': chosenGroup,
                          'docente': chosenTeacher,
                        });
                      });
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Materia creada correctamente'),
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

  void _editarMateria(Map<String, String> mat) {
    final nameCtrl = TextEditingController(text: mat['nombre']);
    String chosenTeacher = mat['docente']!;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Editar Materia'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'Nombre de la materia'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: chosenTeacher,
                    decoration: const InputDecoration(labelText: 'Docente Asignado'),
                    items: _docentesSimulados
                        .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setDialogState(() {
                          chosenTeacher = val;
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
                    if (name.isNotEmpty) {
                      setState(() {
                        mat['nombre'] = name;
                        mat['docente'] = chosenTeacher;
                      });
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Materia actualizada correctamente'),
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
    final filteredMaterias = _materias.where((m) => m['grupo'] == _selectedGroup).toList();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Gestión de Materias'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _crearMateria,
        backgroundColor: AppColors.primaryRed,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              initialValue: _selectedGroup,
              decoration: InputDecoration(
                labelText: 'Filtrar por Grupo',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: _grupos.map((g) {
                return DropdownMenuItem(value: g, child: Text('Grupo $g'));
              }).toList(),
              onChanged: (val) {
                if (val != null) {
                  setState(() {
                    _selectedGroup = val;
                  });
                }
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: filteredMaterias.isEmpty
                  ? const Center(child: Text('No hay materias en este grupo.'))
                  : ListView.builder(
                      itemCount: filteredMaterias.length,
                      itemBuilder: (context, index) {
                        final mat = filteredMaterias[index];
                        return Card(
                          elevation: 1,
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            title: Text(mat['nombre']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text('Docente: ${mat['docente']}'),
                            trailing: const Icon(Icons.edit),
                            onTap: () => _editarMateria(mat),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
