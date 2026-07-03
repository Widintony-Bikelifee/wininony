import 'package:flutter/material.dart';

class AttendancePageStudent extends StatefulWidget {
  const AttendancePageStudent({super.key});

  @override
  State<AttendancePageStudent> createState() =>
      _AttendancePageState();
}

class _AttendancePageState
    extends State<AttendancePageStudent> {

  int selectedPeriod = 0;

  final List<String> periods = [
    'Periodo 1',
    'Periodo 2',
    'Periodo 3',
    'Periodo 4',
  ];

  final List<Map<String, String>> records = [
    {
      'subject': 'Matemáticas',
      'date': '12/06/2026',
      'status': 'Presente',
    },
    {
      'subject': 'Español',
      'date': '13/06/2026',
      'status': 'Ausente',
    },
    {
      'subject': 'Inglés',
      'date': '14/06/2026',
      'status': 'Tardanza',
    },
    {
      'subject': 'Ciencias',
      'date': '15/06/2026',
      'status': 'Presente',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [

          // =========================
          // SELECTOR DE PERIODOS
          // =========================

          Container(
            width: double.infinity,
            color: Colors.blue.shade100,
            padding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 16,
            ),
            child: SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: periods.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(width: 8),
                itemBuilder: (context, index) {

                  final isSelected =
                      selectedPeriod == index;

                  return ChoiceChip(
                    label: Text(periods[index]),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        selectedPeriod = index;
                      });
                    },
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 16),

          // =========================
          // TARJETAS DE ESTADISTICAS
          // =========================

          Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16),
  child: LayoutBuilder(
    builder: (context, constraints) {
      final cardWidth =
          (constraints.maxWidth - 12 * 2) / 3;

      return Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          SizedBox(
            width: cardWidth,
            child: _statCard(
              title: 'Total Clases',
              value: '120',
              color: Colors.blue,
            ),
          ),

          SizedBox(
            width: cardWidth,
            child: _statCard(
              title: 'Asistencias',
              value: '110',
              color: Colors.green,
            ),
          ),

          SizedBox(
            width: cardWidth,
            child: _statCard(
              title: 'Ausencias',
              value: '10',
              color: Colors.red,
            ),
          ),
        ],
      );
    },
  ),
),

          const SizedBox(height: 20),

          // =========================
          // PORCENTAJE DE ASISTENCIA
          // =========================

          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    const Text(
                      'Porcentaje de Asistencia',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      '91.7%',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),

                    const SizedBox(height: 12),

                    ClipRRect(
                      borderRadius:
                          BorderRadius.circular(12),
                      child:
                          const LinearProgressIndicator(
                        value: 0.917,
                        minHeight: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // =========================
          // TITULO REGISTROS
          // =========================

          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Registros por fecha',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // =========================
          // TARJETA DE REGISTROS
          // =========================

          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: List.generate(
                    records.length,
                    (index) {

                      final record =
                          records[index];

                      return Column(
                        children: [

                          Row(
                            children: [

                              const Icon(
                                Icons.calendar_month,
                                size: 20,
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,
                                  children: [

                                    Text(
                                      record['subject']!,
                                      style:
                                          const TextStyle(
                                        fontWeight:
                                            FontWeight.bold,
                                      ),
                                    ),

                                    Text(
                                      record['date']!,
                                      style:
                                          const TextStyle(
                                        color:
                                            Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Text(
                                record['status']!,
                                style: TextStyle(
                                  fontWeight:
                                      FontWeight.bold,
                                  color:
                                      record['status'] == 'Presente'
                                          ? Colors.green
                                          : record['status'] == 'Ausente'
                                              ? Colors.red
                                              : record['status'] == 'Excusado'
                                                  ? Colors.deepPurple
                                                  : Colors.orange,
                                ),
                              ),
                            ],
                          ),

                          if (index !=
                              records.length - 1)
                            const Padding(
                              padding:
                                  EdgeInsets.symmetric(
                                vertical: 12,
                              ),
                              child: Divider(
                                height: 1,
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _statCard({
    required String title,
    required String value,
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
            const EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 12,
        ),
        child: Column(
          children: [

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              value,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}