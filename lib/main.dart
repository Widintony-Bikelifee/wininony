import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // 1. Importa Firebase
import 'firebase_options.dart'; // 2. Importa tus opciones generadas
import 'core/theme/app_theme.dart';
import 'presentation/welcome_screen.dart';

// 3. Agrega 'async' aquí
void main() async {
  // 4. Asegura la inicialización de los bindings de Flutter
  WidgetsFlutterBinding.ensureInitialized();

  // 5. Inicializa Firebase antes de lanzar la app
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  print("¡Conexión exitosa a Firebase! 🔥");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const WelcomeScreen(),
    );
  }
}