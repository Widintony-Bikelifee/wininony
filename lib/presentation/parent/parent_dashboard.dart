import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/widgets/app_bar_global.dart';
import 'pages/home_parent.dart';
import 'pages/note_parent.dart';
import 'pages/attendance_parent.dart';
import 'pages/notification_parent.dart';
import 'pages/perfil_parent.dart';
import 'pages/credencial_parent.dart';

class ParentDashboard extends StatefulWidget {
  const ParentDashboard({super.key});

  @override
  State<ParentDashboard> createState() => _ParentDashboardState();
}

class _ParentDashboardState extends State<ParentDashboard> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomePageParent(),
    NoteParentPage(),
    AttendanceParentPage(),
    NotificationParentPage(),
    ProfilePage(),
    CredencialParentPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarGlobal(
        userName: 'María González',
        rolUser: 'Acudiente',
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
        selectedItemColor: AppColors.primaryRed,
        unselectedItemColor: AppColors.textSecondary,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.grade), label: 'Notas'),
          BottomNavigationBarItem(icon: Icon(Icons.check), label: 'Asistencia'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notificaciones'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          BottomNavigationBarItem(icon: Icon(Icons.badge), label: 'Credencial'),
        ],
      ),
    );
  }
}
