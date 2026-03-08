import 'package:flutter/material.dart';

import '../colors/app_colors.dart';


class AppTextStyles {
  AppTextStyles._();

  static const TextStyle heading = TextStyle(
    fontFamily: 'CenturyGothic',
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle body = TextStyle(
    fontFamily: 'CenturyGothic',
    fontSize: 18,
    color: AppColors.textPrimary,
    height: 1.4,
  );
  static const TextStyle coloredstyle = TextStyle(
    fontFamily: 'CenturyGothic',
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
  );
}