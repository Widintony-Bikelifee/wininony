import 'package:flutter/material.dart';
import '../../shared/widgets/app_bar_global.dart';
import 'pages/homeStudent.dart';
import 'pages/noteStudent.dart';
import 'pages/attendanceStudent.dart';
import 'pages/horario_student.dart';
import 'pages/credencial_student.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomePageStudent(),
    NoteStudentPage(),
    AttendancePageStudent(),
    HorarioStudentPage(),
    CredencialStudentPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarGlobal(
        userName: 'Carlos Pérez',
        rolUser: 'Estudiante',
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
          BottomNavigationBarItem(icon: Icon(Icons.grade), label: 'Notas'),
          BottomNavigationBarItem(icon: Icon(Icons.event_available), label: 'Asistencia'),
          BottomNavigationBarItem(icon: Icon(Icons.schedule), label: 'Horario'),
          BottomNavigationBarItem(icon: Icon(Icons.badge), label: 'Credencial'),
        ],
      ),
    );
  }
}
