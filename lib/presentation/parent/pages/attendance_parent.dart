import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';

class AttendanceParentPage extends StatefulWidget {
  const AttendanceParentPage({super.key});

  @override
  State<AttendanceParentPage> createState() => _AttendanceParentPageState();
}

class _AttendanceParentPageState extends State<AttendanceParentPage> {
  final _formKey = GlobalKey<FormState>();

  // Datos simulados
  final List<Map<String, String>> _hijos = [
    {'nombre': 'Carlos Pérez', 'grado': '8°', 'grupo': '801'},
    {'nombre': 'Ana Pérez', 'grado': '6°', 'grupo': '601'},
  ];

  late Map<String, String> _hijoSeleccionadoResumen;
  late Map<String, String> _hijoSeleccionadoPermiso;

  final _cedulaSolicitanteController = TextEditingController();
  final _nombreSolicitanteController = TextEditingController();
  final _telefonoController = TextEditingController();
  final _motivoController = TextEditingController();
  final _observacionesController = TextEditingController();

  DateTime? _fechaAusencia;
  bool _isCedulaValida = false;

  final List<Map<String, dynamic>> _recordsSimulados = [
    {'fecha': '12/06/2026', 'materia': 'Matemáticas', 'estado': 'Presente'},
    {'fecha': '13/06/2026', 'materia': 'Español', 'estado': 'Ausente'},
    {'fecha': '14/06/2026', 'materia': 'Inglés', 'estado': 'Tardanza'},
    {'fecha': '15/06/2026', 'materia': 'Ciencias', 'estado': 'Excusado'},
  ];

  final List<Map<String, String>> _permisosEnviados = [
    {
      'hijo': 'Carlos Pérez',
      'fecha': '15-Jun-2025',
      'motivo': 'Cita médica',
      'estado': 'Aprobado',
    },
    {
      'hijo': 'Ana Pérez',
      'fecha': '20-Jun-2025',
      'motivo': 'Diligencia familiar',
      'estado': 'Pendiente',
    },
  ];

  @override
  void initState() {
    super.initState();
    _hijoSeleccionadoResumen = _hijos[0];
    _hijoSeleccionadoPermiso = _hijos[0];

    _cedulaSolicitanteController.addListener(_onCedulaChanged);
  }

  @override
  void dispose() {
    _cedulaSolicitanteController.removeListener(_onCedulaChanged);
    _cedulaSolicitanteController.dispose();
    _nombreSolicitanteController.dispose();
    _telefonoController.dispose();
    _motivoController.dispose();
    _observacionesController.dispose();
    super.dispose();
  }

  void _onCedulaChanged() {
    final text = _cedulaSolicitanteController.text.trim();
    if (text == '234567') {
      if (!_isCedulaValida) {
        setState(() {
          _isCedulaValida = true;
          _nombreSolicitanteController.text = 'María González';
        });
      }
    } else {
      if (_isCedulaValida) {
        setState(() {
          _isCedulaValida = false;
          _nombreSolicitanteController.clear();
        });
      }
    }
  }

  Future<void> _seleccionarFecha() async {
    final escogida = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (escogida != null) {
      setState(() {
        _fechaAusencia = escogida;
      });
    }
  }

  void _enviarSolicitud() {
    if (!_formKey.currentState!.validate()) return;
    if (_fechaAusencia == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Seleccione la fecha de ausencia'),
          backgroundColor: AppColors.primaryRed,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Permiso enviado. Estado: Pendiente'),
        backgroundColor: AppColors.primaryGreen,
      ),
    );

