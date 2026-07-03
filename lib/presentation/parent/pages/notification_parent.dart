import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class NotificationParentPage extends StatefulWidget {
  const NotificationParentPage({super.key});

  @override
  State<NotificationParentPage> createState() => _NotificationParentPageState();
}

class _NotificationParentPageState extends State<NotificationParentPage> {
  // Datos simulados
  final List<Map<String, String>> _comunicados = [
    {
      'titulo': 'Reunión de Padres de Familia',
      'autor': 'Rector Gómez',
      'fecha': '12-Jun-2025',
      'contenido': 'Se convoca a todos los acudientes a la entrega de boletines del segundo período en el salón múltiple de la institución.',
    },
    {
      'titulo': 'Inicio de Vacaciones de Mitad de Año',
      'autor': 'Coord. López',
      'fecha': '18-Jun-2025',
      'contenido': 'Informamos a la comunidad educativa que el receso escolar iniciará el próximo 23 de junio y las clases se retomarán el 14 de julio.',
    }
  ];

  final List<Map<String, String>> _convivencias = [
    {
      'titulo': 'Reconocimiento por participación en clase',
      'fecha': '10-Jun',
      'autor': 'Coord. Martínez',
      'tipo': 'reconocimiento',
    },
    {
      'titulo': 'Llegada tarde recurrente',
      'fecha': '05-Jun',
      'autor': 'Coord. Martínez',
      'tipo': 'falta_leve',
    }
  ];

  final List<Map<String, String>> _compromisos = [
    {
      'titulo': 'Mejorar entrega de tareas',
      'estado': 'activo',
      'fecha': '01-Jun',
    },
    {
      'titulo': 'Asistir puntualmente a clases',
      'estado': 'cumplido',
      'fecha': '15-May',
    }
  ];

  final List<Map<String, String>> _seguimientos = [
    {
      'tipo': 'Académico',
      'fecha': '08-Jun',
      'detalle': 'El estudiante mejoró significativamente en sus notas de matemáticas.',
      'autor': 'Prof. Ana Martínez',
    }
  ];

  final List<Map<String, String>> _citaciones = [
    {
      'titulo': 'Reunión de seguimiento',
      'fecha': '25-Jun-2025',
      'hora': '10:00 AM',
      'estado': 'Pendiente',
    }
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            const TabBar(
              isScrollable: true,
              labelColor: AppColors.primaryRed,
              unselectedLabelColor: AppColors.textSecondary,
              indicatorColor: AppColors.primaryRed,
              tabs: [
                Tab(text: 'Comunicados'),
                Tab(text: 'Convivencia'),
                Tab(text: 'Compromisos'),
                Tab(text: 'Seguimientos'),
                Tab(text: 'Citaciones'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildComunicadosTab(),
                  _buildConvivenciaTab(),
                  _buildCompromisosTab(),
                  _buildSeguimientosTab(),
                  _buildCitacionesTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComunicadosTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _comunicados.length,
      itemBuilder: (context, index) {
        final com = _comunicados[index];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  com['titulo']!,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Por: ${com['autor']}', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                    Text(com['fecha']!, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  ],
                ),
                const Divider(height: 20),
                Text(com['contenido']!),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildConvivenciaTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _convivencias.length,
      itemBuilder: (context, index) {
        final conv = _convivencias[index];
        Color typeColor = Colors.green;
        if (conv['tipo'] == 'falta_leve') typeColor = Colors.orange;
        if (conv['tipo'] == 'falta_grave') typeColor = Colors.red;

        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Icon(Icons.gavel, color: typeColor),
            title: Text(conv['titulo']!),
            subtitle: Text('Fecha: ${conv['fecha']} | Por: ${conv['autor']}'),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: typeColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                conv['tipo']!.toUpperCase(),
                style: TextStyle(color: typeColor, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCompromisosTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _compromisos.length,
      itemBuilder: (context, index) {
        final comp = _compromisos[index];
        Color stateColor = Colors.blue;
        if (comp['estado'] == 'cumplido') stateColor = Colors.green;
        if (comp['estado'] == 'incumplido') stateColor = Colors.red;

        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Icon(Icons.assignment_turned_in, color: stateColor),
            title: Text(comp['titulo']!),
            subtitle: Text('Desde: ${comp['fecha']}'),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: stateColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                comp['estado']!.toUpperCase(),
                style: TextStyle(color: stateColor, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSeguimientosTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _seguimientos.length,
      itemBuilder: (context, index) {
        final seg = _seguimientos[index];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Seguimiento: ${seg['tipo']}',
                      style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryGreen),
                    ),
                    Text(seg['fecha']!, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(seg['detalle']!),
                const Divider(height: 20),
                Text('Registrado por: ${seg['autor']}', style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCitacionesTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _citaciones.length,
      itemBuilder: (context, index) {
        final cit = _citaciones[index];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const Icon(Icons.groups, color: AppColors.primaryRed),
            title: Text(cit['titulo']!),
            subtitle: Text('Fecha: ${cit['fecha']} | Hora: ${cit['hora']}'),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                cit['estado']!,
                style: const TextStyle(color: Colors.orange, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        );
      },
    );
  }
}
