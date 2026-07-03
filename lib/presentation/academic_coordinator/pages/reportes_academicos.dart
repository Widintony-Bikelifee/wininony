import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';

class ReportesAcademicosPage extends StatelessWidget {
  const ReportesAcademicosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Reportes Académicos'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Promedio por grupo
            _buildReportCard(
              title: 'Promedio General por Grupo',
              child: Column(
                children: [
                  _buildGroupAvgItem('Grupo 801', '4.1', Colors.green),
                  const Divider(height: 16),
                  _buildGroupAvgItem('Grupo 901', '3.7', Colors.green),
                  const Divider(height: 16),
                  _buildGroupAvgItem('Grupo 1001', '3.9', Colors.green),
                  const Divider(height: 16),
                  _buildGroupAvgItem('Grupo 1101', '4.2', Colors.green),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Alumnos en riesgo académico
            _buildReportCard(
              title: 'Estudiantes en Riesgo (Promedio < 3.0)',
              child: Column(
                children: [
                  _buildRiskStudentItem('Diego Torres (901)', '2.8'),
                  const Divider(height: 16),
                  _buildRiskStudentItem('Miguel Herrera (801)', '2.9'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Distribución de notas por rango
            _buildReportCard(
              title: 'Distribución de Notas (Período Actual)',
              child: Column(
                children: [
                  _buildDistributionItem('Rango 4.0 - 5.0 (Excelente / Sobresaliente)', 0.45, Colors.green),
                  const Divider(height: 16),
                  _buildDistributionItem('Rango 3.0 - 3.9 (Aceptable)', 0.35, Colors.blue),
                  const Divider(height: 16),
                  _buildDistributionItem('Rango 2.0 - 2.9 (Insuficiente)', 0.15, Colors.orange),
                  const Divider(height: 16),
                  _buildDistributionItem('Rango 1.0 - 1.9 (Deficiente)', 0.05, Colors.red),
                ],
              ),
            ),
            const SizedBox(height: 24),
            CustomButton(
              text: 'Exportar Todo a PDF',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Disponible próximamente'),
                    backgroundColor: AppColors.primaryGold,
                  ),
                );
              },
            ),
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

  Widget _buildGroupAvgItem(String group, String avg, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(group, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(avg, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
      ],
    );
  }

  Widget _buildRiskStudentItem(String name, String avg) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.red.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            avg,
            style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildDistributionItem(String rangeText, double pct, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(rangeText, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            Text('${(pct * 100).toStringAsFixed(0)}%', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color)),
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
