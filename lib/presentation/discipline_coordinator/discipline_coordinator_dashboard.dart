import 'package:flutter/material.dart';
import '../../shared/widgets/app_bar_global.dart';
import 'pages/home_discipline_coordinator.dart';
import 'pages/gestion_permisos.dart';
import 'pages/gestion_convivencia.dart';
import 'pages/seguimientos.dart';
import 'pages/citaciones.dart';
import 'pages/reportes_convivencia.dart';
import 'pages/perfil_discipline_coordinator.dart';
import 'pages/credencial_discipline_coordinator.dart';

class DisciplineCoordinatorDashboard extends StatefulWidget {
  const DisciplineCoordinatorDashboard({super.key});

  @override
  State<DisciplineCoordinatorDashboard> createState() => _DisciplineCoordinatorDashboardState();
}

class _DisciplineCoordinatorDashboardState extends State<DisciplineCoordinatorDashboard> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeDisciplineCoordinatorPage(),
    GestionPermisosPage(),
    GestionConvivenciaPage(),
    SeguimientosPage(),
    CitacionesPage(),
    ReportesConvivenciaPage(),
    PerfilDisciplineCoordinatorPage(),
    CredencialDisciplineCoordinatorPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarGlobal(
        userName: 'Coord. Martínez',
        rolUser: 'Coordinadora de Convivencia',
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
          BottomNavigationBarItem(icon: Icon(Icons.fact_check), label: 'Permisos'),
          BottomNavigationBarItem(icon: Icon(Icons.gavel), label: 'Convivencia'),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Seguimientos'),
          BottomNavigationBarItem(icon: Icon(Icons.groups), label: 'Citaciones'),
          BottomNavigationBarItem(icon: Icon(Icons.assessment), label: 'Reportes'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          BottomNavigationBarItem(icon: Icon(Icons.badge), label: 'Credencial'),
        ],
      ),
    );
  }
}
