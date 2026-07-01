import 'package:flutter/material.dart';

class AttendanceParentPage extends StatefulWidget {
  const AttendanceParentPage({super.key});

  @override
  State<AttendanceParentPage> createState() =>
      _AttendanceParentPageState();
}

class _AttendanceParentPageState
    extends State<AttendanceParentPage> {

  int selectedPeriod = 0;

  String selectedChild = 'María González';

  final List<String> periods = [
    'Periodo 1',
    'Periodo 2',
    'Periodo 3',
    'Periodo 4',
  ];

  final List<String> children = [
    'María González',
    'Juan González',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            const Text(
              'Asistencia de mis hijos',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // SELECCIONAR HIJO
            DropdownButtonFormField<String>(
              value: selectedChild,
              decoration: InputDecoration(
                labelText:
                    'Seleccionar estudiante',
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(12),
                ),
              ),
              items: children.map((child) {
                return DropdownMenuItem(
                  value: child,
                  child: Text(child),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedChild = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            // PERIODOS
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection:
                    Axis.horizontal,
                itemCount: periods.length,
                separatorBuilder:
                    (_, __) =>
                        const SizedBox(width: 8),
                itemBuilder:
                    (context, index) {

                  return ChoiceChip(
                    label: Text(
                      periods[index],
                    ),
                    selected:
                        selectedPeriod ==
                        index,
                    onSelected: (_) {
                      setState(() {
                        selectedPeriod =
                            index;
                      });
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 26),

            // TARJETAS DINÁMICAS
            GridView.builder(
              shrinkWrap: true,
              physics:
                  const NeverScrollableScrollPhysics(),
              itemCount: 3,
              gridDelegate:
                  const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 220,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.2,
              ),
              itemBuilder: (context, index) {

                final cards = [
                  {
                    'title': 'Total Clases',
                    'value': '80',
                    'icon': Icons.class_,
                    'color': Colors.blue,
                  },
                  {
                    'title': 'Asistencias',
                    'value': '74',
                    'icon': Icons.check_circle,
                    'color': Colors.green,
                  },
                  {
                    'title': 'Ausencias',
                    'value': '6',
                    'icon': Icons.cancel,
                    'color': Colors.red,
                  },
                ];

                return _statCard(
                  title:
                      cards[index]['title']
                          as String,
                  value:
                      cards[index]['value']
                          as String,
                  icon:
                      cards[index]['icon']
                          as IconData,
                  color:
                      cards[index]['color']
                          as Color,
                );
              },
            ),

            const SizedBox(height: 24),

            // PORCENTAJE
            Card(
              elevation: 4,
              shape:
                  RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(
                  16,
                ),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                  children: [

                    const Text(
                      'Porcentaje de Asistencia',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 16),

                    ClipRRect(
                      borderRadius:
                          BorderRadius.circular(
                        10,
                      ),
                      child:
                          const LinearProgressIndicator(
                        value: 0.92,
                        minHeight: 14,
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Center(
                      child: Text(
                        '92%',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // SOLICITUD DE PERMISO
            Card(
              elevation: 4,
              shape:
                  RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(
                  16,
                ),
              ),
              child: ExpansionTile(
                leading: const Icon(
                  Icons.assignment,
                ),
                title: const Text(
                  'Solicitar Permiso',
                ),
                childrenPadding:
                    const EdgeInsets.all(16),
                children: [

                  TextField(
                    decoration:
                        const InputDecoration(
                      labelText: 'Motivo',
                      border:
                          OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextField(
                    maxLines: 3,
                    decoration:
                        const InputDecoration(
                      labelText:
                          'Observaciones',
                      border:
                          OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {

                        // TODO:
                        // Enviar solicitud

                      },
                      child: const Text(
                        'Enviar Solicitud',
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _statCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(16),
      ),
      child: Padding(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [

            Icon(
              icon,
              color: color,
              size: 30,
            ),

            const SizedBox(height: 12),

            Text(
              value,
              style: TextStyle(
                fontSize: 28,
                fontWeight:
                    FontWeight.bold,
                color: color,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight:
                    FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}