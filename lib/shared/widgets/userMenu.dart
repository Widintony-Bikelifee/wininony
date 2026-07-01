import 'package:flutter/material.dart';
import 'package:wininony/presentation/parent/pages/perfil_parent.dart';

class UserMenu extends StatelessWidget {
  final String userName;

  const UserMenu({
    super.key,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.menu),

      onSelected: (value) {
        switch (value) {

          case 'profile':
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    const ProfilePage(),
              ),
            );
            break;

          case 'logout':
            print('Cerrar Sesión');

            // TODO:
            // Implementar logout

            break;
        }
      },

      itemBuilder: (context) => [

        PopupMenuItem(
          enabled: false,
          child: Text(userName),
        ),

        const PopupMenuDivider(),

        const PopupMenuItem(
          value: 'profile',
          child: Row(
            children: [
              Icon(Icons.person),
              SizedBox(width: 8),
              Text('Ver Perfil'),
            ],
          ),
        ),

        const PopupMenuItem(
          value: 'logout',
          child: Row(
            children: [
              Icon(Icons.logout),
              SizedBox(width: 8),
              Text('Cerrar Sesión'),
            ],
          ),
        ),
      ],
    );
  }
}