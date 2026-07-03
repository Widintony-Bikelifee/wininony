import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';

class SeguimientosTeacherPage extends StatefulWidget {
  const SeguimientosTeacherPage({super.key});

  @override
  State<SeguimientosTeacherPage> createState() => _SeguimientosTeacherPageState();
}

class _SeguimientosTeacherPageState extends State<SeguimientosTeacherPage> {
  final List<String> _estudiantes = ['Carlos Pérez', 'Laura Sánchez', 'Diego Torres', 'Valentina Ríos', 'Miguel Herrera'];

  // Historial de seguimientos por estudiante
  final Map<String, List<Map<String, String>>> _seguimientosData = {
    'Carlos Pérez': [
      {'tipo': 'Académico', 'fecha': '08-Jun-2025', 'descripcion': 'El estudiante mejoró en matemáticas'},
    ],
    'Laura Sánchez': [],
    'Diego Torres': [],
    'Valentina Ríos': [],
    'Miguel Herrera': [],
  };

  String? _selectedStudent;

  void _abrirRegistrarSeguimiento(String estudiante) {
    String selectedTipo = 'Académico';
    final descripcionController = TextEditingController();
    DateTime? selectedFecha = DateTime.now();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text('Registrar Seguimiento para $estudiante'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: selectedTipo,
                      decoration: const InputDecoration(labelText: 'Tipo de Seguimiento'),
                      items: const [
                        DropdownMenuItem(value: 'Académico', child: Text('Académico')),
                        DropdownMenuItem(value: 'Convivencial', child: Text('Convivencial')),
                      ],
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
                      controller: descripcionController,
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
                      label: Text('Fecha: ${DateFormat('dd-MMM-yyyy').format(selectedFecha!)}'),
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
                    if (descripcionController.text.trim().isEmpty) return;
                    setState(() {
                      _seguimientosData[estudiante]!.add({
                        'tipo': selectedTipo,
                        'fecha': DateFormat('dd-MMM-yyyy').format(selectedFecha!),
                        'descripcion': descripcionController.text.trim(),
                      });
                    });
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Seguimiento registrado con éxito'),
                        backgroundColor: AppColors.primaryGreen,
                      ),
                    );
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
    if (_selectedStudent != null) {
      return _buildStudentDetail(_selectedStudent!);
    }

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Estudiantes de mi Grupo (801)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: _estudiantes.length,
                itemBuilder: (context, index) {
                  final est = _estudiantes[index];
                  final segCount = _seguimientosData[est]?.length ?? 0;
                  return Card(
                    elevation: 1,
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      title: Text(est),
                      subtitle: Text('$segCount seguimientos registrados'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        setState(() {
                          _selectedStudent = est;
                        });
                      },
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

  Widget _buildStudentDetail(String estudiante) {
    final history = _seguimientosData[estudiante] ?? [];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            setState(() {
              _selectedStudent = null;
            });
          },
        ),
        title: Text('Detalle: $estudiante'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Historial de Seguimientos',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ElevatedButton.icon(
                  onPressed: () => _abrirRegistrarSeguimiento(estudiante),
                  icon: const Icon(Icons.add),
                  label: const Text('Agregar'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: history.isEmpty
                  ? const Center(
                      child: Text(
                        'Sin seguimientos registrados.',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    )
                  : ListView.builder(
                      itemCount: history.length,
                      itemBuilder: (context, index) {
                        final seg = history[index];
                        final isAcademico = seg['tipo'] == 'Académico';
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: (isAcademico ? Colors.blue : Colors.purple).withValues(alpha: 0.1),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        seg['tipo']!,
                                        style: TextStyle(
                                            color: isAcademico ? Colors.blue : Colors.purple,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12),
                                      ),
                                    ),
                                    Text(
                                      seg['fecha']!,
                                      style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  seg['descripcion']!,
                                  style: const TextStyle(fontSize: 14, color: AppColors.textPrimary),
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
