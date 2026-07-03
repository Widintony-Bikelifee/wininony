import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class ReportesConvivenciaPage extends StatelessWidget {
  const ReportesConvivenciaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Reportes de Convivencia'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Permisos del Período
            _buildReportCard(
              title: 'Resumen de Permisos de Ausencia',
              child: Column(
                children: [
                  _buildStatRow('Total Solicitados', '17'),
                  const Divider(height: 16),
                  _buildProgressRow('Aprobados (70%)', 0.70, Colors.green),
                  const Divider(height: 16),
                  _buildProgressRow('Rechazados (12%)', 0.12, Colors.red),
                  const Divider(height: 16),
                  _buildProgressRow('Pendientes (18%)', 0.18, Colors.orange),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Registro de Faltas
            _buildReportCard(
              title: 'Registros de Convivencia por Tipo',
              child: Column(
                children: [
                  _buildProgressRow('Reconocimientos (50%)', 0.50, Colors.green),
                  const Divider(height: 16),
                  _buildProgressRow('Faltas Leves (35%)', 0.35, Colors.orange),
                  const Divider(height: 16),
                  _buildProgressRow('Faltas Graves (15%)', 0.15, Colors.red),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Top estudiantes con registros
            _buildReportCard(
              title: 'Estudiantes con Mayor Frecuencia de Faltas',
              child: Column(
                children: [
                  _buildTopStudent('1. Carlos Pérez (801)', '3 registros', Colors.orange),
                  const Divider(height: 16),
                  _buildTopStudent('2. Diego Torres (901)', '2 registros', Colors.orange),
                  const Divider(height: 16),
                  _buildTopStudent('3. Miguel Herrera (801)', '1 registro', Colors.grey),
                  const Divider(height: 16),
                  _buildTopStudent('4. Laura Sánchez (801)', '0 registros', Colors.green),
                  const Divider(height: 16),
                  _buildTopStudent('5. Valentina Ríos (1001)', '0 registros', Colors.green),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Citaciones
            _buildReportCard(
              title: 'Relación de Citaciones',
              child: Column(
                children: [
                  _buildStatRow('Realizadas (Asistencia confirmada)', '8'),
                  const Divider(height: 16),
                  _buildStatRow('Inasistencias registradas', '2'),
                  const Divider(height: 16),
                  _buildStatRow('Pendientes por ejecutar', '2'),
                ],
              ),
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

  Widget _buildTopStudent(String name, String countText, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            countText,
            style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
          ),
        ),
      ],
    );
  }
}
