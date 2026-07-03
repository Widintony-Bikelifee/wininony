import 'package:flutter/material.dart';
import 'package:barcode_widget/barcode_widget.dart';
import '../../core/theme/app_colors.dart';

class CredencialWidget extends StatelessWidget {
  final String nombreCompleto;
  final String codigoInstitucional;
  final String rolTexto;
  final String anioLectivo;
  final String? fotoUrl;

  const CredencialWidget({
    super.key,
    required this.nombreCompleto,
    required this.codigoInstitucional,
    required this.rolTexto,
    required this.anioLectivo,
    this.fotoUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 480,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              color: AppColors.primaryRed,
              child: Row(
                children: [
                  Image.asset(
                    'assets/logo.png',
                    height: 32,
                    width: 32,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.school,
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'wininony',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Avatar
            CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.lightGrey,
              backgroundImage: (fotoUrl != null && fotoUrl!.startsWith('http'))
                  ? NetworkImage(fotoUrl!)
                  : null,
              child: (fotoUrl == null || !fotoUrl!.startsWith('http'))
                  ? const Icon(
                      Icons.person,
                      size: 50,
                      color: AppColors.textSecondary,
                    )
                  : null,
            ),
            const SizedBox(height: 16),
            // Nombre
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                nombreCompleto,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Rol
            Text(
              rolTexto.toUpperCase(),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryGreen,
                letterSpacing: 1.1,
              ),
            ),
            const SizedBox(height: 8),
            // Código
            Text(
              codigoInstitucional,
              style: const TextStyle(
                fontSize: 15,
                fontFamily: 'monospace',
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            // Año Lectivo
            Text(
              'Año Lectivo: $anioLectivo',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
            const Spacer(),
            // Barcode Footer
            Container(
              padding: const EdgeInsets.all(16),
              color: AppColors.lightGrey,
              child: BarcodeWidget(
                barcode: Barcode.code128(),
                data: codigoInstitucional,
                height: 50,
                width: double.infinity,
                drawText: false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
