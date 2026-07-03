import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class GestionPermisosPage extends StatefulWidget {
  const GestionPermisosPage({super.key});

  @override
  State<GestionPermisosPage> createState() => _GestionPermisosPageState();
}

class _GestionPermisosPageState extends State<GestionPermisosPage> {
  // Datos simulados
  final List<Map<String, dynamic>> _permisos = [
    {
      'id': '1',
      'hijo': 'Carlos Pérez',
      'grupo': '801',
      'fecha': '15-Jun-2025',
      'motivo': 'Cita médica odontológica programada.',
      'solicitante': 'María González',
      'cedula': '234567',
      'telefono': '3001234567',
      'estado': 'Pendiente',
      'evidencia': true,
    },
    {
      'id': '2',
      'hijo': 'Ana Pérez',
      'grupo': '601',
      'fecha': '20-Jun-2025',
      'motivo': 'Diligencia familiar fuera de la ciudad.',
      'solicitante': 'María González',
      'cedula': '234567',
      'telefono': '3001234567',
      'estado': 'Pendiente',
      'evidencia': false,
    },
    {
      'id': '3',
      'hijo': 'Laura Sánchez',
      'grupo': '801',
      'fecha': '22-Jun-2025',
      'motivo': 'Calambres estomacales y malestar general.',
      'solicitante': 'Pedro Sánchez',
      'cedula': '987654',
      'telefono': '3104445566',
      'estado': 'Pendiente',
      'evidencia': true,
    },
    {
      'id': '4',
      'hijo': 'Diego Torres',
      'grupo': '901',
      'fecha': '10-Jun-2025',
      'motivo': 'Cita con oftalmólogo.',
      'solicitante': 'Sofía Torres',
      'cedula': '876543',
      'telefono': '3115556677',
      'estado': 'Aprobado',
      'evidencia': false,
    },
  ];

  void _aprobarPermiso(Map<String, dynamic> perm) {
    final obsController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Aprobar Permiso'),
          content: TextField(
            controller: obsController,
            decoration: const InputDecoration(labelText: 'Observación de aprobación'),
            maxLines: 2,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  perm['estado'] = 'Aprobado';
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Permiso aprobado. Padre y director de grupo notificados'),
                    backgroundColor: AppColors.primaryGreen,
                  ),
                );
              },
              child: const Text('Confirmar'),
            ),
          ],
        );
      },
    );
  }

  void _rechazarPermiso(Map<String, dynamic> perm) {
    final motiveController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Rechazar Permiso'),
          content: Form(
            key: formKey,
            child: TextFormField(
              controller: motiveController,
              decoration: const InputDecoration(labelText: 'Motivo de rechazo (obligatorio)'),
              maxLines: 2,
              validator: (val) => val == null || val.trim().isEmpty ? 'Ingrese un motivo' : null,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                if (!formKey.currentState!.validate()) return;
                setState(() {
                  perm['estado'] = 'Rechazado';
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Permiso rechazado correctamente'),
                    backgroundColor: AppColors.primaryRed,
                  ),
                );
              },
              child: const Text('Confirmar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final pendientes = _permisos.where((p) => p['estado'] == 'Pendiente').toList();
    final aprobados = _permisos.where((p) => p['estado'] == 'Aprobado').toList();
    final rechazados = _permisos.where((p) => p['estado'] == 'Rechazado').toList();

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          title: const Text('Gestión de Permisos'),
          centerTitle: true,
          bottom: TabBar(
            labelColor: AppColors.primaryRed,
            unselectedLabelColor: AppColors.textSecondary,
            indicatorColor: AppColors.primaryRed,
            tabs: [
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Pendientes'),
                    if (pendientes.isNotEmpty) ...[
                      const SizedBox(width: 6),
                      Badge(label: Text('${pendientes.length}'), backgroundColor: AppColors.primaryRed),
                    ]
                  ],
                ),
              ),
              const Tab(text: 'Aprobados'),
              const Tab(text: 'Rechazados'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildList(pendientes, isPendiente: true),
            _buildList(aprobados),
            _buildList(rechazados),
          ],
        ),
      ),
    );
  }

  Widget _buildList(List<Map<String, dynamic>> list, {bool isPendiente = false}) {
    if (list.isEmpty) {
      return const Center(child: Text('No hay permisos en esta sección.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final p = list[index];
        Color badgeColor = Colors.orange;
        if (p['estado'] == 'Aprobado') badgeColor = Colors.green;
        if (p['estado'] == 'Rechazado') badgeColor = Colors.red;

        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      p['hijo'],
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: badgeColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        p['estado'],
                        style: TextStyle(color: badgeColor, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text('Grupo: ${p['grupo']} | Fecha de ausencia: ${p['fecha']}'),
                const SizedBox(height: 8),
                Text('Motivo: ${p['motivo']}'),
                const Divider(height: 24),
                ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  title: const Text('Verificación de Identidad', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Solicitante: ${p['solicitante']}'),
                          Text('Cédula: ${p['cedula']}'),
                          Text('Teléfono: ${p['telefono']}'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
                if (p['evidencia']) ...[
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Abriendo evidencia...')),
                      );
                    },
                    icon: const Icon(Icons.attach_file),
                    label: const Text('Ver Evidencia Adjunta'),
                  ),
                ],
                if (isPendiente) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _rechazarPermiso(p),
                          style: OutlinedButton.styleFrom(foregroundColor: AppColors.primaryRed),
                          child: const Text('Rechazar'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => _aprobarPermiso(p),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryGreen,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Aprobar'),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
