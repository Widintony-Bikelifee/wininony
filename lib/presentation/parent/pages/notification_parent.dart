import 'package:flutter/material.dart';

class NotificationParentPage extends StatelessWidget {
  const NotificationParentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            const Text(
              'Comunicados',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            // REUNIONES
            const Text(
              'Reuniones',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            _meetingCard(
              title: 'Reunión General de Padres',
              organizer: 'Coordinación Académica',
              date: '15/07/2026',
              description:
                  'Se tratarán temas relacionados con el rendimiento académico, actividades institucionales y cronograma del próximo periodo.',
            ),

            _meetingCard(
              title: 'Escuela de Padres',
              organizer: 'Departamento de Orientación',
              date: '22/07/2026',
              description:
                  'Actividad enfocada en estrategias para el acompañamiento académico y emocional de los estudiantes.',
            ),

            const SizedBox(height: 24),

            // CONVIVENCIAS
            const Text(
              'Convivencias',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            _behaviorCard(
              title: 'Reporte de Convivencia',
              reason:
                  'Uso inadecuado del uniforme',
              date: '10/07/2026',
              description:
                  'El estudiante asistió a la institución sin cumplir completamente con las normas de presentación personal.',
            ),

            const SizedBox(height: 24),

            // SANCIONES
            const Text(
              'Sanciones y Compromisos Activos',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            _sanctionCard(
              title:
                  'Compromiso Académico',
              status: 'Activo',
              date: '01/07/2026',
              description:
                  'El estudiante debe mejorar el cumplimiento de actividades y tareas asignadas durante el periodo académico.',
            ),

            const SizedBox(height: 24),

            // SEGUIMIENTOS
            const Text(
              'Historial de Seguimientos',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            _followUpCard(
              title:
                  'Seguimiento Académico',
              teacher:
                  'Director de Grupo',
              date: '05/07/2026',
              description:
                  'Se realizó revisión del desempeño académico y se establecieron compromisos de mejora.',
            ),

            _followUpCard(
              title:
                  'Seguimiento Convivencial',
              teacher:
                  'Coordinador de Convivencia',
              date: '20/06/2026',
              description:
                  'Se evaluó el comportamiento general del estudiante y se registró evolución positiva.',
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  static Widget _meetingCard({
    required String title,
    required String organizer,
    required String date,
    required String description,
  }) {
    return Card(
      margin:
          const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        leading: const Icon(
          Icons.groups,
        ),
        title: Text(title),
        subtitle: Text(
          '$organizer\n$date',
        ),
        children: [
          Padding(
            padding:
                const EdgeInsets.all(16),
            child: Text(description),
          ),
        ],
      ),
    );
  }

  static Widget _behaviorCard({
    required String title,
    required String reason,
    required String date,
    required String description,
  }) {
    return Card(
      margin:
          const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        leading: const Icon(
          Icons.warning_amber,
        ),
        title: Text(title),
        subtitle: Text(
          '$reason\n$date',
        ),
        children: [
          Padding(
            padding:
                const EdgeInsets.all(16),
            child: Text(description),
          ),
        ],
      ),
    );
  }

  static Widget _sanctionCard({
    required String title,
    required String status,
    required String date,
    required String description,
  }) {
    return Card(
      margin:
          const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        leading: const Icon(
          Icons.gavel,
        ),
        title: Text(title),
        subtitle: Text(
          'Estado: $status\n$date',
        ),
        children: [
          Padding(
            padding:
                const EdgeInsets.all(16),
            child: Text(description),
          ),
        ],
      ),
    );
  }

  static Widget _followUpCard({
    required String title,
    required String teacher,
    required String date,
    required String description,
  }) {
    return Card(
      margin:
          const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        leading: const Icon(
          Icons.assignment_ind,
        ),
        title: Text(title),
        subtitle: Text(
          '$teacher\n$date',
        ),
        children: [
          Padding(
            padding:
                const EdgeInsets.all(16),
            child: Text(description),
          ),
        ],
      ),
    );
  }
}