import 'package:flutter/material.dart';
import '../../core/router/app_router.dart';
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
  final _cedulaController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  // Mapa de usuarios hardcodeados
  final Map<String, Map<String, String>> _usersMap = {
    '123456': { 'password': '123456', 'rol': 'student', 'nombre': 'Carlos Pérez' },
    '234567': { 'password': '234567', 'rol': 'parent', 'nombre': 'María González' },
    '345678': { 'password': '345678', 'rol': 'teacher', 'nombre': 'Prof. Rodríguez' },
    '456789': { 'password': '456789', 'rol': 'academic_coordinator', 'nombre': 'Coord. López' },
    '567890': { 'password': '567890', 'rol': 'discipline_coordinator', 'nombre': 'Coord. Martínez' },
    '678901': { 'password': '678901', 'rol': 'principal', 'nombre': 'Rector Gómez' },
    '789012': { 'password': '789012', 'rol': 'secretary', 'nombre': 'Sec. Ramírez' },
  };

  void _iniciarSesion() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    // Simula carga por 1 segundo
    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    final cedula = _cedulaController.text.trim();
    final password = _passwordController.text;

    if (_usersMap.containsKey(cedula) && _usersMap[cedula]!['password'] == password) {
      final user = _usersMap[cedula]!;
      final rol = user['rol']!;
      
      setState(() {
        _isLoading = false;
      });

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => AppRouter.getDashboardPorRol(rol),
        ),
      );
    } else {
      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cédula o contraseña incorrecta'),
          backgroundColor: AppColors.primaryRed,
        ),
      );
    }
  }

  @override
  void dispose() {
    _cedulaController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/logo.png',
                    height: 120,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.school,
                      size: 100,
                      color: AppColors.primaryRed,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'wininony',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryRed,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Sistema de Administración Educativa',
                    style: AppTextStyles.subtitle,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    color: AppColors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'Iniciar Sesión',
                            style: AppTextStyles.title,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 24),
                          CustomTextField(
                            label: 'Cédula',
                            controller: _cedulaController,
                            keyboardType: TextInputType.number,
                            prefixIcon: const Icon(Icons.badge, color: AppColors.textSecondary),
                            validator: (val) {
                              if (val == null || val.trim().isEmpty) {
                                return 'Ingrese su cédula';
                              }
                              if (RegExp(r'^[0-9]+$').hasMatch(val.trim()) == false) {
                                return 'La cédula debe contener solo números';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          CustomTextField(
                            label: 'Contraseña',
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            prefixIcon: const Icon(Icons.lock, color: AppColors.textSecondary),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword ? Icons.visibility : Icons.visibility_off,
                                color: AppColors.textSecondary,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                            validator: (val) {
                              if (val == null || val.isEmpty) {
                                return 'Ingrese su contraseña';
                              }
                              if (val.length < 6) {
                                return 'Mínimo 6 caracteres';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {},
                              child: const Text('¿Olvidó su contraseña?'),
                            ),
                          ),
                          const SizedBox(height: 24),
                          _isLoading
                              ? const Center(child: CircularProgressIndicator())
                              : CustomButton(
                                  text: 'Ingresar',
                                  onPressed: _iniciarSesion,
                                ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}