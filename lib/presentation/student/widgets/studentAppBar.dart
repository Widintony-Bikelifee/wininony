import 'package:flutter/material.dart';
import 'package:wininony/shared/widgets/OrganizationLogo.dart';
import 'package:wininony/shared/widgets/userMenu.dart';

class StudentAppBar extends StatelessWidget

  implements PreferredSizeWidget {
    final String userName;
    
    @override
    Size get preferredSize => const Size.fromHeight(kToolbarHeight);

    const StudentAppBar({
      super.key, required this.userName
      });
    
    @override
    Widget build(BuildContext context) {
      return AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Estudiante',
          style: TextStyle(color: Colors.black),

        ),
        elevation: 3,
        leading: const OrganizationLogo(),
        actions: [
          UserMenu(userName: userName),
        ],
      );
    }

  }