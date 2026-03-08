import 'package:flutter/material.dart';

class FolderTile extends StatelessWidget {

  final String title;
  final String subtitle;
  final String image;

  const FolderTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {

    return ListTile(

      leading: Image.asset(
        image,
        height: 50,
        width: 50,
      ),

      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
        ),
      ),

      subtitle: Text(
        subtitle,
        style: const TextStyle(
          color: Colors.white54,
          fontSize: 13,
        ),
      ),
    );
  }
}