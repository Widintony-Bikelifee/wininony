import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    const String studentName = 'John Doe';

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final bool isSmallPhone = screenWidth < 380;

    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        color: AppColors.primaryGreen,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '¡Bienvenido!',
              style: TextStyle(
                color: Colors.white,
                fontSize: isSmallPhone ? 16 : 18,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              studentName,
              style: TextStyle(
                color: Colors.white,
                fontSize: isSmallPhone ? 24 : 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            _card(
              'Resumen Académico',
              screenHeight * 0.15,
              isSmallPhone,
            ),

            const SizedBox(height: 16),

            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 400) {
                  return Column(
                    children: [
                      _card(
                        'Mis Notas',
                        screenHeight * 0.18,
                        isSmallPhone,
                      ),
                      const SizedBox(height: 16),
                      _card(
                        'Asistencia',
                        screenHeight * 0.18,
                        isSmallPhone,
                      ),
                    ],
                  );
                }

                return Row(
                  children: [
                    Expanded(
                      child: _card(
                        'Mis Notas',
                        screenHeight * 0.18,
                        isSmallPhone,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _card(
                        'Asistencia',
                        screenHeight * 0.18,
                        isSmallPhone,
                      ),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 16),

            _card(
              'Comunicados',
              screenHeight * 0.15,
              isSmallPhone,
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  static Widget _card(
    String title,
    double height,
    bool isSmallPhone,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: SizedBox(
        width: double.infinity,
        height: height,
        child: Padding(
          padding: EdgeInsets.all(isSmallPhone ? 12 : 16),
          child: Text(
            title,
            style: TextStyle(
              fontSize: isSmallPhone ? 16 : 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}