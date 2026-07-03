import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class HomePrincipalPage extends StatelessWidget {
  const HomePrincipalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> comunicadosSimulados = const [
      {'titulo': 'Reunión de Padres de Familia', 'fecha': '12-Jun-2025', 'dirigido': 'Padres'},
      {'titulo': 'Inicio de Vacaciones de Mitad de Año', 'fecha': '18-Jun-2025', 'dirigido': 'Todos'},
    ];

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '¡Bienvenido, Rector Gómez!',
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
                _buildIndicatorCard('Promedio Institucional', '3.8', Icons.grade, Colors.amber),
                _buildIndicatorCard('% Asistencia General', '91%', Icons.check_circle, Colors.purple),
              ],
            ),
            const SizedBox(height: 24),
            // Últimos comunicados
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Últimos Comunicados',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text('Ver todos'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: comunicadosSimulados.length,
                      itemBuilder: (context, index) {
                        final c = comunicadosSimulados[index];
                        return Column(
                          children: [
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(c['titulo']!),
                              subtitle: Text('Fecha: ${c['fecha']} | Dirigido: ${c['dirigido']}'),
                              trailing: const Icon(Icons.chevron_right),
                            ),
                            if (index != comunicadosSimulados.length - 1) const Divider(height: 1),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add_comment),
              label: const Text('Publicar Comunicado'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryRed,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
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
