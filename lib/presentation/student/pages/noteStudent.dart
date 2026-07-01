import 'package:flutter/material.dart';

class NotesPageStudent extends StatefulWidget {
  const NotesPageStudent({super.key});

  @override
  State<NotesPageStudent> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPageStudent> {
  int selectedPeriod = 0;

  final List<String> periods = [
    'Periodo 1',
    'Periodo 2',
    'Periodo 3',
    'Periodo 4',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
      children: [
        // SELECTOR DE PERIODOS
        Container(
          width: double.infinity,
          color: Colors.red.shade200,
          padding: const EdgeInsets.symmetric(
            vertical: 12,
            horizontal: 16,
          ),
          child: SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: periods.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final isSelected = selectedPeriod == index;

                return ChoiceChip(
                  label: Text(periods[index]),
                  selected: isSelected,
                  onSelected: (_) {
                    setState(() {
                      selectedPeriod = index;
                    });
                  },
                );
              },
            ),
          ),
        ),

        // TITULO
        Container(
  width: double.infinity,
  color: Colors.green.shade200,
  padding: const EdgeInsets.all(16),
  child: Card(
    elevation: 4,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          const Icon(
            Icons.school,
            size: 40,
            color: Colors.green,
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Promedio General',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '4.3',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.arrow_forward_ios,
            size: 18,
          ),
        ],
      ),
    ),
  ),
),

const SizedBox(height: 20),

const Padding(
  padding: EdgeInsets.symmetric(horizontal: 16),
  child: Align(
    alignment: Alignment.centerLeft,
    child: Text(
      'Mis Materias',
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),

const SizedBox(height: 12),

Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16),
  child: Card(
    elevation: 3,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
    child: const ListTile(
      leading: Icon(
        Icons.menu_book,
        color: Colors.blue,
      ),
      title: Text(
        'Matemáticas',
        style: TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: Text(
        '4.5',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.green,
        ),
      ),
    ),
  ),
),

const SizedBox(height: 24),

Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16),
  child: SizedBox(
    width: double.infinity,
    child: ElevatedButton.icon(
      onPressed: () {
        // TODO: Implementar impresión del boletín
      },
      icon: const Icon(Icons.print),
      label: const Text('Imprimir Boletín'),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  ),
),

const SizedBox(height: 20),


      ],
      )
    );
  }
}