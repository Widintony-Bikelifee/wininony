import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class GestionUsuariosPage extends StatefulWidget {
  const GestionUsuariosPage({super.key});

  @override
  State<GestionUsuariosPage> createState() => _GestionUsuariosPageState();
}

class _GestionUsuariosPageState extends State<GestionUsuariosPage> {
  // Datos simulados
  final List<Map<String, String>> _usuarios = [
    {'nombre': 'Carlos Pérez', 'cedula': '10123456', 'rol': 'student'},
    {'nombre': 'Laura Sánchez', 'cedula': '10654321', 'rol': 'student'},
    {'nombre': 'María González', 'cedula': '234567', 'rol': 'parent'},
    {'nombre': 'Prof. Rodríguez', 'cedula': '123456', 'rol': 'teacher'},
    {'nombre': 'Coord. López', 'cedula': '456789', 'rol': 'academic_coordinator'},
    {'nombre': 'Coord. Martínez', 'cedula': '567890', 'rol': 'discipline_coordinator'},
  ];

  final List<String> _roles = [
    'Todos',
    'student',
    'parent',
    'teacher',
    'academic_coordinator',
    'discipline_coordinator',
    'principal',
    'secretary',
  ];

  String _selectedRoleFilter = 'Todos';

  void _crearUsuario() {
    final nameCtrl = TextEditingController();
    final docCtrl = TextEditingController();
    String chosenRol = 'student';

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Nuevo Usuario'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'Nombre Completo'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: docCtrl,
                    decoration: const InputDecoration(labelText: 'Documento / Cédula'),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: chosenRol,
                    decoration: const InputDecoration(labelText: 'Rol'),
                    items: _roles
                        .where((r) => r != 'Todos')
                        .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setDialogState(() {
                          chosenRol = val;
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
                    final doc = docCtrl.text.trim();
                    if (name.isNotEmpty && doc.isNotEmpty) {
                      setState(() {
                        _usuarios.add({
                          'nombre': name,
                          'cedula': doc,
                          'rol': chosenRol,
                        });
                      });
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Usuario creado exitosamente'),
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

  void _editarUsuario(Map<String, String> user) {
    final nameCtrl = TextEditingController(text: user['nombre']);
    final docCtrl = TextEditingController(text: user['cedula']);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Editar Usuario'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Nombre Completo'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: docCtrl,
                decoration: const InputDecoration(labelText: 'Documento / Cédula'),
                keyboardType: TextInputType.number,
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
                final doc = docCtrl.text.trim();
                if (name.isNotEmpty && doc.isNotEmpty) {
                  setState(() {
                    user['nombre'] = name;
                    user['cedula'] = doc;
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Usuario actualizado exitosamente'),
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
  }

  void _eliminarUsuario(Map<String, String> user) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Confirmar Eliminación'),
          content: Text('¿Está seguro de que desea eliminar a ${user['nombre']}? Esta acción es irreversible.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _usuarios.remove(user);
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Usuario eliminado exitosamente'),
                    backgroundColor: AppColors.primaryRed,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryRed, foregroundColor: Colors.white),
              child: const Text('Eliminar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredUsers = _usuarios.where((u) {
      return _selectedRoleFilter == 'Todos' || u['rol'] == _selectedRoleFilter;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Gestión de Usuarios'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _crearUsuario,
        backgroundColor: AppColors.primaryRed,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              initialValue: _selectedRoleFilter,
              decoration: InputDecoration(
                labelText: 'Filtrar por Rol',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: _roles.map((r) {
                return DropdownMenuItem(value: r, child: Text(r.toUpperCase()));
              }).toList(),
              onChanged: (val) {
                if (val != null) {
                  setState(() {
                    _selectedRoleFilter = val;
                  });
                }
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: filteredUsers.isEmpty
                  ? const Center(child: Text('No hay usuarios en este rol.'))
                  : ListView.builder(
                      itemCount: filteredUsers.length,
                      itemBuilder: (context, index) {
                        final user = filteredUsers[index];
                        return Card(
                          elevation: 1,
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            title: Text(user['nombre']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text('Doc: ${user['cedula']} | Rol: ${user['rol']!.toUpperCase()}'),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit, color: Colors.blue),
                                  onPressed: () => _editarUsuario(user),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () => _eliminarUsuario(user),
                                ),
                              ],
                            ),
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
