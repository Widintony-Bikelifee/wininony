import 'package:flutter/material.dart';

class MessagesPageStudent extends StatelessWidget {
  const MessagesPageStudent({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> announcements = [
      {
        'title': 'Reunión de Padres',
        'category': 'TODOS',
        'author': 'Coordinación Académica',
        'date': '15/07/2026',
        'description':
            'Se informa a todos los acudientes que el próximo viernes se realizará una reunión general para revisar el avance académico de los estudiantes.',
      },
      {
        'title': 'Entrega de Boletines',
        'category': 'ALUMNOS',
        'author': 'Rectoría',
        'date': '20/07/2026',
        'description':
            'Los boletines estarán disponibles en la plataforma institucional a partir de las 8:00 AM.',
      },
      {
        'title': 'Escuela de Padres',
        'category': 'PADRES',
        'author': 'Psicoorientación',
        'date': '25/07/2026',
        'description':
            'Se invita a todos los padres de familia a participar en la jornada de formación y acompañamiento familiar.',
      },
    ];

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Comunicados',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            ...announcements.map(
              (announcement) => AnnouncementCard(
                announcement: announcement,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AnnouncementCard extends StatefulWidget {
  final Map<String, String> announcement;

  const AnnouncementCard({
    super.key,
    required this.announcement,
  });

  @override
  State<AnnouncementCard> createState() =>
      _AnnouncementCardState();
}

class _AnnouncementCardState
    extends State<AnnouncementCard> {
  bool expanded = false;

  Color getCategoryColor(String category) {
    switch (category) {
      case 'TODOS':
        return Colors.blue;

      case 'ALUMNOS':
        return Colors.green;

      case 'PADRES':
        return Colors.orange;

      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final category =
        widget.announcement['category'] ?? '';

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.announcement['title']!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),

                Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: getCategoryColor(
                      category,
                    ).withOpacity(0.15),
                    borderRadius:
                        BorderRadius.circular(20),
                  ),
                  child: Text(
                    category,
                    style: TextStyle(
                      color:
                          getCategoryColor(category),
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                const Icon(
                  Icons.person,
                  size: 18,
                  color: Colors.grey,
                ),

                const SizedBox(width: 6),

                Text(
                  widget.announcement['author']!,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),

            Row(
              children: [
                const Icon(
                  Icons.calendar_month,
                  size: 18,
                  color: Colors.grey,
                ),

                const SizedBox(width: 6),

                Text(
                  widget.announcement['date']!,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),

            if (expanded) ...[
              const Divider(height: 24),

              Text(
                widget.announcement['description']!,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.4,
                ),
              ),
            ],

            const SizedBox(height: 8),

            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {
                  setState(() {
                    expanded = !expanded;
                  });
                },
                icon: Icon(
                  expanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                ),
                label: Text(
                  expanded
                      ? 'Ver menos'
                      : 'Ver más',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}