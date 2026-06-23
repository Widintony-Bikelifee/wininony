import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  static const title = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.black,
  );

  static const subtitle = TextStyle(
    fontSize: 18,
    color: AppColors.textSecondary,
  );

  static const button = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.w400,
    color: AppColors.white,
  );

  static const link = TextStyle(
    fontSize: 16,
    color: Color.fromARGB(255, 4, 5, 4),
    decoration: TextDecoration.underline,
  );
}