    // Limpiar formulario
    setState(() {
      _cedulaSolicitanteController.clear();
      _nombreSolicitanteController.clear();
      _telefonoController.clear();
      _motivoController.clear();
      _observacionesController.clear();
      _fechaAusencia = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // SECCIÓN 1: Resumen de Asistencia
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Resumen de Asistencia',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<Map<String, String>>(
                      initialValue: _hijoSeleccionadoResumen,
                      decoration: const InputDecoration(
                        labelText: 'Seleccionar Hijo',
                        border: OutlineInputBorder(),
                      ),
                      items: _hijos.map((hijo) {
                        return DropdownMenuItem(
                          value: hijo,
                          child: Text('${hijo['nombre']} (${hijo['grado']} - ${hijo['grupo']})'),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setState(() {
                            _hijoSeleccionadoResumen = val;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    // Estadísticas
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStatItem('Presentes', '28', Colors.green),
                        _buildStatItem('Ausentes', '2', Colors.red),
                        _buildStatItem('Tardanzas', '1', Colors.orange),
                        _buildStatItem('Excusados', '1', Colors.purple),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Registros recientes:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _recordsSimulados.length,
                      itemBuilder: (context, index) {
                        final rec = _recordsSimulados[index];
                        Color badgeColor = Colors.grey;
                        if (rec['estado'] == 'Presente') badgeColor = Colors.green;
                        if (rec['estado'] == 'Ausente') badgeColor = Colors.red;
                        if (rec['estado'] == 'Tardanza') badgeColor = Colors.orange;
                        if (rec['estado'] == 'Excusado') badgeColor = Colors.purple;

                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(rec['materia']!),
                          subtitle: Text(rec['fecha']!),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: badgeColor.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              rec['estado']!,
                              style: TextStyle(color: badgeColor, fontWeight: FontWeight.bold),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // SECCIÓN 2: Solicitar Permiso
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ExpansionTile(
                title: const Text(
                  'Solicitar Permiso de Inasistencia',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CustomTextField(
                            label: 'Cédula del Solicitante',
                            controller: _cedulaSolicitanteController,
                            keyboardType: TextInputType.number,
                            validator: (val) {
                              if (val != '234567') {
                                return 'La cédula debe ser la suya (234567)';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 12),
                          CustomTextField(
                            label: 'Nombre completo',
                            controller: _nombreSolicitanteController,
                          ),
                          const SizedBox(height: 12),
                          CustomTextField(
                            label: 'Teléfono de contacto',
                            controller: _telefonoController,
                            keyboardType: TextInputType.phone,
                            validator: (val) => val == null || val.trim().isEmpty ? 'Ingrese un teléfono' : null,
                          ),
                          const SizedBox(height: 12),
                          DropdownButtonFormField<Map<String, String>>(
                            initialValue: _hijoSeleccionadoPermiso,
                            decoration: const InputDecoration(
                              labelText: 'Hijo para el que solicita',
                              border: OutlineInputBorder(),
                            ),
                            items: _hijos.map((hijo) {
                              return DropdownMenuItem(
                                value: hijo,
                                child: Text(hijo['nombre']!),
                              );
                            }).toList(),
                            onChanged: (val) {
                              if (val != null) {
                                setState(() {
                                  _hijoSeleccionadoPermiso = val;
                                });
                              }
                            },
                          ),
                          const SizedBox(height: 12),
                          // DatePicker
                          OutlinedButton.icon(
                            onPressed: _seleccionarFecha,
                            icon: const Icon(Icons.calendar_month),
                            label: Text(_fechaAusencia == null
                                ? 'Seleccionar Fecha de Ausencia'
                                : 'Fecha: ${DateFormat('dd-MMM-yyyy').format(_fechaAusencia!)}'),
                          ),
                          const SizedBox(height: 12),
                          CustomTextField(
                            label: 'Motivo',
                            controller: _motivoController,
                            validator: (val) => val == null || val.trim().isEmpty ? 'Ingrese el motivo' : null,
                          ),
                          const SizedBox(height: 12),
                          CustomTextField(
                            label: 'Observaciones (opcional)',
                            controller: _observacionesController,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Función disponible próximamente')),
                              );
                            },
                            icon: const Icon(Icons.attach_file),
                            label: const Text('Adjuntar Evidencia'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.lightGrey,
                              foregroundColor: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 16),
                          CustomButton(
                            text: 'Enviar Solicitud',
                            onPressed: _enviarSolicitud,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // SECCIÓN 3: Mis Permisos Enviados
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Mis Permisos Enviados',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: 12),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _permisosEnviados.length,
                      itemBuilder: (context, index) {
                        final perm = _permisosEnviados[index];
                        Color badgeColor = Colors.orange;
                        if (perm['estado'] == 'Aprobado') badgeColor = Colors.green;
                        if (perm['estado'] == 'Rechazado') badgeColor = Colors.red;

                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text('${perm['hijo']} — ${perm['motivo']}'),
                          subtitle: Text(perm['fecha']!),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: badgeColor.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              perm['estado']!,
                              style: TextStyle(color: badgeColor, fontWeight: FontWeight.bold),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String title, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 4),
        Text(title, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
      ],
    );
  }
}
