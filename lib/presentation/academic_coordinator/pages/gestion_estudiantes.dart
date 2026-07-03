import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class GestionEstudiantesPage extends StatefulWidget {
  const GestionEstudiantesPage({super.key});

  @override
  State<GestionEstudiantesPage> createState() => _GestionEstudiantesPageState();
}

class _OpenEstudianteBottomSheet {
  static void show(BuildContext context, Map<String, dynamic> est) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                est['nombre'],
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                'Código: ${est['codigo']} | Grupo: ${est['grupo']}',
                style: const TextStyle(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              const Text('Resumen Académico', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Promedio General: ${est['promedio']}'),
                  Text('Asistencia: ${est['asistencia']}'),
                ],
              ),
              const SizedBox(height: 20),
              const Text('Seguimiento Reciente', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Text(
                est['seguimiento'] ?? 'Sin seguimientos registrados.',
                style: const TextStyle(fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}

class _GestionEstudiantesPageState extends State<GestionEstudiantesPage> {
  final List<Map<String, dynamic>> _estudiantes = [
    {
      'nombre': 'Carlos Pérez',
      'grupo': '801',
      'codigo': 'EST-2025-001',
      'promedio': '4.3',
      'asistencia': '92%',
      'seguimiento': 'El estudiante mejoró significativamente en sus notas de matemáticas.'
    },
    {
      'nombre': 'Laura Sánchez',
      'grupo': '801',
      'codigo': 'EST-2025-002',
      'promedio': '3.9',
      'asistencia': '95%',
      'seguimiento': null
    },
    {
      'nombre': 'Diego Torres',
      'grupo': '901',
      'codigo': 'EST-2025-003',
      'promedio': '3.2',
      'asistencia': '88%',
      'seguimiento': 'Llamado de atención por comportamiento.'
    },
    {
      'nombre': 'Valentina Ríos',
      'grupo': '1001',
      'codigo': 'EST-2025-004',
      'promedio': '4.7',
      'asistencia': '98%',
      'seguimiento': null
    },
  ];

  String _searchQuery = '';
  String _selectedGroup = 'Todos';
  final List<String> _grupos = ['Todos', '801', '901', '1001', '1101'];

  @override
  Widget build(BuildContext context) {
    final filteredEstudiantes = _estudiantes.where((est) {
      final matchesSearch = est['nombre'].toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesGroup = _selectedGroup == 'Todos' || est['grupo'] == _selectedGroup;
      return matchesSearch && matchesGroup;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Gestión de Estudiantes'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Buscar estudiante...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onChanged: (val) {
                      setState(() {
                        _searchQuery = val;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: DropdownButtonFormField<String>(
                    initialValue: _selectedGroup,
                    decoration: InputDecoration(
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
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: filteredEstudiantes.isEmpty
                  ? const Center(child: Text('No se encontraron estudiantes.'))
                  : ListView.builder(
                      itemCount: filteredEstudiantes.length,
                      itemBuilder: (context, index) {
                        final est = filteredEstudiantes[index];
                        return Card(
                          elevation: 1,
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            title: Text(est['nombre'], style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text('Grupo: ${est['grupo']} | Código: ${est['codigo']}'),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => _OpenEstudianteBottomSheet.show(context, est),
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
