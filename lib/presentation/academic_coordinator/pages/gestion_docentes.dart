import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class GestionDocentesPage extends StatefulWidget {
  const GestionDocentesPage({super.key});

  @override
  State<GestionDocentesPage> createState() => _GestionDocentesPageState();
}

class _GestionDocentesPageState extends State<GestionDocentesPage> {
  final List<Map<String, dynamic>> _docentes = [
    {
      'nombre': 'Prof. Rodríguez',
      'materias': ['Matemáticas 801', 'Matemáticas 901'],
      'esDirector': true,
      'grupoDirigido': '801'
    },
    {
      'nombre': 'Prof. Ruiz',
      'materias': ['Matemáticas 701'],
      'esDirector': false,
      'grupoDirigido': ''
    },
    {
      'nombre': 'Prof. Soto',
      'materias': ['Español 801', 'Español 901'],
      'esDirector': false,
      'grupoDirigido': ''
    },
    {
      'nombre': 'Prof. Vera',
      'materias': ['Ciencias Naturales 801'],
      'esDirector': false,
      'grupoDirigido': ''
    },
  ];

  String _searchQuery = '';

  void _mostrarDetalleDocente(Map<String, dynamic> doc) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(doc['nombre']),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Materias dictadas:', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              ...((doc['materias'] as List<String>).map((m) => Text('• $m'))),
              const SizedBox(height: 12),
              Text(
                doc['esDirector']
                    ? 'Director del grupo: ${doc['grupoDirigido']}'
                    : 'No es director de grupo actualmente.',
                style: const TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar'),
            ),
            if (!doc['esDirector'])
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    doc['esDirector'] = true;
                    doc['grupoDirigido'] = '901'; // Asignación simulada
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Docente asignado como Director de Grupo 901'),
                      backgroundColor: AppColors.primaryGreen,
                    ),
                  );
                },
                child: const Text('Asignar Director'),
              ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredDocentes = _docentes.where((d) {
      return d['nombre'].toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Gestión de Docentes'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Función de creación disponible en Secretaría'),
              backgroundColor: AppColors.primaryGold,
            ),
          );
        },
        backgroundColor: AppColors.primaryRed,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Buscar docente...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: (val) {
                setState(() {
                  _searchQuery = val;
                });
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: filteredDocentes.isEmpty
                  ? const Center(child: Text('No se encontraron docentes.'))
                  : ListView.builder(
                      itemCount: filteredDocentes.length,
                      itemBuilder: (context, index) {
                        final doc = filteredDocentes[index];
                        final isDir = doc['esDirector'] as bool;
                        return Card(
                          elevation: 1,
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            title: Text(doc['nombre'], style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Wrap(
                                spacing: 4,
                                children: (doc['materias'] as List<String>)
                                    .map((m) => Chip(
                                          label: Text(m, style: const TextStyle(fontSize: 10)),
                                          padding: EdgeInsets.zero,
                                          visualDensity: VisualDensity.compact,
                                        ))
                                    .toList(),
                              ),
                            ),
                            trailing: isDir
                                ? Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.blue.withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      'Dir. ${doc['grupoDirigido']}',
                                      style: const TextStyle(color: Colors.blue, fontSize: 10, fontWeight: FontWeight.bold),
                                    ),
                                  )
                                : null,
                            onTap: () => _mostrarDetalleDocente(doc),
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
}
