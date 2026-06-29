import 'package:flutter/material.dart';

class UserMenu extends StatelessWidget{
  final String userName;

  UserMenu({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.menu),

    onSelected:(value) {
      switch(value){
        case 'profile':
        print('Ver Perfil');
          // Navigate to settings screen
          break;
        case 'logout':
        print('Cerrar Sesión');
          // Perform logout action
          break;
      }
    },
    itemBuilder: (context) => [
      PopupMenuItem(
        enabled: false, 
       child: 
       Text(userName)),

      const PopupMenuDivider(),

      const PopupMenuItem(
        value: 'profile',
        child: Row(
          children: [
            Icon(Icons.person),
            SizedBox(width: 8),
            Text('Ver Perfil'),
          ],
        )
      ),
      
      const PopupMenuItem(
        value: 'logout',
        child: Row(
          children: [
            Icon(Icons.logout),
            SizedBox(width: 8),
            Text('Cerrar Sesión'),
          ],
        )
      ),

    ],
    );
  }
}