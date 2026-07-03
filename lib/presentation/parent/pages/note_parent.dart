import 'package:flutter/material.dart';

class NoteParentPage extends StatefulWidget {
  const NoteParentPage({super.key});

  @override
  State<NoteParentPage> createState() =>
      _NoteParentPageState();
}

class _NoteParentPageState
    extends State<NoteParentPage> {

  int selectedPeriod = 0;

  String selectedChild = 'María González';

  final List<String> periods = [
    'Periodo 1',
    'Periodo 2',
    'Periodo 3',
    'Periodo 4',
  ];

  final List<String> children = [
    'María González',
    'Juan González',
  ];

  final List<Map<String, dynamic>> subjects = [
    {
      'name': 'Matemáticas',
      'activities': [
        {
          'name': 'Taller 1',
          'grade': '4.5',
        },
        {
          'name': 'Quiz 1',
          'grade': '4.0',
        },
        {
          'name': 'Examen',
          'grade': '4.8',
        },
      ],
    },
    {
      'name': 'Español',
      'activities': [
        {
          'name': 'Lectura',
          'grade': '4.2',
        },
        {
          'name': 'Ensayo',
          'grade': '4.4',
        },
      ],
    },
    {
      'name': 'Inglés',
      'activities': [
        {
          'name': 'Speaking',
          'grade': '4.6',
        },
        {
          'name': 'Grammar',
          'grade': '4.1',
        },
      ],
    },
  ];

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
              'Notas de mis hijos',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              initialValue: selectedChild,
              decoration: InputDecoration(
                labelText:
                    'Seleccionar estudiante',
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    12,
                  ),
                ),
              ),
              items: children.map((child) {
                return DropdownMenuItem(
                  value: child,
                  child: Text(child),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedChild = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection:
                    Axis.horizontal,
                itemCount: periods.length,
                separatorBuilder:
                    (_, _) =>
                        const SizedBox(
                          width: 8,
                        ),
                itemBuilder:
                    (context, index) {

                  return ChoiceChip(
                    label: Text(
                      periods[index],
                    ),
                    selected:
                        selectedPeriod ==
                        index,
                    onSelected: (_) {
                      setState(() {
                        selectedPeriod =
                            index;
                      });
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 4,
              shape:
                  RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(
                  16,
                ),
              ),
              child: const Padding(
                padding:
                    EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Promedio General',
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),

                    SizedBox(height: 12),

                    Text(
                      '4.3',
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight:
                            FontWeight.bold,
                        color:
                            Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Materias',
              style: TextStyle(
                fontSize: 20,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            ...subjects.map(
              (subject) =>
                  SubjectCard(
                subject: subject,
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {

                  // TODO:
                  // Imprimir boletín

                },
                icon: const Icon(
                  Icons.print,
                ),
                label: const Text(
                  'Imprimir Boletín',
                ),
                style:
                    ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets
                          .symmetric(
                    vertical: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class SubjectCard extends StatefulWidget {

  final Map<String, dynamic> subject;

  const SubjectCard({
    super.key,
    required this.subject,
  });

  @override
  State<SubjectCard> createState() =>
      _SubjectCardState();
}

class _SubjectCardState
    extends State<SubjectCard> {

  bool expanded = false;

  @override
  Widget build(BuildContext context) {

    final activities =
        widget.subject['activities']
            as List;

    return Card(
      margin:
          const EdgeInsets.only(
        bottom: 12,
      ),
      elevation: 4,
      shape:
          RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(16),
      ),
      child: Column(
        children: [

          ListTile(
            title: Text(
              widget.subject['name'],
              style:
                  const TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),
            trailing: IconButton(
              icon: Icon(
                expanded
                    ? Icons
                        .keyboard_arrow_up
                    : Icons
                        .keyboard_arrow_down,
              ),
              onPressed: () {
                setState(() {
                  expanded =
                      !expanded;
                });
              },
            ),
          ),

          if (expanded)
            Padding(
              padding:
                  const EdgeInsets
                      .fromLTRB(
                16,
                0,
                16,
                16,
              ),
              child: Column(
                children:
                    activities.map(
                  (activity) {
                    return ListTile(
                      contentPadding:
                          EdgeInsets.zero,
                      title: Text(
                        activity['name'],
                      ),
                      trailing: Text(
                        activity['grade'],
                        style:
                            const TextStyle(
                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),
                    );
                  },
                ).toList(),
              ),
            ),
        ],
      ),
    );
  }
}