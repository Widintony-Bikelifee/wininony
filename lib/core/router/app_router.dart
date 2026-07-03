import 'package:flutter/material.dart';
import '../../presentation/student/student_dashboard.dart';
import '../../presentation/parent/parent_dashboard.dart';
import '../../presentation/teacher/teacher_dashboard.dart';
import '../../presentation/academic_coordinator/academic_coordinator_dashboard.dart';
import '../../presentation/discipline_coordinator/discipline_coordinator_dashboard.dart';
import '../../presentation/principal/principal_dashboard.dart';
import '../../presentation/secretary/secretary_dashboard.dart';
import '../../presentation/welcome_screen.dart';

class AppRouter {
  static Widget getDashboardPorRol(String rol) {
    switch (rol) {
      case 'student':
        return const StudentDashboard();
      case 'parent':
        return const ParentDashboard();
      case 'teacher':
        return const TeacherDashboard();
      case 'academic_coordinator':
        return const AcademicCoordinatorDashboard();
      case 'discipline_coordinator':
        return const DisciplineCoordinatorDashboard();
      case 'principal':
        return const PrincipalDashboard();
      case 'secretary':
        return const SecretaryDashboard();
      default:
        return const WelcomeScreen();
    }
  }
}
