import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class NoteStudentPage extends StatefulWidget {
  const NoteStudentPage({super.key});

  @override
  State<NoteStudentPage> createState() => _NoteStudentPageState();
}

class _NoteStudentPageState extends State<NoteStudentPage> {
  int _selectedPeriodIndex = 1; // Periodo 2 por defecto (0-indexed)

  final List<String> _periods = ['P1', 'P2', 'P3', 'P4'];

  // Datos simulados por período y materia
  final Map<int, Map<String, List<Map<String, dynamic>>>> _gradesData = {
    0: {
      'Matemáticas': [
        {'activity': 'Quiz Inicial', 'grade': 3.5},
      ],
      'Español': [
        {'activity': 'Lectura', 'grade': 4.0},
      ],
    },
    1: {
      'Matemáticas': [
        {'activity': 'Quiz 1', 'grade': 4.5},
        {'activity': 'Taller 1', 'grade': 3.8},
        {'activity': 'Evaluación', 'grade': 4.0},
      ],
      'Español': [
        {'activity': 'Ensayo', 'grade': 3.5},
        {'activity': 'Exposición', 'grade': 4.2},
        {'activity': 'Quiz', 'grade': 5.0},
      ],
      'Ciencias Naturales': [
        {'activity': 'Laboratorio', 'grade': 4.8},
        {'activity': 'Examen', 'grade': 3.2},
      ],
      'Historia': [
        {'activity': 'Mapa conceptual', 'grade': 4.0},
        {'activity': 'Parcial', 'grade': 3.7},
      ],
      'Inglés': [
        {'activity': 'Listening', 'grade': 3.9},
        {'activity': 'Speaking', 'grade': 4.5},
      ],
      'Educación Física': [
        {'activity': 'Práctica', 'grade': 5.0},
      ],
    },
    2: {},
    3: {},
  };

  double _calculateSubjectAverage(List<Map<String, dynamic>> activities) {
    if (activities.isEmpty) return 0.0;
    double sum = 0.0;
    for (var act in activities) {
      sum += (act['grade'] as num).toDouble();
    }
    return double.parse((sum / activities.length).toStringAsFixed(1));
  }

  double _calculateGeneralAverage(Map<String, List<Map<String, dynamic>>> subjectsData) {
    if (subjectsData.isEmpty) return 0.0;
    double sum = 0.0;
    int count = 0;
    subjectsData.forEach((subject, activities) {
      if (activities.isNotEmpty) {
        sum += _calculateSubjectAverage(activities);
        count++;
      }
    });
    return count == 0 ? 0.0 : double.parse((sum / count).toStringAsFixed(1));
  }

  @override
  Widget build(BuildContext context) {
    final currentPeriodData = _gradesData[_selectedPeriodIndex] ?? {};
    final generalAverage = _calculateGeneralAverage(currentPeriodData);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Selector de periodos
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(_periods.length, (index) {
                  return ChoiceChip(
                    label: Text(_periods[index]),
                    selected: _selectedPeriodIndex == index,
                    onSelected: (selected) {
                      if (selected) {
                        setState(() {
                          _selectedPeriodIndex = index;
                        });
                      }
                    },
                  );
                }),
              ),
              const SizedBox(height: 20),
              // Promedio general
              Card(
                elevation: 3,
                color: AppColors.lightGrey,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Promedio General del Período:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        generalAverage > 0 ? '$generalAverage' : 'N/A',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: generalAverage >= 3.0 ? AppColors.primaryGreen : AppColors.primaryRed,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Lista de materias
              Expanded(
                child: currentPeriodData.isEmpty
                    ? const Center(
                        child: Text(
                          'No hay notas registradas para este período.',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      )
                    : ListView(
                        children: currentPeriodData.entries.map((entry) {
                          final subject = entry.key;
                          final activities = entry.value;
                          final subjectAvg = _calculateSubjectAverage(activities);

                          return Card(
                            elevation: 1,
                            margin: const EdgeInsets.only(bottom: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ExpansionTile(
                              title: Text(
                                subject,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              trailing: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: (subjectAvg >= 3.0 ? AppColors.primaryGreen : AppColors.primaryRed).withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  '$subjectAvg',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: subjectAvg >= 3.0 ? AppColors.primaryGreen : AppColors.primaryRed,
                                  ),
                                ),
                              ),
                              children: activities.map((act) {
                                final actGrade = (act['grade'] as num).toDouble();
                                return ListTile(
                                  title: Text(act['activity'] as String),
                                  trailing: Text(
                                    '$actGrade',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: actGrade >= 3.0 ? AppColors.primaryGreen : AppColors.primaryRed,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          );
                        }).toList(),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}