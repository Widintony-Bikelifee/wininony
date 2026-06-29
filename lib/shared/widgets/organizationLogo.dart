import 'package:flutter/material.dart';

class OrganizationLogo extends StatelessWidget {
  const OrganizationLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 1),
      child: Image.asset(
        'assets/logo.png',
        width: 50,
        height: 50,
      ),
    );
  }
}