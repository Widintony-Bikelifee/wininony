import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class GestionDocumentalPage extends StatefulWidget {
  const GestionDocumentalPage({super.key});

  @override
  State<GestionDocumentalPage> createState() => _GestionDocumentalPageState();
}

class _GestionDocumentalPageState extends State<GestionDocumentalPage> {
  // Datos simulados
  final List<Map<String, String>> _estudiantes = [
    {'nombre': 'Carlos Pérez', 'grupo': '801', 'codigo': 'EST-2025-001'},
    {'nombre': 'Laura Sánchez', 'grupo': '801', 'codigo': 'EST-2025-002'},
    {'nombre': 'Diego Torres', 'grupo': '901', 'codigo': 'EST-2025-003'},
    {'nombre': 'Valentina Ríos', 'grupo': '1001', 'codigo': 'EST-2025-004'},
  ];

  String _searchQuery = '';

  void _generarBoletin(Map<String, String> est) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Boletín del período para ${est['nombre']} generado con éxito'),
        backgroundColor: AppColors.primaryGreen,
      ),
    );
  }

  void _generarCertificado(Map<String, String> est) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Constancia de estudio para ${est['nombre']} generada con éxito'),
        backgroundColor: AppColors.primaryGreen,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredEstudiantes = _estudiantes.where((e) {
      return e['nombre']!.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Gestión Documental'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Buscar estudiante...',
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
              child: filteredEstudiantes.isEmpty
                  ? const Center(child: Text('No se encontraron estudiantes.'))
                  : ListView.builder(
                      itemCount: filteredEstudiantes.length,
                      itemBuilder: (context, index) {
                        final est = filteredEstudiantes[index];
                        return Card(
                          elevation: 1,
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  title: Text(est['nombre']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                                  subtitle: Text('Grupo: ${est['grupo']} | Código: ${est['codigo']}'),
                                ),
                                const Divider(),
                                Row(
                                  children: [
                                    Expanded(
                                      child: OutlinedButton.icon(
                                        onPressed: () => _generarBoletin(est),
                                        icon: const Icon(Icons.download),
                                        label: const Text('Generar Boletín', style: TextStyle(fontSize: 12)),
                                        style: OutlinedButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(vertical: 8),
                                          foregroundColor: AppColors.primaryRed,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: ElevatedButton.icon(
                                        onPressed: () => _generarCertificado(est),
                                        icon: const Icon(Icons.picture_as_pdf),
                                        label: const Text('Certificado', style: TextStyle(fontSize: 12)),
                                        style: ElevatedButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(vertical: 8),
                                          backgroundColor: AppColors.primaryGreen,
                                          foregroundColor: Colors.white,
                                        ),
                                      ),
                                    ),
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
}
