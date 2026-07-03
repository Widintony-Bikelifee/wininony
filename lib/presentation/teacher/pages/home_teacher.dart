import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class HomeTeacherPage extends StatelessWidget {
  const HomeTeacherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '¡Bienvenido!',
                        style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Prof. Rodríguez',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Director de Grupo: 801',
                    style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Card Clases de hoy
            _buildSectionCard(
              title: 'Clases de hoy',
              icon: Icons.calendar_today,
              iconColor: AppColors.primaryGreen,
              child: Column(
                children: [
                  _buildClassItem('Matemáticas (801)', '07:00 - 08:00', 'Aula 201'),
                  const Divider(height: 16),
                  _buildClassItem('Matemáticas (901)', '08:00 - 09:00', 'Aula 105'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Card Últimos registros
            _buildSectionCard(
              title: 'Últimos registros de asistencia',
              icon: Icons.check_circle_outline,
              iconColor: AppColors.primaryGold,
              child: Column(
                children: [
                  _buildSimpleListItem('Asistencia 801 — Ayer', 'Completado', Colors.green),
                  const Divider(height: 16),
                  _buildSimpleListItem('Asistencia 901 — Ayer', 'Completado', Colors.green),
                  const Divider(height: 16),
                  _buildSimpleListItem('Asistencia 801 — 29-Jun', 'Completado', Colors.green),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Card Actividades pendientes
            _buildSectionCard(
              title: 'Actividades pendientes por calificar',
              icon: Icons.pending_actions,
              iconColor: AppColors.primaryRed,
              child: Column(
                children: [
                  _buildSimpleListItem('Quiz 1 — Matemáticas 801', 'Pendiente (5 alumnos)', Colors.orange),
                  const Divider(height: 16),
                  _buildSimpleListItem('Taller 1 — Matemáticas 901', 'Pendiente (3 alumnos)', Colors.orange),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Color iconColor,
    required Widget child,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: iconColor),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                ),
              ],
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildClassItem(String name, String time, String room) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(room, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          ],
        ),
        Text(time, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.primaryGreen)),
      ],
    );
  }

  Widget _buildSimpleListItem(String title, String subtitle, Color badgeColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: badgeColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            subtitle,
            style: TextStyle(color: badgeColor, fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
