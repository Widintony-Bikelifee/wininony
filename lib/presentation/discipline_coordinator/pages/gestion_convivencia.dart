import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';

class GestionConvivenciaPage extends StatefulWidget {
  const GestionConvivenciaPage({super.key});

  @override
  State<GestionConvivenciaPage> createState() => _GestionConvivenciaPageState();
}

class _GestionConvivenciaPageState extends State<GestionConvivenciaPage> {
  // Datos simulados
  final List<Map<String, dynamic>> _registros = [
    {
      'nombre': 'Carlos Pérez',
      'tipo': 'Reconocimiento',
      'descripcion': 'Reconocimiento por participación destacada en la semana de las matemáticas.',
      'fecha': '10-Jun-2025',
    },
    {
      'nombre': 'Carlos Pérez',
      'tipo': 'Falta leve',
      'descripcion': 'Llegadas tarde recurrentes al primer bloque de clases.',
      'fecha': '05-Jun-2025',
    },
    {
      'nombre': 'Diego Torres',
      'tipo': 'Falta grave',
      'descripcion': 'Agresión verbal hacia un compañero durante el descanso.',
      'fecha': '01-Jun-2025',
    },
  ];

  final List<String> _estudiantesSimulados = [
    'Carlos Pérez',
    'Laura Sánchez',
    'Diego Torres',
    'Valentina Ríos',
    'Miguel Herrera',
  ];

  final List<String> _tiposFalta = ['Reconocimiento', 'Falta leve', 'Falta grave'];

  String _selectedFilter = 'Todos';

  void _crearRegistro() {
    String selectedEstudiante = _estudiantesSimulados[0];
    String selectedTipo = _tiposFalta[0];
    final descCtrl = TextEditingController();
    DateTime selectedFecha = DateTime.now();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Nuevo Registro Convivencial'),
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
                      decoration: const InputDecoration(labelText: 'Tipo de Registro'),
                      items: _tiposFalta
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
                        _registros.add({
                          'nombre': selectedEstudiante,
                          'tipo': selectedTipo,
                          'descripcion': desc,
                          'fecha': DateFormat('dd-MMM-yyyy').format(selectedFecha),
                        });
                      });
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Registro convivencial creado correctamente'),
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
    final filteredRegistros = _registros.where((r) {
      return _selectedFilter == 'Todos' || r['tipo'] == _selectedFilter;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Gestión de Convivencia'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _crearRegistro,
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
                DropdownMenuItem(value: 'Reconocimiento', child: Text('Reconocimiento')),
                DropdownMenuItem(value: 'Falta leve', child: Text('Falta leve')),
                DropdownMenuItem(value: 'Falta grave', child: Text('Falta grave')),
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
              child: filteredRegistros.isEmpty
                  ? const Center(child: Text('No hay registros de convivencia.'))
                  : ListView.builder(
                      itemCount: filteredRegistros.length,
                      itemBuilder: (context, index) {
                        final reg = filteredRegistros[index];
                        Color badgeColor = Colors.green;
                        if (reg['tipo'] == 'Falta leve') badgeColor = Colors.orange;
                        if (reg['tipo'] == 'Falta grave') badgeColor = Colors.red;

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
                                      reg['nombre'],
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: badgeColor.withValues(alpha: 0.1),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        reg['tipo'],
                                        style: TextStyle(color: badgeColor, fontSize: 10, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Fecha: ${reg['fecha']}',
                                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                                ),
                                const SizedBox(height: 8),
                                Text(reg['descripcion']),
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
