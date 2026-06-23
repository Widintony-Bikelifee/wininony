import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppDecorations {

  static const welcomeGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFFFFFFF),
      Color(0xFFF5F5F5),
    ],
  );

  static BorderRadius buttonRadius =
      BorderRadius.circular(16);

  static BoxShadow shadow = BoxShadow(
    color: Colors.black12,
    blurRadius: 10,
    offset: Offset(0, 4),
  );
}