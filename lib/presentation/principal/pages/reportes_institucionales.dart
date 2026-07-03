import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class ReportesInstitucionalesPage extends StatelessWidget {
  const ReportesInstitucionalesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Reportes Institucionales'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Resumen académico por grupo
            _buildReportCard(
              title: 'Promedio Académico por Grupo',
              child: Column(
                children: [
                  _buildStatRow('Grupo 801', '4.1'),
                  const Divider(height: 16),
                  _buildStatRow('Grupo 901', '3.7'),
                  const Divider(height: 16),
                  _buildStatRow('Grupo 1001', '3.9'),
                  const Divider(height: 16),
                  _buildStatRow('Grupo 1101', '4.2'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Asistencia por grupo
            _buildReportCard(
              title: '% Asistencia por Grupo',
              child: Column(
                children: [
                  _buildStatRow('Grupo 801', '92%'),
                  const Divider(height: 16),
                  _buildStatRow('Grupo 901', '89%'),
                  const Divider(height: 16),
                  _buildStatRow('Grupo 1001', '91%'),
                  const Divider(height: 16),
                  _buildStatRow('Grupo 1101', '93%'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Comparativo de periodos
            _buildReportCard(
              title: 'Histórico de Períodos (Promedio General)',
              child: Column(
                children: [
                  _buildProgressRow('Período 1 (Aprobado)', 0.70, Colors.green), // 3.5 / 5.0
                  const Divider(height: 16),
                  _buildProgressRow('Período 2 (Aprobado)', 0.76, Colors.blue), // 3.8 / 5.0
                  const Divider(height: 16),
                  _buildProgressRow('Período 3', 0.0, Colors.orange),
                  const Divider(height: 16),
                  _buildProgressRow('Período 4', 0.0, Colors.red),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Estudiantes en riesgo total
            _buildReportCard(
              title: 'Estudiantes en Riesgo Total Académico',
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total matriculados en riesgo:', style: TextStyle(fontWeight: FontWeight.w600)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      '2 Estudiantes',
                      style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Nota
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.border, width: 0.5),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info, color: AppColors.textSecondary, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Para reportes detallados, consulta con Coordinación Académica.',
                      style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildReportCard({required String title, required Widget child}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textPrimary)),
      ],
    );
  }

  Widget _buildProgressRow(String label, double pct, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            Text('${(pct * 5.0).toStringAsFixed(1)} / 5.0', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: pct,
            minHeight: 6,
            color: color,
            backgroundColor: AppColors.lightGrey,
          ),
        ),
      ],
    );
  }
}
