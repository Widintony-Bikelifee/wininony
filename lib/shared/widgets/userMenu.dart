import 'package:flutter/material.dart';
import 'package:wininony/presentation/parent/pages/perfil_parent.dart';
import 'package:wininony/presentation/welcome_screen.dart';

class UserMenu extends StatelessWidget {
  final String userName;
  final String rol;
  final BuildContext context;

  const UserMenu({
    super.key,
    required this.userName,
    required this.rol,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.menu),
      onSelected: (value) {
        switch (value) {
          case 'profile':
            if (rol == 'parent') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfilePage(),
                ),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Perfil disponible próximamente')),
              );
            }
            break;
          case 'logout':
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const WelcomeScreen()),
              (route) => false,
            );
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