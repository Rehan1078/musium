import 'package:flutter/material.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';

class OrDivider extends StatelessWidget {
  final String label;

  const OrDivider({super.key, this.label = 'or'});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
            child: Divider(color: AppColors.white, thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            label,
            style: AppTextStyles.body.copyWith(
              fontSize: 13,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        const Expanded(
            child: Divider(color: AppColors.white, thickness: 1)),
      ],
    );
  }
}