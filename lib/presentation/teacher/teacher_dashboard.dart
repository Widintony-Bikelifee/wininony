import 'package:flutter/material.dart';
import '../../shared/widgets/app_bar_global.dart';
import 'pages/home_teacher.dart';
import 'pages/mis_materias_teacher.dart';
import 'pages/seguimientos_teacher.dart';
import 'pages/perfil_teacher.dart';
import 'pages/credencial_teacher.dart';

class TeacherDashboard extends StatefulWidget {
  const TeacherDashboard({super.key});

  @override
  State<TeacherDashboard> createState() => _TeacherDashboardState();
}

class _TeacherDashboardState extends State<TeacherDashboard> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeTeacherPage(),
    MisMateriasTeacherPage(),
    SeguimientosTeacherPage(),
    PerfilTeacherPage(),
    CredencialTeacherPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarGlobal(
        userName: 'Prof. Rodríguez',
        rolUser: 'Docente',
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
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Mis Materias'),
          BottomNavigationBarItem(icon: Icon(Icons.groups), label: 'Seguimientos'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          BottomNavigationBarItem(icon: Icon(Icons.badge), label: 'Credencial'),
        ],
      ),
    );
  }
}
