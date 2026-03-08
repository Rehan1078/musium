import 'package:flutter/material.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';


class PrimaryAuthButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const PrimaryAuthButton({
    super.key,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF45C1D6), Color(0xFF00C2CB)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Text(
            label,
            style: AppTextStyles.body
                .copyWith(fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ),
      ),
    );
  }
}