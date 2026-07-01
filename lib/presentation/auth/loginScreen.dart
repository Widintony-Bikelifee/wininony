import 'package:flutter/material.dart';
import 'package:wininony/presentation/parent/parent_dashboard.dart';
import 'package:wininony/presentation/student/student_dashboard.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.primaryGreen,

      body: Column(
        children: [

          const Expanded(
            flex: 1,
            child: SizedBox(),
          ),

          Expanded(
            flex: 7,
            child: Container(
              width: double.infinity,

              padding: const EdgeInsets.fromLTRB(
                25,
                40,
                25,
                20,
              ),

              decoration: const BoxDecoration(
                color: AppColors.white,

                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),

              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.center,

                    children: [

                      Image.asset(
                        'assets/logo.png',
                        height: 120,
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        'Iniciar Sesión',
                        style: AppTextStyles.title,
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        'Institución Educativa Seminario',
                        style: AppTextStyles.subtitle,
                      ),

                      const SizedBox(height: 40),

                      CustomTextField(
                        label: 'Correo Institucional',
                      ),

                      const SizedBox(height: 20),

                      CustomTextField(
                        label: 'Contraseña',
                        obscureText: true,
                      ),

                      const SizedBox(height: 15),

                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},

                          child: const Text(
                            '¿Olvidó su contraseña?',
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      CustomButton(
                        text: 'Ingresar',

                        onPressed: () {
                          // Supabase Login

                          Navigator.push(context, MaterialPageRoute(builder: (_) => const ParentDashboard()));

                          
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}