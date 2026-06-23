import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../shared/widgets/custom_button.dart';
import './auth/loginScreen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Fondo
          Container(
            width: double.infinity,
            height: double.infinity,
            color: AppColors.white,
          ),

          // Curvas decorativas inferiores
          Positioned(
            bottom: -150,
            left: -90,
            child: Container(
              width: size.width * 1.3,
              height: 200,
              decoration: const BoxDecoration(
                color: AppColors.primaryGreen,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(300),
                ),
              ),
            ),
          ),

          
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 32,
                vertical: 24,
              ),
              child: Column(
                children: [
                  const Spacer(),

                  // Logo
                  SizedBox(
                    height: 280,
                    child: Image.asset(
                      'assets/logo.png',
                      fit: BoxFit.contain,
                    ),
                  ),

                  const SizedBox(height: 50),

                  // Nombre institución
                  const Text(
                    'INSTITUCIÓN EDUCATIVA',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      letterSpacing: 1,
                      color: AppColors.black,
                    ),
                  ),

                  const SizedBox(height: 4),

                  const Text(
                    '"Nombre de la Institución"',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.title,
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    '"Celebramos lo que fuimos,\n somos y seremos"',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.subtitle,
                  ),

                  const SizedBox(height: 50),

                  // Línea institucional
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 4,
                          color: AppColors.primaryRed,
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 4,
                          color: AppColors.primaryGreen,
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 4,
                          color: AppColors.primaryRed,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 80),

                  // Botón principal
                  CustomButton(
                    text: 'Iniciar Sesión',
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) =>  LoginScreen()));
                    },
                  ),

                  const SizedBox(height: 30),

                  GestureDetector(
                    onTap: () {
                      // Temporalmente deshabilitado
                    },
                    child: const Text(
                      'Acerca de',
                      style: AppTextStyles.link,
                    ),
                  ),

                  const Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}