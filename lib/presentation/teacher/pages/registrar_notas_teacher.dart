import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';

class RegistrarNotasTeacherPage extends StatefulWidget {
  final String materiaNombre;

  const RegistrarNotasTeacherPage({
    super.key,
    required this.materiaNombre,
  });

  @override
  State<RegistrarNotasTeacherPage> createState() => _RegistrarNotasTeacherPageState();
}

class _RegistrarNotasTeacherPageState extends State<RegistrarNotasTeacherPage> {
  final _formKey = GlobalKey<FormState>();
  int _selectedPeriodIndex = 0; // P1 por defecto

  // Datos simulados
  final List<String> _periods = ['P1', 'P2', 'P3', 'P4'];
  final List<String> _estudiantes = ['Carlos Pérez', 'Laura Sánchez', 'Diego Torres', 'Valentina Ríos', 'Miguel Herrera'];

  // Actividades por periodo
  final Map<int, List<String>> _actividades = {
    0: ['Quiz 1', 'Taller 1'],
    1: ['Quiz 1'],
    2: [],
    3: [],
  };

  String? _selectedActivity;

  // Notas guardadas en memoria
  // Estudiante -> Actividad -> Nota
  final Map<String, Map<String, TextEditingController>> _controllers = {};

  @override
  void initState() {
    super.initState();
    // Inicializar controladores para cada estudiante
    for (var est in _estudiantes) {
      _controllers[est] = {};
    }
    // Seleccionar primera actividad si hay
    if (_actividades[0]!.isNotEmpty) {
      _selectedActivity = _actividades[0]![0];
      _inicializarControllersParaActividad(_selectedActivity!);
    }
  }

  void _inicializarControllersParaActividad(String actividad) {
    for (var est in _estudiantes) {
      if (!_controllers[est]!.containsKey(actividad)) {
        // Simular nota aleatoria o vacía
        _controllers[est]![actividad] = TextEditingController(text: '4.0');
      }
    }
  }

  @override
  void dispose() {
    _controllers.forEach((est, map) {
      map.forEach((act, ctrl) {
        ctrl.dispose();
      });
    });
    super.dispose();
  }

  void _agregarActividad() {
    final nameController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Nueva Actividad'),
          content: TextField(
            controller: nameController,
            decoration: const InputDecoration(labelText: 'Nombre de la actividad'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                final name = nameController.text.trim();
                if (name.isNotEmpty) {
                  setState(() {
                    _actividades[_selectedPeriodIndex]!.add(name);
                    _selectedActivity = name;
                    _inicializarControllersParaActividad(name);
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text('Crear'),
            ),
          ],
        );
      },
    );
  }

  void _guardarNotas() {
    if (!_formKey.currentState!.validate()) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Notas guardadas correctamente'),
        backgroundColor: AppColors.primaryGreen,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final periodActivities = _actividades[_selectedPeriodIndex] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text('Notas: ${widget.materiaNombre}'),
        centerTitle: true,
      ),
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Choice Chips Periodo
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(_periods.length, (index) {
                    return ChoiceChip(
                      label: Text(_periods[index]),
                      selected: _selectedPeriodIndex == index,
                      onSelected: (val) {
                        if (val) {
                          setState(() {
                            _selectedPeriodIndex = index;
                            final acts = _actividades[index] ?? [];
                            if (acts.isNotEmpty) {
                              _selectedActivity = acts[0];
                              _inicializarControllersParaActividad(_selectedActivity!);
                            } else {
                              _selectedActivity = null;
                            }
                          });
                        }
                      },
                    );
                  }),
                ),
                const SizedBox(height: 16),
                // Actividades del período
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Actividades:',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    TextButton.icon(
                      onPressed: _agregarActividad,
                      icon: const Icon(Icons.add),
                      label: const Text('Nueva'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 40,
                  child: periodActivities.isEmpty
                      ? const Center(
                          child: Text(
                            'Sin actividades registradas',
                            style: TextStyle(color: AppColors.textSecondary, fontStyle: FontStyle.italic),
                          ),
                        )
                      : ListView(
                          scrollDirection: Axis.horizontal,
                          children: periodActivities.map((act) {
                            final isSel = _selectedActivity == act;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: ChoiceChip(
                                label: Text(act),
                                selected: isSel,
                                onSelected: (val) {
                                  if (val) {
                                    setState(() {
                                      _selectedActivity = act;
                                      _inicializarControllersParaActividad(act);
                                    });
                                  }
                                },
                              ),
                            );
                          }).toList(),
                        ),
                ),
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 16),
                // Formulario de Notas
                Expanded(
                  child: _selectedActivity == null
                      ? const Center(
                          child: Text(
                            'Seleccione o cree una actividad para calificar.',
                            style: TextStyle(color: AppColors.textSecondary),
                          ),
                        )
                      : ListView.builder(
                          itemCount: _estudiantes.length,
                          itemBuilder: (context, index) {
                            final est = _estudiantes[index];
                            final ctrl = _controllers[est]![_selectedActivity!];

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12.0),
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      est,
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: CustomTextField(
                                      label: 'Nota',
                                      controller: ctrl,
                                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                      validator: (val) {
                                        if (val == null || val.trim().isEmpty) {
                                          return 'Requerido';
                                        }
                                        final numVal = double.tryParse(val);
                                        if (numVal == null || numVal < 1.0 || numVal > 5.0) {
                                          return 'Rango: 1.0 - 5.0';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
                const SizedBox(height: 16),
                if (_selectedActivity != null)
                  CustomButton(
                    text: 'Guardar Notas',
                    onPressed: _guardarNotas,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
