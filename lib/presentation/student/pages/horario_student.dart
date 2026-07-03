import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class HorarioStudentPage extends StatefulWidget {
  const HorarioStudentPage({super.key});

  @override
  State<HorarioStudentPage> createState() => _HorarioStudentPageState();
}

class _HorarioStudentPageState extends State<HorarioStudentPage> {
  // Datos simulados del horario
  final Map<String, List<Map<String, String>>> _horarioData = {
    'Lunes': [
      {'materia': 'Matemáticas', 'hora': '07:00 - 08:00', 'docente': 'Prof. Ruiz', 'salon': 'Aula 201'},
      {'materia': 'Español', 'hora': '08:00 - 09:00', 'docente': 'Prof. Soto', 'salon': 'Aula 105'},
      {'materia': 'Descanso', 'hora': '09:00 - 09:30', 'docente': '', 'salon': ''},
      {'materia': 'Ciencias Naturales', 'hora': '09:30 - 10:30', 'docente': 'Prof. Vera', 'salon': 'Lab. 1'},
      {'materia': 'Historia', 'hora': '10:30 - 11:30', 'docente': 'Prof. Díaz', 'salon': 'Aula 201'},
      {'materia': 'Inglés', 'hora': '11:30 - 12:30', 'docente': 'Prof. Kim', 'salon': 'Aula 108'},
    ],
    'Martes': [
      {'materia': 'Ciencias Naturales', 'hora': '07:00 - 08:00', 'docente': 'Prof. Vera', 'salon': 'Lab. 1'},
      {'materia': 'Matemáticas', 'hora': '08:00 - 09:00', 'docente': 'Prof. Ruiz', 'salon': 'Aula 201'},
      {'materia': 'Descanso', 'hora': '09:00 - 09:30', 'docente': '', 'salon': ''},
      {'materia': 'Inglés', 'hora': '09:30 - 10:30', 'docente': 'Prof. Kim', 'salon': 'Aula 108'},
      {'materia': 'Educación Física', 'hora': '10:30 - 11:30', 'docente': 'Prof. Ana Martínez', 'salon': 'Patio'},
      {'materia': 'Español', 'hora': '11:30 - 12:30', 'docente': 'Prof. Soto', 'salon': 'Aula 105'},
    ],
    'Miercoles': [
      {'materia': 'Español', 'hora': '07:00 - 08:00', 'docente': 'Prof. Soto', 'salon': 'Aula 105'},
      {'materia': 'Historia', 'hora': '08:00 - 09:00', 'docente': 'Prof. Díaz', 'salon': 'Aula 201'},
      {'materia': 'Descanso', 'hora': '09:00 - 09:30', 'docente': '', 'salon': ''},
      {'materia': 'Matemáticas', 'hora': '09:30 - 10:30', 'docente': 'Prof. Ruiz', 'salon': 'Aula 201'},
      {'materia': 'Ciencias Naturales', 'hora': '10:30 - 11:30', 'docente': 'Prof. Vera', 'salon': 'Lab. 1'},
      {'materia': 'Inglés', 'hora': '11:30 - 12:30', 'docente': 'Prof. Kim', 'salon': 'Aula 108'},
    ],
    'Jueves': [
      {'materia': 'Historia', 'hora': '07:00 - 08:00', 'docente': 'Prof. Díaz', 'salon': 'Aula 201'},
      {'materia': 'Inglés', 'hora': '08:00 - 09:00', 'docente': 'Prof. Kim', 'salon': 'Aula 108'},
      {'materia': 'Descanso', 'hora': '09:00 - 09:30', 'docente': '', 'salon': ''},
      {'materia': 'Español', 'hora': '09:30 - 10:30', 'docente': 'Prof. Soto', 'salon': 'Aula 105'},
      {'materia': 'Matemáticas', 'hora': '10:30 - 11:30', 'docente': 'Prof. Ruiz', 'salon': 'Aula 201'},
      {'materia': 'Educación Física', 'hora': '11:30 - 12:30', 'docente': 'Prof. Ana Martínez', 'salon': 'Patio'},
    ],
    'Viernes': [
      {'materia': 'Educación Física', 'hora': '07:00 - 08:00', 'docente': 'Prof. Ana Martínez', 'salon': 'Patio'},
      {'materia': 'Ciencias Naturales', 'hora': '08:00 - 09:00', 'docente': 'Prof. Vera', 'salon': 'Lab. 1'},
      {'materia': 'Descanso', 'hora': '09:00 - 09:30', 'docente': '', 'salon': ''},
      {'materia': 'Historia', 'hora': '09:30 - 10:30', 'docente': 'Prof. Díaz', 'salon': 'Aula 201'},
      {'materia': 'Español', 'hora': '10:30 - 11:30', 'docente': 'Prof. Soto', 'salon': 'Aula 105'},
      {'materia': 'Matemáticas', 'hora': '11:30 - 12:30', 'docente': 'Prof. Ruiz', 'salon': 'Aula 201'},
    ],
  };

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            const TabBar(
              labelColor: AppColors.primaryRed,
              unselectedLabelColor: AppColors.textSecondary,
              indicatorColor: AppColors.primaryRed,
              tabs: [
                Tab(text: 'Lun'),
                Tab(text: 'Mar'),
                Tab(text: 'Mié'),
                Tab(text: 'Jue'),
                Tab(text: 'Vie'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildDaySchedule('Lunes'),
                  _buildDaySchedule('Martes'),
                  _buildDaySchedule('Miercoles'),
                  _buildDaySchedule('Jueves'),
                  _buildDaySchedule('Viernes'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDaySchedule(String dayName) {
    final classes = _horarioData[dayName] ?? [];
    if (classes.isEmpty) {
      return const Center(
        child: Text(
          'Sin clases',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 16,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: classes.length,
      itemBuilder: (context, index) {
        final item = classes[index];
        final isDescanso = item['materia'] == 'Descanso';

        if (isDescanso) {
          return Card(
            color: AppColors.lightGrey,
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: AppColors.border, width: 0.5),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              child: Row(
                children: [
                  const Icon(Icons.coffee, color: AppColors.textSecondary),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Descanso',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        item['hora']!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }

        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          color: AppColors.white,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primaryGreen.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.class_,
                    color: AppColors.primaryGreen,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['materia']!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.person, size: 14, color: AppColors.textSecondary),
                          const SizedBox(width: 4),
                          Text(
                            item['docente']!,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Icon(Icons.room, size: 14, color: AppColors.textSecondary),
                          const SizedBox(width: 4),
                          Text(
                            item['salon']!,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Icon(Icons.schedule, size: 16, color: AppColors.textSecondary),
                    const SizedBox(height: 4),
                    Text(
                      item['hora']!,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
