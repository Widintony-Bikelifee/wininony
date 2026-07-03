import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/credencial_widget.dart';

class CredencialDisciplineCoordinatorPage extends StatelessWidget {
  const CredencialDisciplineCoordinatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Credencial'),
        centerTitle: true,
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Center(
          child: CredencialWidget(
            nombreCompleto: 'Coord. Martínez',
            codigoInstitucional: 'CDC-2025-001',
            rolTexto: 'Coordinadora de Convivencia',
            anioLectivo: AppConstants.anioLectivo,
            fotoUrl: null,
          ),
        ),
      ),
    );
  }
}
