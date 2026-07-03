import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class ControlAsistenciaPage extends StatefulWidget {
  const ControlAsistenciaPage({super.key});

  @override
  State<ControlAsistenciaPage> createState() => _ControlAsistenciaPageState();
}

class _ControlAsistenciaPageState extends State<ControlAsistenciaPage> {
  // Filtros
  final List<String> _grupos = ['801', '901', '1001'];
  final List<String> _materias = ['Matemáticas', 'Español', 'Ciencias'];

  String _selectedGroup = '801';
  String _selectedMateria = 'Matemáticas';

  // Datos simulados
  final List<Map<String, dynamic>> _estudiantesAsistencia = [
    {
      'nombre': 'Carlos Pérez',
      'porcentaje': 0.92,
      'detalles': {'Pres': 28, 'Aus': 2, 'Tar': 1, 'Exc': 1}
    },
    {
      'nombre': 'Laura Sánchez',
      'porcentaje': 0.95,
      'detalles': {'Pres': 30, 'Aus': 1, 'Tar': 1, 'Exc': 0}
    },
    {
      'nombre': 'Diego Torres',
      'porcentaje': 0.88,
      'detalles': {'Pres': 26, 'Aus': 4, 'Tar': 2, 'Exc': 0}
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Control de Asistencia'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _selectedGroup,
                    decoration: const InputDecoration(labelText: 'Grupo'),
                    items: _grupos.map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
                    onChanged: (val) {
                      if (val != null) setState(() => _selectedGroup = val);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _selectedMateria,
                    decoration: const InputDecoration(labelText: 'Materia'),
                    items: _materias.map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
                    onChanged: (val) {
                      if (val != null) setState(() => _selectedMateria = val);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _estudiantesAsistencia.length,
                itemBuilder: (context, index) {
                  final est = _estudiantesAsistencia[index];
                  final name = est['nombre'] as String;
                  final double pct = est['porcentaje'] as double;
                  final Map<String, int> details = est['detalles'] as Map<String, int>;

                  final int pres = details['Pres']!;
                  final int aus = details['Aus']!;
                  final int tar = details['Tar']!;
                  final int exc = details['Exc']!;
                  final int total = pres + aus + tar + exc;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              Text(
                                '${(pct * 100).toStringAsFixed(1)}%',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: pct >= 0.90 ? AppColors.primaryGreen : AppColors.primaryRed,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: LinearProgressIndicator(
                              value: pct,
                              minHeight: 8,
                              color: pct >= 0.90 ? AppColors.primaryGreen : AppColors.primaryRed,
                              backgroundColor: AppColors.lightGrey,
                            ),
                          ),
                          const SizedBox(height: 12),
                          // Stats Breakdown Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildMiniStat('Pres', pres, total, Colors.green),
                              _buildMiniStat('Aus', aus, total, Colors.red),
                              _buildMiniStat('Tar', tar, total, Colors.orange),
                              _buildMiniStat('Exc', exc, total, Colors.purple),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniStat(String label, int value, int total, Color color) {
    final pct = total > 0 ? (value / total) : 0.0;
    return Column(
      children: [
        Text('$value', style: TextStyle(fontWeight: FontWeight.bold, color: color)),
        Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
        const SizedBox(height: 4),
        SizedBox(
          width: 40,
          child: LinearProgressIndicator(
            value: pct,
            minHeight: 3,
            color: color,
            backgroundColor: AppColors.lightGrey,
          ),
        ),
      ],
    );
  }
}
