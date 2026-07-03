import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';

class ControlNotasPage extends StatefulWidget {
  const ControlNotasPage({super.key});

  @override
  State<ControlNotasPage> createState() => _ControlNotasPageState();
}

class _ControlNotasPageState extends State<ControlNotasPage> {
  // Filtros
  final List<String> _grupos = ['801', '901', '1001'];
  final List<String> _materias = ['Matemáticas', 'Español', 'Ciencias'];
  final List<String> _periodos = ['Periodo 1', 'Periodo 2', 'Periodo 3', 'Periodo 4'];

  String _selectedGroup = '801';
  String _selectedMateria = 'Matemáticas';
  String _selectedPeriodo = 'Periodo 2';

  // Datos de notas simulados
  final List<Map<String, dynamic>> _estudiantesNotas = [
    {
      'nombre': 'Carlos Pérez',
      'notas': {'Quiz 1': '4.5', 'Taller 1': '3.8', 'Evaluación': '4.0'}
    },
    {
      'nombre': 'Laura Sánchez',
      'notas': {'Quiz 1': '3.2', 'Taller 1': '4.2', 'Evaluación': '3.9'}
    },
    {
      'nombre': 'Diego Torres',
      'notas': {'Quiz 1': '4.8', 'Taller 1': '3.0', 'Evaluación': '4.1'}
    },
  ];

  final List<String> _actividades = ['Quiz 1', 'Taller 1', 'Evaluación'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Supervisión de Notas'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Filtros en cascada / fila
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  SizedBox(
                    width: 110,
                    child: DropdownButtonFormField<String>(
                      initialValue: _selectedGroup,
                      decoration: const InputDecoration(labelText: 'Grupo'),
                      items: _grupos.map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedGroup = val);
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 140,
                    child: DropdownButtonFormField<String>(
                      initialValue: _selectedMateria,
                      decoration: const InputDecoration(labelText: 'Materia'),
                      items: _materias.map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedMateria = val);
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 130,
                    child: DropdownButtonFormField<String>(
                      initialValue: _selectedPeriodo,
                      decoration: const InputDecoration(labelText: 'Período'),
                      items: _periodos.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedPeriodo = val);
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Tabla de Notas
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: [
                      const DataColumn(label: Text('Estudiante', style: TextStyle(fontWeight: FontWeight.bold))),
                      ..._actividades.map((a) => DataColumn(label: Text(a, style: const TextStyle(fontWeight: FontWeight.bold)))),
                    ],
                    rows: _estudiantesNotas.map((est) {
                      final name = est['nombre'] as String;
                      final grades = est['notes'] ?? est['notas'] as Map<String, String>;
                      return DataRow(
                        cells: [
                          DataCell(Text(name, style: const TextStyle(fontWeight: FontWeight.w600))),
                          ..._actividades.map((a) {
                            final val = grades[a] ?? '-';
                            final doubleVal = double.tryParse(val) ?? 1.0;
                            return DataCell(
                              Text(
                                val,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: doubleVal >= 3.0 ? AppColors.primaryGreen : AppColors.primaryRed,
                                ),
                              ),
                            );
                          }),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            CustomButton(
              text: 'Exportar Reporte',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Exportación disponible próximamente'),
                    backgroundColor: AppColors.primaryGold,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
