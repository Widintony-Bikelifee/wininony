import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';

class SeguimientosPage extends StatefulWidget {
  const SeguimientosPage({super.key});

  @override
  State<SeguimientosPage> createState() => _SeguimientosPageState();
}

class _SeguimientosPageState extends State<SeguimientosPage> {
  // Datos simulados
  final List<Map<String, dynamic>> _seguimientos = [
    {
      'nombre': 'Carlos Pérez',
      'tipo': 'Académico',
      'fecha': '08-Jun-2025',
      'descripcion': 'El estudiante mejoró notablemente en el desarrollo de actividades matemáticas.',
      'autor': 'Prof. Ana Martínez',
    },
    {
      'nombre': 'Diego Torres',
      'tipo': 'Convivencial',
      'fecha': '03-Jun-2025',
      'descripcion': 'Se dialoga con el alumno acerca de su comportamiento en clase de historia.',
      'autor': 'Prof. Díaz',
    },
  ];

  final List<String> _estudiantesSimulados = [
    'Carlos Pérez',
    'Laura Sánchez',
    'Diego Torres',
    'Valentina Ríos',
    'Miguel Herrera',
  ];

  final List<String> _tiposSeguimiento = ['Académico', 'Convivencial'];

  String _selectedFilter = 'Todos';

  void _crearSeguimiento() {
    String selectedEstudiante = _estudiantesSimulados[0];
    String selectedTipo = _tiposSeguimiento[0];
    final descCtrl = TextEditingController();
    DateTime selectedFecha = DateTime.now();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Registrar Seguimiento Propio'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: selectedEstudiante,
                      decoration: const InputDecoration(labelText: 'Estudiante'),
                      items: _estudiantesSimulados
                          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setDialogState(() {
                            selectedEstudiante = val;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: selectedTipo,
                      decoration: const InputDecoration(labelText: 'Tipo de Seguimiento'),
                      items: _tiposSeguimiento
                          .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                          .toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setDialogState(() {
                            selectedTipo = val;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: descCtrl,
                      decoration: const InputDecoration(labelText: 'Descripción'),
                      maxLines: 3,
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime.now().subtract(const Duration(days: 30)),
                          lastDate: DateTime.now().add(const Duration(days: 30)),
                        );
                        if (picked != null) {
                          setDialogState(() {
                            selectedFecha = picked;
                          });
                        }
                      },
                      icon: const Icon(Icons.calendar_month),
                      label: Text('Fecha: ${DateFormat('dd-MMM-yyyy').format(selectedFecha)}'),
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
                    final desc = descCtrl.text.trim();
                    if (desc.isNotEmpty) {
                      setState(() {
                        _seguimientos.add({
                          'nombre': selectedEstudiante,
                          'tipo': selectedTipo,
                          'descripcion': desc,
                          'fecha': DateFormat('dd-MMM-yyyy').format(selectedFecha),
                          'autor': 'Coord. Martínez',
                        });
                      });
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Seguimiento registrado correctamente'),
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
    final filteredSeguimientos = _seguimientos.where((s) {
      return _selectedFilter == 'Todos' || s['tipo'] == _selectedFilter;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Bitácora de Seguimientos'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _crearSeguimiento,
        backgroundColor: AppColors.primaryRed,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              initialValue: _selectedFilter,
              decoration: InputDecoration(
                labelText: 'Filtrar por Tipo',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: const [
                DropdownMenuItem(value: 'Todos', child: Text('Todos')),
                DropdownMenuItem(value: 'Académico', child: Text('Académico')),
                DropdownMenuItem(value: 'Convivencial', child: Text('Convivencial')),
              ],
              onChanged: (val) {
                if (val != null) {
                  setState(() {
                    _selectedFilter = val;
                  });
                }
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: filteredSeguimientos.isEmpty
                  ? const Center(child: Text('No hay seguimientos registrados.'))
                  : ListView.builder(
                      itemCount: filteredSeguimientos.length,
                      itemBuilder: (context, index) {
                        final seg = filteredSeguimientos[index];
                        final isAcademico = seg['tipo'] == 'Académico';

                        return Card(
                          elevation: 1,
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      seg['nombre'],
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: (isAcademico ? Colors.blue : Colors.purple).withValues(alpha: 0.1),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        seg['tipo'],
                                        style: TextStyle(
                                            color: isAcademico ? Colors.blue : Colors.purple,
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Fecha: ${seg['fecha']} | Por: ${seg['autor']}',
                                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                                ),
                                const SizedBox(height: 8),
                                Text(seg['descripcion']),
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
