import 'package:flutter/material.dart';
import 'package:wininony/presentation/student/pages/attendanceStudent.dart';
import 'package:wininony/presentation/student/pages/homeStudent.dart';
import 'package:wininony/presentation/student/pages/messageStudent.dart';
import 'package:wininony/presentation/student/pages/noteStudent.dart';
import 'package:wininony/presentation/student/widgets/studentAppBar.dart';

import '../../core/theme/app_colors.dart';


class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  int currentPage = 0;

  final List<Widget> pages = const [
    HomePage(),
    NotesPage(),
    AttendancePage(),
    MessagesPage(),
  ];

  Widget navItem(
    IconData icon,
    String label,
    VoidCallback onPressed,
  ) {
    return InkWell(
      onTap: onPressed,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: 28,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: StudentAppBar(
        userName: 'John Doe',
      ),

      body: pages[currentPage],

      bottomNavigationBar: Container(
        height: 65,
        color: AppColors.primaryGold,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            navItem(
              Icons.home,
              'Inicio',
              () {
                setState(() {
                  currentPage = 0;
                });
              },
            ),
            navItem(
              Icons.school,
              'Notas',
              () {
                setState(() {
                  currentPage = 1;
                });
              },
            ),
            navItem(
              Icons.calendar_month,
              'Asistencia',
              () {
                setState(() {
                  currentPage = 2;
                });
              },
            ),
            navItem(
              Icons.email,
              'Comunicados',
              () {
                setState(() {
                  currentPage = 3;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}