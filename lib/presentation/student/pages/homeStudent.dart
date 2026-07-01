import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class HomePageStudent extends StatelessWidget {
  const HomePageStudent({super.key});

  static const String studentName = 'John Doe';

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final bool isSmallPhone = screenWidth < 380;

    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        color: AppColors.primaryGreen,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(isSmallPhone),

            const SizedBox(height: 20),

            _buildAcademicSummary(),

            const SizedBox(height: 20),

            _buildStatisticsSection(isSmallPhone),

            const SizedBox(height: 24),

            const Text(
              'Últimas notas registradas',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            _buildRecentGradesCard(),

            const SizedBox(height: 24),

            _buildNewsCard(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool isSmallPhone) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '¡Bienvenido!',
          style: TextStyle(
            color: Colors.white,
            fontSize: isSmallPhone ? 16 : 18,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          studentName,
          style: TextStyle(
            color: Colors.white,
            fontSize: isSmallPhone ? 24 : 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildAcademicSummary() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Resumen Académico',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 16),

            Row(
              children: [
                Icon(
                  Icons.school,
                  color: Colors.green,
                ),
                SizedBox(width: 8),
                Text(
                  'Promedio General: 4.3',
                ),
              ],
            ),

            SizedBox(height: 12),

            Row(
              children: [
                Icon(
                  Icons.check_circle,
                  color: Colors.blue,
                ),
                SizedBox(width: 8),
                Text(
                  'Asistencia: 92%',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatisticsSection(
    bool isSmallPhone,
  ) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            title: 'Promedio',
            value: '4.3',
            icon: Icons.school,
            color: Colors.green,
            isSmallPhone: isSmallPhone,
          ),
        ),

        const SizedBox(width: 16),

        Expanded(
          child: _buildStatCard(
            title: 'Asistencia',
            value: '92%',
            icon: Icons.check_circle,
            color: Colors.blue,
            isSmallPhone: isSmallPhone,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    required bool isSmallPhone,
  }) {
    return SizedBox(
      height: 170,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 40,
                color: color,
              ),

              const SizedBox(height: 12),

              Text(
                value,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentGradesCard() {
    final grades = [
      {
        'subject': 'Matemáticas',
        'grade': '4.5',
      },
      {
        'subject': 'Español',
        'grade': '4.2',
      },
      {
        'subject': 'Ciencias',
        'grade': '4.8',
      },
      {
        'subject': 'Inglés',
        'grade': '4.0',
      },
    ];

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: grades.map((grade) {
            final gradeValue =
                double.parse(grade['grade']!);

            return Column(
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.menu_book,
                    color: Colors.blue,
                  ),
                  title: Text(
                    grade['subject']!,
                  ),
                  trailing: Text(
                    grade['grade']!,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                      color: gradeValue >= 3.0
                          ? Colors.green
                          : Colors.red,
                    ),
                  ),
                ),

                if (grade != grades.last)
                  const Divider(height: 1),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildNewsCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(
              Icons.notifications_none,
              size: 40,
              color: Colors.orange,
            ),

            SizedBox(height: 12),

            Text(
              'Novedades',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            Text(
              'No hay novedades registradas.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}