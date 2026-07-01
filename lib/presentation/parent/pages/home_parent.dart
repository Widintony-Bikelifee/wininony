import 'package:flutter/material.dart';

class HomePageParent extends StatelessWidget {
  const HomePageParent({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> children = [
      {
        'name': 'María González',
        'grade': '8°',
        'course': '801',
      },
      {
        'name': 'Juan González',
        'grade': '5°',
        'course': '502',
      },
    ];

    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        color: Colors.blue.shade50,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Mis Hijos',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            ...children.map(
              (child) => _childCard(
                child['name']!,
                child['grade']!,
                child['course']!,
              ),
            ),

            const SizedBox(height: 20),

            _buildPeriodSummaryCard(),

            const SizedBox(height: 20),

            _buildObservationsCard(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _childCard(
    String name,
    String grade,
    String course,
  ) {
    final initials = name
        .split(' ')
        .take(2)
        .map((e) => e[0])
        .join();

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.blue,
              child: Text(
                initials,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    'Grado $grade',
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                  Text(
                    'Curso $course',
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            IconButton(
              onPressed: () {
                // TODO: Navegar al detalle del estudiante
              },
              icon: const Icon(
                Icons.arrow_forward_ios,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPeriodSummaryCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const Text(
              'Resumen Periodo 2',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Promedio General',
                ),
                Text(
                  '4.3',
                  style: TextStyle(
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ],
            ),

            const Divider(),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Comportamiento',
                ),
                Text(
                  'A',
                  style: TextStyle(
                    fontWeight:
                        FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),

            const Divider(),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Asistencia',
                ),
                Text(
                  '92%',
                  style: TextStyle(
                    fontWeight:
                        FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildObservationsCard() {
    return SizedBox(
      width: double.infinity,
      height: 300,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                'Observaciones',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

            SizedBox(height: 16),

            Text(
              'Sin observaciones registradas.',
            ),
          ],
        ),
      ),
      )
    );
  }
}