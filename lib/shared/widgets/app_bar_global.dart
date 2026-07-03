import 'package:flutter/material.dart';
import 'package:wininony/shared/widgets/OrganizationLogo.dart';
import 'package:wininony/shared/widgets/userMenu.dart';

class AppBarGlobal extends StatelessWidget

  implements PreferredSizeWidget {
    final String userName;
    final String rolUser;

    @override
    Size get preferredSize => const Size.fromHeight(kToolbarHeight);

    const AppBarGlobal({
      super.key, 
      required this.userName,
      required this.rolUser
      });
    
    @override
    Widget build(BuildContext context) {
      return AppBar(
        backgroundColor: Colors.white,
        title:  Text(rolUser,
          style: TextStyle(color: Colors.black),

        ),
        elevation: 3,
        leading: const OrganizationLogo(),
        actions: [
          UserMenu(userName: userName, rol: rolUser, context: context),
        ],
      );
    }

  }