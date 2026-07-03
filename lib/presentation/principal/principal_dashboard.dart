import 'package:flutter/material.dart';
import '../../shared/widgets/app_bar_global.dart';
import 'pages/home_principal.dart';
import 'pages/comunicados_principal.dart';
import 'pages/reportes_institucionales.dart';
import 'pages/perfil_principal.dart';
import 'pages/credencial_principal.dart';

class PrincipalDashboard extends StatefulWidget {
  const PrincipalDashboard({super.key});

  @override
  State<PrincipalDashboard> createState() => _PrincipalDashboardState();
}

class _PrincipalDashboardState extends State<PrincipalDashboard> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomePrincipalPage(),
    ComunicadosPrincipalPage(),
    ReportesInstitucionalesPage(),
    PerfilPrincipalPage(),
    CredencialPrincipalPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarGlobal(
        userName: 'Rector Gómez',
        rolUser: 'Rector',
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
          BottomNavigationBarItem(icon: Icon(Icons.campaign), label: 'Comunicados'),
          BottomNavigationBarItem(icon: Icon(Icons.assessment), label: 'Reportes'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          BottomNavigationBarItem(icon: Icon(Icons.badge), label: 'Credencial'),
        ],
      ),
    );
  }
}
