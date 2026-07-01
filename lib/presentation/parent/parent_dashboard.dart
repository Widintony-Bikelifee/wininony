import 'package:flutter/material.dart';
import 'package:wininony/presentation/parent/pages/attendance_parent.dart';
import 'package:wininony/presentation/parent/pages/home_parent.dart';
import 'package:wininony/presentation/parent/pages/note_parent.dart';
import 'package:wininony/presentation/parent/pages/notification_parent.dart';
import 'package:wininony/shared/widgets/app_bar_global.dart';


class ParentDashboard extends StatefulWidget {
  const ParentDashboard({super.key});

  @override
  State<ParentDashboard> createState() => _ParentDashboardState();
}

class _ParentDashboardState extends State<ParentDashboard>{
  int currentPage = 0;


  final List<Widget> pages = const [
    HomePageParent(),
    NoteParentPage(),
    AttendanceParentPage(),
    NotificationParentPage(),
    
    // Add your parent dashboard pages here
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
            color: const Color.fromARGB(255, 0, 0, 0),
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
      appBar: AppBarGlobal(
        userName: 'Widinton Taimbud',
        rolUser: 'Padre',
      ),
      body: pages[currentPage],

      bottomNavigationBar: Container(
        height: 65,
        color: Colors.blue,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            navItem(
              Icons.home,
              'Inicio',
              (){
                setState(() {
                  currentPage = 0;
                });
              }
            ),

            navItem(
              Icons.school,
              'Notas',
              (){
                setState(() {
                  currentPage = 1;
                });
              }
            ),

            navItem(
              Icons.calendar_month,
              'Asistencia',
              (){
                setState(() {
                  currentPage = 2;
                });
              }
            ),

            navItem(
              Icons.email,
              'Notificaciones',
              (){
                setState(() {
                  currentPage = 3;
                });
              }
            )



          ],
        ),
      )
    );



}
}