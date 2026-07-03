import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class HomeDisciplineCoordinatorPage extends StatelessWidget {
  const HomeDisciplineCoordinatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> permisosPendientes = const [
      {'nombre': 'Carlos Pérez', 'grupo': '801', 'motivo': 'Cita médica'},
      {'nombre': 'Ana Pérez', 'grupo': '601', 'motivo': 'Diligencia familiar'},
      {'nombre': 'Laura Sánchez', 'grupo': '801', 'motivo': 'Calambres estomacales'},
    ];

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '¡Bienvenida, Coord. Martínez!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 16),
            // Cards Indicadores
            Row(
              children: [
                Expanded(child: _buildIndicator('Pendientes', '3', Colors.orange)),
                const SizedBox(width: 12),
                Expanded(child: _buildIndicator('Citaciones', '2', Colors.blue)),
                const SizedBox(width: 12),
                Expanded(child: _buildIndicator('Compromisos', '5', Colors.green)),
              ],
            ),
            const SizedBox(height: 24),
            // Permisos recientes pendientes
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Permisos Recientes Pendientes',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: 12),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: permisosPendientes.length,
                      itemBuilder: (context, index) {
                        final p = permisosPendientes[index];
                        return Column(
                          children: [
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text('${p['nombre']} — Grupo ${p['grupo']}'),
                              subtitle: Text('Motivo: ${p['motivo']}'),
                              trailing: const Icon(Icons.pending, color: Colors.orange),
                            ),
                            if (index != permisosPendientes.length - 1) const Divider(height: 1),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Accesos Rápidos
            const Text(
              'Accesos Rápidos',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.fact_check),
                    label: const Text('Revisar Permisos'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryRed,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add_alert),
                    label: const Text('Nueva Citación'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIndicator(String title, String value, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
