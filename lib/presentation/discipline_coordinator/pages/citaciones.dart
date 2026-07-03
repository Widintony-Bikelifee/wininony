import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';

class CitacionesPage extends StatefulWidget {
  const CitacionesPage({super.key});

  @override
  State<CitacionesPage> createState() => _CitacionesPageState();
}

class _CitacionesPageState extends State<CitacionesPage> {
  // Datos simulados
  final List<Map<String, dynamic>> _citaciones = [
    {
      'id': '1',
      'estudiante': 'Carlos Pérez',
      'padre': 'María González',
      'motivo': 'Reunión de seguimiento académico y disciplinario por rendimiento en periodo 2.',
      'fecha': '25-Jun-2025',
      'hora': '10:00 AM',
      'realizada': false,
      'asistio': null,
      'observaciones': '',
    },
    {
      'id': '2',
      'estudiante': 'Laura Sánchez',
      'padre': 'Pedro Sánchez',
      'motivo': 'Firma de compromiso convivencial.',
      'fecha': '26-Jun-2025',
      'hora': '08:30 AM',
      'realizada': false,
      'asistio': null,
      'observaciones': '',
    },
  ];

  final Map<String, String> _estudiantePadreMap = {
    'Carlos Pérez': 'María González',
    'Laura Sánchez': 'Pedro Sánchez',
    'Diego Torres': 'Sofía Torres',
    'Valentina Ríos': 'Margarita Ríos',
    'Miguel Herrera': 'Juan Herrera',
  };

  void _marcarRealizada(Map<String, dynamic> cit) {
    bool asistio = true;
    final obsCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Marcar Citación Realizada'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('¿Asistió el acudiente?'),
                      Switch(
                        value: asistio,
                        onChanged: (val) {
                          setDialogState(() {
                            asistio = val;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: obsCtrl,
                    decoration: const InputDecoration(labelText: 'Observaciones / Acuerdos'),
                    maxLines: 2,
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
                    setState(() {
                      cit['realizada'] = true;
                      cit['asistio'] = asistio;
                      cit['observaciones'] = obsCtrl.text.trim();
                    });
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Citación marcada como realizada'),
                        backgroundColor: AppColors.primaryGreen,
                      ),
                    );
                  },
                  child: const Text('Confirmar'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _crearCitacion() {
    String chosenEstudiante = _estudiantePadreMap.keys.first;
    final motivoCtrl = TextEditingController();
    DateTime chosenFecha = DateTime.now();
    TimeOfDay chosenHora = const TimeOfDay(hour: 8, minute: 0);

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Nueva Citación'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: chosenEstudiante,
                      decoration: const InputDecoration(labelText: 'Seleccionar Estudiante'),
                      items: _estudiantePadreMap.keys
                          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setDialogState(() {
                            chosenEstudiante = val;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Acudiente: ${_estudiantePadreMap[chosenEstudiante]}',
                      style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: motivoCtrl,
                      decoration: const InputDecoration(labelText: 'Motivo de la citación'),
                      maxLines: 2,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () async {
                              final picked = await showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime.now(),
                                lastDate: DateTime.now().add(const Duration(days: 30)),
                              );
                              if (picked != null) {
                                setDialogState(() => chosenFecha = picked);
                              }
                            },
                            child: Text(DateFormat('dd-MMM-yyyy').format(chosenFecha)),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () async {
                              final picked = await showTimePicker(
                                context: context,
                                initialTime: chosenHora,
                              );
                              if (picked != null) {
                                setDialogState(() => chosenHora = picked);
                              }
                            },
                            child: Text(chosenHora.format(context)),
                          ),
                        ),
                      ],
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
                    final mot = motivoCtrl.text.trim();
                    if (mot.isNotEmpty) {
                      setState(() {
                        _citaciones.add({
                          'id': DateTime.now().toString(),
                          'estudiante': chosenEstudiante,
                          'padre': _estudiantePadreMap[chosenEstudiante]!,
                          'motivo': mot,
                          'fecha': DateFormat('dd-MMM-yyyy').format(chosenFecha),
                          'hora': chosenHora.format(context),
                          'realizada': false,
                          'asistio': null,
                          'observaciones': '',
                        });
                      });
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Citación creada correctamente'),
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
    final pendientes = _citaciones.where((c) => !c['realizada']).toList();
    final realizadas = _citaciones.where((c) => c['realizada']).toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          title: const Text('Gestión de Citaciones'),
          centerTitle: true,
          bottom: const TabBar(
            labelColor: AppColors.primaryRed,
            unselectedLabelColor: AppColors.textSecondary,
            indicatorColor: AppColors.primaryRed,
            tabs: [
              Tab(text: 'Pendientes'),
              Tab(text: 'Realizadas'),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _crearCitacion,
          backgroundColor: AppColors.primaryRed,
          child: const Icon(Icons.add, color: Colors.white),
        ),
        body: TabBarView(
          children: [
            _buildList(pendientes, isPendiente: true),
            _buildList(realizadas),
          ],
        ),
      ),
    );
  }

  Widget _buildList(List<Map<String, dynamic>> list, {bool isPendiente = false}) {
    if (list.isEmpty) {
      return const Center(child: Text('No hay citaciones en esta sección.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final c = list[index];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  c['estudiante'],
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text('Acudiente: ${c['padre']}', style: const TextStyle(color: AppColors.textSecondary)),
                const SizedBox(height: 8),
                Text('Fecha: ${c['fecha']} a las ${c['hora']}'),
                const SizedBox(height: 8),
                Text('Motivo: ${c['motivo']}'),
                if (!isPendiente) ...[
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Asistió:', style: TextStyle(fontWeight: FontWeight.bold)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: (c['asistio'] == true ? Colors.green : Colors.red).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          c['asistio'] == true ? 'SÍ' : 'NO',
                          style: TextStyle(color: c['asistio'] == true ? Colors.green : Colors.red, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  if (c['observaciones'].toString().isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text('Observación: ${c['observaciones']}', style: const TextStyle(fontStyle: FontStyle.italic)),
                  ],
                ],
                if (isPendiente) ...[
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => _marcarRealizada(c),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryGreen,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Marcar Realizada'),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
