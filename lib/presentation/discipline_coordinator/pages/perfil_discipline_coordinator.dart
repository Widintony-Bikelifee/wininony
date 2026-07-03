import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';

class PerfilDisciplineCoordinatorPage extends StatefulWidget {
  const PerfilDisciplineCoordinatorPage({super.key});

  @override
  State<PerfilDisciplineCoordinatorPage> createState() => _PerfilDisciplineCoordinatorPageState();
}

class _PerfilDisciplineCoordinatorPageState extends State<PerfilDisciplineCoordinatorPage> {
  final _telefonoController = TextEditingController(text: '3123456789');
  final _direccionController = TextEditingController(text: 'Avenida 10 # 23-45');

  @override
  void dispose() {
    _telefonoController.dispose();
    _direccionController.dispose();
    super.dispose();
  }

  void _guardarCambios() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Información actualizada correctamente'),
        backgroundColor: AppColors.primaryGreen,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.lightGrey,
              child: Icon(Icons.person, size: 60, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 24),
            // Información fija (solo lectura)
            const Text(
              'Nombre Completo',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Coord. Martínez',
              style: TextStyle(fontSize: 16, color: AppColors.textPrimary),
            ),
            const Divider(height: 24, color: AppColors.border),

            const Text(
              'Cédula de Ciudadanía',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              '567890',
              style: TextStyle(fontSize: 16, color: AppColors.textPrimary),
            ),
            const Divider(height: 24, color: AppColors.border),

            const Text(
              'Correo Electrónico',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'martinez@wininony.edu.co',
              style: TextStyle(fontSize: 16, color: AppColors.textPrimary),
            ),
            const Divider(height: 24, color: AppColors.border),

            const Text(
              'Rol en el Sistema',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Coordinadora de Convivencia',
              style: TextStyle(fontSize: 16, color: AppColors.textPrimary, fontWeight: FontWeight.bold),
            ),
            const Divider(height: 24, color: AppColors.border),

            // Campos editables
            CustomTextField(
              label: 'Teléfono',
              controller: _telefonoController,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Dirección',
              controller: _direccionController,
            ),
            const SizedBox(height: 20),
            // Mensaje informativo
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.border, width: 0.5),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info, color: AppColors.textSecondary, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Para cambiar datos personales, contacta a Secretaría.',
                      style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            CustomButton(
              text: 'Guardar Cambios',
              onPressed: _guardarCambios,
            ),
          ],
        ),
      ),
    );
  }
}
