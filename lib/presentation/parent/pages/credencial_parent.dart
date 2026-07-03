import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/credencial_widget.dart';

class CredencialParentPage extends StatelessWidget {
  const CredencialParentPage({super.key});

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
            nombreCompleto: 'María González',
            codigoInstitucional: 'ACU-2025-001',
            rolTexto: 'Acudiente',
            anioLectivo: AppConstants.anioLectivo,
            fotoUrl: null,
          ),
        ),
      ),
    );
  }
}
