import 'package:flutter/material.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';

class LibraryItemTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? imagePath;
  final IconData? icon;
  final bool isCircular;
  final VoidCallback? onTap;
  final Widget? trailing;

  const LibraryItemTile({
    super.key,
    required this.title,
    this.subtitle,
    this.imagePath,
    this.icon,
    this.isCircular = false,
    this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(vertical: 8),
      leading: _buildLeading(),

      title: Text(
        title,
        style: AppTextStyles.body.copyWith(
          fontWeight: FontWeight.bold,
          fontSize: 18,
          color: Colors.white,
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: AppTextStyles.body.copyWith(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            )
          : null,
      trailing: trailing,
    );
  }


  Widget _buildLeading() {
    if (imagePath != null) {
      return Container(
        width: 65,
        height: 65,
        decoration: BoxDecoration(
          shape: isCircular ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: isCircular ? null : BorderRadius.circular(8),
          image: DecorationImage(
            image: AssetImage(imagePath!),
            fit: BoxFit.cover,
          ),
        ),
      );
    } else if (icon != null) {
      return Container(
        width: 65,
        height: 65,
        decoration: BoxDecoration(
          color: Colors.transparent, // Adjust based on folders look
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: AppColors.textSecondary,
          size: 40,
        ),
      );
    }
    return const SizedBox(width: 65, height: 65);
  }
}
