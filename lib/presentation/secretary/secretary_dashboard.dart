import 'package:flutter/material.dart';
import '../../shared/widgets/app_bar_global.dart';
import 'pages/home_secretary.dart';
import 'pages/matriculas.dart';
import 'pages/gestion_usuarios.dart';
import 'pages/gestion_documental.dart';
import 'pages/perfil_secretary.dart';
import 'pages/credencial_secretary.dart';

class SecretaryDashboard extends StatefulWidget {
  const SecretaryDashboard({super.key});

  @override
  State<SecretaryDashboard> createState() => _SecretaryDashboardState();
}

class _SecretaryDashboardState extends State<SecretaryDashboard> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeSecretaryPage(),
    MatriculasPage(),
    GestionUsuariosPage(),
    GestionDocumentalPage(),
    PerfilSecretaryPage(),
    CredencialSecretaryPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarGlobal(
        userName: 'Sec. Sandra',
        rolUser: 'Secretaria',
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.person_add), label: 'Matrículas'),
          BottomNavigationBarItem(icon: Icon(Icons.manage_accounts), label: 'Usuarios'),
          BottomNavigationBarItem(icon: Icon(Icons.description), label: 'Documentos'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          BottomNavigationBarItem(icon: Icon(Icons.badge), label: 'Credencial'),
        ],
      ),
    );
  }
}
