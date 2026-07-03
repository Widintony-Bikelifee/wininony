import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class HomeAcademicCoordinatorPage extends StatelessWidget {
  const HomeAcademicCoordinatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '¡Bienvenida, Coord. López!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 16),
            // Grid 2x2
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.3,
              children: [
                _buildIndicatorCard('Estudiantes Activos', '120', Icons.people, Colors.blue),
                _buildIndicatorCard('Docentes Registrados', '8', Icons.school, Colors.green),
                _buildIndicatorCard('Promedio General', '3.8', Icons.grade, Colors.amber),
                _buildIndicatorCard('% Asistencia General', '91%', Icons.check_circle, Colors.purple),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Accesos Rápidos',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.class_, color: AppColors.primaryRed),
                      title: const Text('Gestión de Cursos'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        // Se puede controlar externamente o con feedback
                      },
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.schedule, color: AppColors.primaryGreen),
                      title: const Text('Gestión de Horarios'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {},
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.analytics, color: AppColors.primaryGold),
                      title: const Text('Reportes Académicos'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {},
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

  Widget _buildIndicatorCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
