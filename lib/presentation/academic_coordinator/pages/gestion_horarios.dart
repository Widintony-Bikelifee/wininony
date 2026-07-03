import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class GestionHorariosPage extends StatefulWidget {
  const GestionHorariosPage({super.key});

  @override
  State<GestionHorariosPage> createState() => _GestionHorariosPageState();
}

class _GestionHorariosPageState extends State<GestionHorariosPage> {
  // Datos de los grupos
  final List<String> _grupos = ['801', '901', '1001', '1101'];
  String _selectedGroup = '801';

  final List<String> _dias = ['lunes', 'martes', 'miercoles', 'jueves', 'viernes'];
  final List<String> _horas = [
    '07:00-08:00',
    '08:00-09:00',
    '09:00-09:30', // Descanso
    '09:30-10:30',
    '10:30-11:30',
    '11:30-12:30',
  ];

  // Horario simulado: Grupo -> Dia -> Hora -> {materia, salon}
  final Map<String, Map<String, Map<String, Map<String, String>>>> _horarios = {
    '801': {
      'lunes': {
        '07:00-08:00': {'materia': 'Matemáticas', 'salon': 'Aula 201'},
        '08:00-09:00': {'materia': 'Español', 'salon': 'Aula 105'},
        '09:00-09:30': {'materia': 'Descanso', 'salon': ''},
        '09:30-10:30': {'materia': 'Ciencias', 'salon': 'Lab. 1'},
        '10:30-11:30': {'materia': 'Historia', 'salon': 'Aula 201'},
        '11:30-12:30': {'materia': 'Inglés', 'salon': 'Aula 108'},
      },
      'martes': {
        '07:00-08:00': {'materia': 'Ciencias', 'salon': 'Lab. 1'},
        '08:00-09:00': {'materia': 'Matemáticas', 'salon': 'Aula 201'},
        '09:00-09:30': {'materia': 'Descanso', 'salon': ''},
      }
    }
  };

  final List<String> _materiasSimuladas = [
    'Matemáticas',
    'Español',
    'Ciencias',
    'Historia',
    'Inglés',
    'Ed. Física'
  ];

  void _asignarMateria(String dia, String hora) {
    if (hora == '09:00-09:30') return; // El descanso no se modifica
    
    String selectedMateria = _materiasSimuladas[0];
    final salonCtrl = TextEditingController(text: 'Aula 201');

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text('Asignar Clase: $dia a las $hora'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: selectedMateria,
                    decoration: const InputDecoration(labelText: 'Materia'),
                    items: _materiasSimuladas
                        .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setDialogState(() {
                          selectedMateria = val;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: salonCtrl,
                    decoration: const InputDecoration(labelText: 'Salón / Aula'),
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
                    final salon = salonCtrl.text.trim();
                    if (salon.isNotEmpty) {
                      setState(() {
                        if (!_horarios.containsKey(_selectedGroup)) {
                          _horarios[_selectedGroup] = {};
                        }
                        if (!_horarios[_selectedGroup]!.containsKey(dia)) {
                          _horarios[_selectedGroup]![dia] = {};
                        }
                        _horarios[_selectedGroup]![dia]![hora] = {
                          'materia': selectedMateria,
                          'salon': salon,
                        };
                      });
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Clase asignada correctamente'),
                          backgroundColor: AppColors.primaryGreen,
                        ),
                      );
                    }
                  },
                  child: const Text('Asignar'),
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
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Gestión de Horarios'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              initialValue: _selectedGroup,
              decoration: InputDecoration(
                labelText: 'Seleccionar Grupo',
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
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Table(
                    defaultColumnWidth: const FixedColumnWidth(120),
                    border: TableBorder.all(color: AppColors.border, width: 0.5),
                    children: [
                      // Headers
                      TableRow(
                        decoration: const BoxDecoration(color: AppColors.lightGrey),
                        children: [
                          const TableCell(
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text('Hora', style: TextStyle(fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                            ),
                          ),
                          ..._dias.map(
                            (d) => TableCell(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(d.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                              ),
                            ),
                          ),
                        ],
                      ),
                      // Rows
                      ..._horas.map((h) {
                        final isDescanso = h == '09:00-09:30';
                        return TableRow(
                          children: [
                            TableCell(
                              child: Container(
                                padding: const EdgeInsets.all(8.0),
                                color: AppColors.lightGrey,
                                alignment: Alignment.center,
                                child: Text(h, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                              ),
                            ),
                            ..._dias.map((d) {
                              final groupData = _horarios[_selectedGroup] ?? {};
                              final dayData = groupData[d] ?? {};
                              final classData = dayData[h];

                              if (isDescanso) {
                                return TableCell(
                                  child: Container(
                                    padding: const EdgeInsets.all(8.0),
                                    color: Colors.grey.shade200,
                                    alignment: Alignment.center,
                                    child: const Text('DESCANSO', style: TextStyle(fontSize: 10, color: AppColors.textSecondary, fontWeight: FontWeight.bold)),
                                  ),
                                );
                              }

                              if (classData != null) {
                                final mat = classData['materia']!;
                                final room = classData['salon']!;
                                return TableCell(
                                  child: InkWell(
                                    onTap: () => _asignarMateria(d, h),
                                    child: Container(
                                      color: AppColors.primaryGreen.withValues(alpha: 0.1),
                                      padding: const EdgeInsets.all(6.0),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(mat, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryGreen), textAlign: TextAlign.center),
                                          Text(room, style: const TextStyle(fontSize: 10, color: AppColors.textSecondary), textAlign: TextAlign.center),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }

                              return TableCell(
                                child: InkWell(
                                  onTap: () => _asignarMateria(d, h),
                                  child: Container(
                                    height: 48,
                                    alignment: Alignment.center,
                                    child: const Icon(Icons.add, size: 20, color: AppColors.textSecondary),
                                  ),
                                ),
                              );
                            }),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
