import 'package:flutter/material.dart';

class SocialIconButton extends StatelessWidget {
  final Widget icon;
  final VoidCallback onTap;

  const SocialIconButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: const Color(0xFF242424),
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFF2A2A2A), width: 1.2),
        ),
        child: Center(
          child: SizedBox(width: 30, height: 30, child: icon),
        ),
      ),
    );
  }
}