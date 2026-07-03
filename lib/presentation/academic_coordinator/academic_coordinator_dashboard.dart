import 'package:flutter/material.dart';
import '../../shared/widgets/app_bar_global.dart';
import 'pages/home_academic_coordinator.dart';
import 'pages/gestion_docentes.dart';
import 'pages/gestion_cursos.dart';
import 'pages/gestion_horarios.dart';
import 'pages/control_notas.dart';
import 'pages/control_asistencia.dart';
import 'pages/reportes_academicos.dart';
import 'pages/perfil_academic_coordinator.dart';
import 'pages/credencial_academic_coordinator.dart';

class AcademicCoordinatorDashboard extends StatefulWidget {
  const AcademicCoordinatorDashboard({super.key});

  @override
  State<AcademicCoordinatorDashboard> createState() => _AcademicCoordinatorDashboardState();
}

class _AcademicCoordinatorDashboardState extends State<AcademicCoordinatorDashboard> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeAcademicCoordinatorPage(),
    GestionDocentesPage(),
    GestionCursosPage(),
    GestionHorariosPage(),
    ControlNotasPage(),
    ControlAsistenciaPage(),
    ReportesAcademicosPage(),
    PerfilAcademicCoordinatorPage(),
    CredencialAcademicCoordinatorPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarGlobal(
        userName: 'Coord. López',
        rolUser: 'Coordinadora Académica',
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
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Docentes'),
          BottomNavigationBarItem(icon: Icon(Icons.class_), label: 'Cursos'),
          BottomNavigationBarItem(icon: Icon(Icons.schedule), label: 'Horarios'),
          BottomNavigationBarItem(icon: Icon(Icons.grade), label: 'Notas'),
          BottomNavigationBarItem(icon: Icon(Icons.event_available), label: 'Asistencia'),
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: 'Reportes'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          BottomNavigationBarItem(icon: Icon(Icons.badge), label: 'Credencial'),
        ],
      ),
    );
  }
}
