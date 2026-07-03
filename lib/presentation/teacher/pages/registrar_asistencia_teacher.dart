import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';

class RegistrarAsistenciaTeacherPage extends StatefulWidget {
  final String materiaNombre;
  final String grupoNombre;

  const RegistrarAsistenciaTeacherPage({
    super.key,
    required this.materiaNombre,
    required this.grupoNombre,
  });

  @override
  State<RegistrarAsistenciaTeacherPage> createState() => _RegistrarAsistenciaTeacherPageState();
}

class _RegistrarAsistenciaTeacherPageState extends State<RegistrarAsistenciaTeacherPage> {
  DateTime _fecha = DateTime.now();
  final List<String> _estudiantes = ['Carlos Pérez', 'Laura Sánchez', 'Diego Torres', 'Valentina Ríos', 'Miguel Herrera'];

  // Estados de asistencia
  // Estudiante -> Estado
  final Map<String, String> _asistenciaEstados = {};
  // Estudiante -> Observacion
  final Map<String, TextEditingController> _observacionControllers = {};
  // Estudiante -> Mostrar observacion?
  final Map<String, bool> _mostrarObservaciones = {};

  @override
  void initState() {
    super.initState();
    for (var est in _estudiantes) {
      _asistenciaEstados[est] = 'Presente';
      _observacionControllers[est] = TextEditingController();
      _mostrarObservaciones[est] = false;
    }
  }

  @override
  void dispose() {
    _observacionControllers.forEach((key, ctrl) => ctrl.dispose());
    super.dispose();
  }

  Future<void> _seleccionarFecha() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _fecha,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (picked != null) {
      setState(() {
        _fecha = picked;
      });
    }
  }

  void _guardarRegistro() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Asistencia guardada correctamente'),
        backgroundColor: AppColors.primaryGreen,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrar Asistencia'),
        centerTitle: true,
      ),
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Text(
                '${widget.materiaNombre} — Grupo ${widget.grupoNombre}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              // Date picker
              OutlinedButton.icon(
                onPressed: _seleccionarFecha,
                icon: const Icon(Icons.calendar_month),
                label: Text('Fecha: ${DateFormat('dd-MMM-yyyy').format(_fecha)}'),
              ),
              const SizedBox(height: 8),
              const Text(
                'Registro existente — puedes modificarlo',
                style: TextStyle(color: AppColors.primaryGold, fontSize: 12, fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              // Student List
              Expanded(
                child: ListView.builder(
                  itemCount: _estudiantes.length,
                  itemBuilder: (context, index) {
                    final est = _estudiantes[index];
                    final currentEstado = _asistenciaEstados[est]!;
                    final showObs = _mostrarObservaciones[est]!;
                    final ctrl = _observacionControllers[est]!;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    est,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(
                                    showObs ? Icons.comment : Icons.add_comment,
                                    color: showObs ? AppColors.primaryGreen : AppColors.textSecondary,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _mostrarObservaciones[est] = !showObs;
                                    });
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            // SegmentedButton
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: SegmentedButton<String>(
                                showSelectedIcon: false,
                                segments: const [
                                  ButtonSegment(value: 'Presente', label: Text('Pres')),
                                  ButtonSegment(value: 'Ausente', label: Text('Aus')),
                                  ButtonSegment(value: 'Tardanza', label: Text('Tar')),
                                  ButtonSegment(value: 'Excusado', label: Text('Exc')),
                                ],
                                selected: {currentEstado},
                                onSelectionChanged: (newSel) {
                                  setState(() {
                                    _asistenciaEstados[est] = newSel.first;
                                  });
                                },
                              ),
                            ),
                            if (showObs) ...[
                              const SizedBox(height: 8),
                              CustomTextField(
                                label: 'Observación',
                                controller: ctrl,
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              CustomButton(
                text: 'Guardar Registro',
                onPressed: _guardarRegistro,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
